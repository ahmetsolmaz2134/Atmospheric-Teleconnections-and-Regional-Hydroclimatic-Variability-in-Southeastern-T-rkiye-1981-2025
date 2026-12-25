# ==============================================================================
# Stage 6: Pearson & Spearman Correlations (1981-2025) - Publication Figures + XLSX
# Author: Ahmet Solmaz | 9 Provinces | Monthly | NASA POWER + NOAA
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage6_dir <- file.path(getwd(), "outputs_stage6_correlations_1981_2025")
dir.create(file.path(stage6_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage6_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage6_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

# --- 2. Load panel_df ---------------------------------------------------------
cache_rds <- file.path(getwd(), "outputs_teleconnections_1981_2025", "cache", "panel_df_1981_2025.rds")
if (!exists("panel_df")) {
  if (!file.exists(cache_rds)) stop("panel_df not found: ", cache_rds)
  panel_df <- readRDS(cache_rds)
}

prov_levels <- c(
  "Adiyaman", "Batman", "Diyarbakir", "Gaziantep", "Kilis",
  "Mardin", "Sanliurfa", "Siirt", "Sirnak"
)

sig_stars <- function(p) {
  dplyr::case_when(
    is.na(p)  ~ "",
    p < 0.001 ~ "***",
    p < 0.01  ~ "**",
    p < 0.05  ~ "*",
    TRUE      ~ ""
  )
}

# --- 3. Build anomaly & raw datasets ------------------------------------------
df_base <- panel_df |>
  dplyr::mutate(
    province = factor(province, levels = prov_levels),
    year     = as.integer(year),
    month    = as.integer(month),
    date     = lubridate::make_date(year, month, 1L)
  ) |>
  dplyr::arrange(province, date)

clim_ref <- df_base |>
  dplyr::group_by(province, month) |>
  dplyr::summarise(
    dplyr::across(c(T2M, T2M_MAX, T2M_MIN, PRECTOTCORR), ~ mean(.x, na.rm = TRUE), .names = "{.col}_ref"),
    .groups = "drop"
  )

df_anom <- df_base |>
  dplyr::left_join(clim_ref, by = c("province", "month")) |>
  dplyr::mutate(
    T2M_anom         = T2M - T2M_ref,
    T2M_MAX_anom     = T2M_MAX - T2M_MAX_ref,
    T2M_MIN_anom     = T2M_MIN - T2M_MIN_ref,
    PRECTOTCORR_anom = PRECTOTCORR - PRECTOTCORR_ref
  )

# --- 4. Correlation helper (Pearson + Spearman + CI + FDR) --------------------
compute_corr_table <- function(df, vars_y, idx_cols = c("NAO", "ONI", "AO"), series_type = "Anomaly") {
  purrr::map_dfr(levels(df$province), function(prov) {
    d <- dplyr::filter(df, province == prov)
    purrr::map_dfr(vars_y, function(y) {
      purrr::map_dfr(idx_cols, function(x) {
        ok <- stats::complete.cases(d[[y]], d[[x]])
        yv <- d[[y]][ok]
        xv <- d[[x]][ok]
        cp <- stats::cor.test(yv, xv, method = "pearson")
        cs <- stats::cor.test(yv, xv, method = "spearman", exact = FALSE)
        tibble::tibble(
          series_type  = series_type,
          province     = factor(prov, levels = prov_levels),
          variable     = y,
          index        = factor(x, levels = c("NAO", "ONI", "AO")),
          n            = length(yv),
          pearson_r    = unname(cp$estimate),
          pearson_ci_l = cp$conf.int[1],
          pearson_ci_h = cp$conf.int[2],
          p_pearson    = cp$p.value,
          sig_pearson  = sig_stars(cp$p.value),
          spearman_rho = unname(cs$estimate),
          p_spearman   = cs$p.value,
          sig_spearman = sig_stars(cs$p.value)
        )
      })
    })
  }) |>
    dplyr::group_by(series_type, variable) |>
    dplyr::mutate(
      p_fdr_pearson  = stats::p.adjust(p_pearson, method = "BH"),
      p_fdr_spearman = stats::p.adjust(p_spearman, method = "BH"),
      sig_fdr_p      = sig_stars(p_fdr_pearson),
      sig_fdr_s      = sig_stars(p_fdr_spearman)
    ) |>
    dplyr::ungroup()
}

corr_anom <- compute_corr_table(
  df_anom,
  vars_y = c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom"),
  series_type = "Anomaly"
)

corr_raw <- compute_corr_table(
  df_base,
  vars_y = c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR"),
  series_type = "Raw"
)

# Regional (9-province mean) correlation summary
corr_reg_summary <- corr_anom |>
  dplyr::group_by(variable, index) |>
  dplyr::summarise(
    mean_r       = mean(pearson_r, na.rm = TRUE),
    sd_r         = sd(pearson_r, na.rm = TRUE),
    mean_rho     = mean(spearman_rho, na.rm = TRUE),
    sd_rho       = sd(spearman_rho, na.rm = TRUE),
    n_sig_fdr_p  = sum(p_fdr_pearson < 0.05, na.rm = TRUE),
    n_sig_fdr_s  = sum(p_fdr_spearman < 0.05, na.rm = TRUE),
    .groups = "drop"
  )

# Wide comparison matrices (Pearson & Spearman)
wide_pearson <- corr_anom |>
  dplyr::mutate(label = sprintf("%.2f%s", pearson_r, sig_fdr_p)) |>
  dplyr::select(province, variable, index, label) |>
  tidyr::pivot_wider(names_from = index, values_from = label)

wide_spearman <- corr_anom |>
  dplyr::mutate(label = sprintf("%.2f%s", spearman_rho, sig_fdr_s)) |>
  dplyr::select(province, variable, index, label) |>
  tidyr::pivot_wider(names_from = index, values_from = label)

# --- 5. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage6_dir, "tables", "Stage6_Pearson_Spearman_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s6 <- list(
  Anomaly_Corr_Long = corr_anom,
  Regional_Summary  = corr_reg_summary,
  Wide_Pearson_FDR  = wide_pearson,
  Wide_Spearman_FDR = wide_spearman,
  Raw_Corr_Long     = corr_raw
)

for (nm in names(sheets_s6)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s6[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s6[[nm]])), widths = "auto")
  openxlsx::freezePane(wb, nm, firstRow = TRUE)
}
openxlsx::saveWorkbook(wb, xlsx_path, overwrite = TRUE)

# --- 6. Journal theme & figure exporter ---------------------------------------
theme_journal <- function(base_size = 10.5) {
  ggplot2::theme_classic(base_size = base_size, base_family = "sans") +
    ggplot2::theme(
      panel.border       = ggplot2::element_rect(color = "black", fill = NA, linewidth = 0.65),
      axis.line          = ggplot2::element_blank(),
      strip.background   = ggplot2::element_rect(fill = "#F2F4F7", color = "black", linewidth = 0.55),
      strip.text         = ggplot2::element_text(face = "bold", size = base_size * 0.92),
      plot.title         = ggplot2::element_text(face = "bold", size = base_size * 1.18, hjust = 0),
      plot.subtitle      = ggplot2::element_text(color = "#4A5568", size = base_size * 0.92, hjust = 0),
      plot.caption       = ggplot2::element_text(color = "#4A5568", size = base_size * 0.80, hjust = 0),
      legend.position    = "top",
      panel.grid.major.x = ggplot2::element_line(color = "#E5E7EB", linewidth = 0.35)
    )
}

save_fig6 <- function(p, fname, w = 12.5, h = 6.5, dpi = 300) {
  ggplot2::ggsave(file.path(stage6_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage6_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

var_order <- c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom")
var_names <- c(
  T2M_anom         = "(a) Mean Temp (??T2M)",
  T2M_MAX_anom     = "(b) Max Temp (??T2M_MAX)",
  T2M_MIN_anom     = "(c) Min Temp (??T2M_MIN)",
  PRECTOTCORR_anom = "(d) Precipitation (??P)"
)

plot_df <- corr_anom |>
  dplyr::mutate(
    variable = factor(variable, levels = var_order, labels = var_names),
    province = factor(province, levels = rev(prov_levels))
  )

# Fig 6.1: Pearson r Heatmap (BH-FDR stars)
p_fig6_1 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = index, y = province, fill = pearson_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", pearson_r, sig_fdr_p)), size = 3.0) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.35, 0.35), oob = scales::squish, name = "Pearson r") +
  ggplot2::facet_wrap(~ variable, nrow = 1) +
  ggplot2::labs(
    title = "Pearson Correlation Matrix Between Teleconnections and Climate Anomalies (1981???2025)",
    subtitle = "Stars indicate BH-FDR adjusted significance (* p<0.05, ** p<0.01, *** p<0.001)",
    x = "Circulation Index", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 6.2: Spearman rho Heatmap (BH-FDR stars)
p_fig6_2 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = index, y = province, fill = spearman_rho)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", spearman_rho, sig_fdr_s)), size = 3.0) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.35, 0.35), oob = scales::squish, name = "Spearman ??") +
  ggplot2::facet_wrap(~ variable, nrow = 1) +
  ggplot2::labs(
    title = "Spearman Rank Correlation Matrix Between Teleconnections and Climate Anomalies (1981???2025)",
    subtitle = "Non-parametric monotonic associations; stars denote BH-FDR adjusted p-values",
    x = "Circulation Index", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 6.3: Pearson r vs Spearman rho agreement scatter
p_fig6_3 <- ggplot2::ggplot(corr_anom, ggplot2::aes(x = pearson_r, y = spearman_rho, color = index, shape = variable)) +
  ggplot2::geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "#6B7280") +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.35, color = "#9CA3AF") +
  ggplot2::geom_vline(xintercept = 0, linewidth = 0.35, color = "#9CA3AF") +
  ggplot2::geom_point(size = 2.6, alpha = 0.85) +
  ggplot2::scale_color_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::labs(
    title = "Agreement Between Pearson (r) and Spearman (??) Correlations",
    subtitle = "All 9 provinces ?? 3 indices ?? 4 anomaly series (n = 540 months each)",
    x = "Pearson r", y = "Spearman ??", color = "Index", shape = "Variable"
  ) +
  theme_journal(10.5)

# Fig 6.4: Forest plot (Pearson r with 95% CI) faceted by variable & index
p_fig6_4 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = pearson_r, y = province, color = p_fdr_pearson < 0.05)) +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed", color = "#374151") +
  ggplot2::geom_errorbarh(ggplot2::aes(xmin = pearson_ci_l, xmax = pearson_ci_h), height = 0.25) +
  ggplot2::geom_point(size = 2.3) +
  ggplot2::facet_grid(index ~ variable, scales = "free_x") +
  ggplot2::scale_color_manual(values = c("TRUE" = "#B2182B", "FALSE" = "#6B7280"), labels = c("FDR p >= 0.05", "FDR p < 0.05")) +
  ggplot2::labs(
    title = "Forest Plot of Pearson Correlations with 95% Confidence Intervals",
    subtitle = "Southeastern Turkiye (1981???2025 monthly anomalies)",
    x = "Pearson r (95% CI)", y = NULL, color = "Significance"
  ) +
  theme_journal(9.8)

# Fig 6.5: Regional mean correlation bar chart (Pearson vs Spearman)
reg_bar <- corr_reg_summary |>
  tidyr::pivot_longer(c(mean_r, mean_rho), names_to = "metric", values_to = "val") |>
  dplyr::mutate(
    metric   = dplyr::if_else(metric == "mean_r", "Pearson r", "Spearman ??"),
    variable = factor(variable, levels = var_order, labels = var_names)
  )

p_fig6_5 <- ggplot2::ggplot(reg_bar, ggplot2::aes(x = index, y = val, fill = metric)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.45) +
  ggplot2::geom_col(position = ggplot2::position_dodge(width = 0.72), width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::facet_wrap(~ variable, nrow = 1) +
  ggplot2::scale_fill_manual(values = c("Pearson r" = "#2B6CB0", "Spearman ??" = "#DD6B20")) +
  ggplot2::labs(
    title = "Regional Mean Correlations Across Nine Provinces (1981???2025)",
    subtitle = "Comparison of parametric (Pearson) and rank-based (Spearman) anomaly correlations",
    x = "Circulation Index", y = "Mean Correlation", fill = "Metric"
  ) +
  theme_journal(10.5)

save_fig6(p_fig6_1, "Fig6_01_Pearson_Anomaly_Heatmap",  w = 14.0, h = 6.2)
save_fig6(p_fig6_2, "Fig6_02_Spearman_Anomaly_Heatmap", w = 14.0, h = 6.2)
save_fig6(p_fig6_3, "Fig6_03_Pearson_vs_Spearman_Scat", w = 10.5, h = 6.2)
save_fig6(p_fig6_4, "Fig6_04_Correlation_Forest_Plot",  w = 14.5, h = 8.2)
save_fig6(p_fig6_5, "Fig6_05_Regional_Mean_Corr_Bars",  w = 13.0, h = 5.6)

print(p_fig6_1)
print(p_fig6_2)
print(p_fig6_4)

# --- 7. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage6_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage6_dir))
} else {
  system2("xdg-open", shQuote(stage6_dir))
}

message("Stage 6 completed! Workbook: ", xlsx_path)