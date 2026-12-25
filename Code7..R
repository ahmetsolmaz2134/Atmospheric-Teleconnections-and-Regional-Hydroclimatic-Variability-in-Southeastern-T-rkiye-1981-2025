# ==============================================================================
# Stage 7: Seasonal Teleconnection Correlation Analysis (1981-2025)
# Author: Ahmet Solmaz | 9 Provinces | DJF, MAM, JJA, SON | XLSX + PNG/TIFF
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage7_dir <- file.path(getwd(), "outputs_stage7_seasonal_corr_1981_2025")
dir.create(file.path(stage7_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage7_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage7_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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

season_levels <- c("Winter (DJF)", "Spring (MAM)", "Summer (JJA)", "Autumn (SON)")
idx_levels    <- c("NAO", "ONI", "AO")
var_levels    <- c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom")

sig_stars <- function(p) {
  dplyr::case_when(
    is.na(p)  ~ "",
    p < 0.001 ~ "***",
    p < 0.01  ~ "**",
    p < 0.05  ~ "*",
    TRUE      ~ ""
  )
}

# --- 3. Monthly anomalies & meteorological seasons ----------------------------
df_base <- panel_df |>
  dplyr::mutate(
    province    = factor(province, levels = prov_levels),
    year        = as.integer(year),
    month       = as.integer(month),
    date        = lubridate::make_date(year, month, 1L),
    season_year = dplyr::if_else(month == 12L, year + 1L, year),
    season      = factor(
      dplyr::case_when(
        month %in% c(12L, 1L, 2L) ~ "Winter (DJF)",
        month %in% c(3L, 4L, 5L)    ~ "Spring (MAM)",
        month %in% c(6L, 7L, 8L)    ~ "Summer (JJA)",
        TRUE                        ~ "Autumn (SON)"
      ),
      levels = season_levels
    )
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

# --- 4. Seasonal correlations (province x season x variable x index) ----------
seas_corr <- purrr::map_dfr(prov_levels, function(prov) {
  d_prov <- dplyr::filter(df_anom, province == prov)
  purrr::map_dfr(season_levels, function(seas) {
    d <- dplyr::filter(d_prov, season == seas)
    purrr::map_dfr(var_levels, function(y) {
      purrr::map_dfr(idx_levels, function(x) {
        ok <- stats::complete.cases(d[[y]], d[[x]])
        yv <- d[[y]][ok]
        xv <- d[[x]][ok]
        cp <- stats::cor.test(yv, xv, method = "pearson")
        cs <- stats::cor.test(yv, xv, method = "spearman", exact = FALSE)
        tibble::tibble(
          province     = factor(prov, levels = prov_levels),
          season       = factor(seas, levels = season_levels),
          variable     = factor(y, levels = var_levels),
          index        = factor(x, levels = idx_levels),
          n            = length(yv),
          pearson_r    = unname(cp$estimate),
          p_pearson    = cp$p.value,
          sig_pearson  = sig_stars(cp$p.value),
          spearman_rho = unname(cs$estimate),
          p_spearman   = cs$p.value,
          sig_spearman = sig_stars(cs$p.value)
        )
      })
    })
  })
}) |>
  dplyr::group_by(season, variable) |>
  dplyr::mutate(
    p_fdr_pearson  = stats::p.adjust(p_pearson, method = "BH"),
    p_fdr_spearman = stats::p.adjust(p_spearman, method = "BH"),
    sig_fdr_p      = sig_stars(p_fdr_pearson),
    sig_fdr_s      = sig_stars(p_fdr_spearman)
  ) |>
  dplyr::ungroup()

# Regional (9-province) seasonal summary
seas_reg_summary <- seas_corr |>
  dplyr::group_by(season, variable, index) |>
  dplyr::summarise(
    mean_r      = mean(pearson_r, na.rm = TRUE),
    sd_r        = sd(pearson_r, na.rm = TRUE),
    mean_rho    = mean(spearman_rho, na.rm = TRUE),
    sd_rho      = sd(spearman_rho, na.rm = TRUE),
    n_sig_raw   = sum(p_pearson < 0.05, na.rm = TRUE),
    n_sig_fdr   = sum(p_fdr_pearson < 0.05, na.rm = TRUE),
    .groups     = "drop"
  )

# Dominant season per variable x index (by max |mean_r|)
dominant_season <- seas_reg_summary |>
  dplyr::group_by(variable, index) |>
  dplyr::slice_max(order_by = abs(mean_r), n = 1, with_ties = FALSE) |>
  dplyr::ungroup() |>
  dplyr::arrange(variable, index)

# Wide matrix: rows = province x variable, cols = season_index
wide_seas_r <- seas_corr |>
  dplyr::mutate(
    seas_short = dplyr::recode(as.character(season),
                               "Winter (DJF)" = "DJF", "Spring (MAM)" = "MAM",
                               "Summer (JJA)" = "JJA", "Autumn (SON)" = "SON"
    ),
    col_key = paste(index, seas_short, sep = "_"),
    lbl     = sprintf("%.2f%s", pearson_r, sig_fdr_p)
  ) |>
  dplyr::select(province, variable, col_key, lbl) |>
  tidyr::pivot_wider(names_from = col_key, values_from = lbl)

# --- 5. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage7_dir, "tables", "Stage7_Seasonal_Correlations_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s7 <- list(
  Seasonal_Corr_Long = seas_corr,
  Regional_Summary   = seas_reg_summary,
  Dominant_Seasons   = dominant_season,
  Wide_Pearson_FDR   = wide_seas_r
)

for (nm in names(sheets_s7)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s7[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s7[[nm]])), widths = "auto")
  openxlsx::freezePane(wb, nm, firstRow = TRUE)
}
openxlsx::saveWorkbook(wb, xlsx_path, overwrite = TRUE)

# --- 6. Journal theme & export helper ---------------------------------------
theme_journal <- function(base_size = 10.5) {
  ggplot2::theme_classic(base_size = base_size, base_family = "sans") +
    ggplot2::theme(
      panel.border       = ggplot2::element_rect(color = "black", fill = NA, linewidth = 0.65),
      axis.line          = ggplot2::element_blank(),
      strip.background   = ggplot2::element_rect(fill = "#F2F4F7", color = "black", linewidth = 0.55),
      strip.text         = ggplot2::element_text(face = "bold", size = base_size * 0.90),
      plot.title         = ggplot2::element_text(face = "bold", size = base_size * 1.18, hjust = 0),
      plot.subtitle      = ggplot2::element_text(color = "#4A5568", size = base_size * 0.92, hjust = 0),
      plot.caption       = ggplot2::element_text(color = "#4A5568", size = base_size * 0.80, hjust = 0),
      legend.position    = "top",
      panel.grid.major.y = ggplot2::element_line(color = "#E5E7EB", linewidth = 0.35)
    )
}

save_fig7 <- function(p, fname, w = 13.5, h = 7.2, dpi = 300) {
  ggplot2::ggsave(file.path(stage7_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage7_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

var_names <- c(
  T2M_anom         = "Mean Temp (??T2M)",
  T2M_MAX_anom     = "Max Temp (??T2M_MAX)",
  T2M_MIN_anom     = "Min Temp (??T2M_MIN)",
  PRECTOTCORR_anom = "Precipitation (??P)"
)

plot_df <- seas_corr |>
  dplyr::mutate(
    var_lbl  = factor(as.character(variable), levels = var_levels, labels = var_names),
    province = factor(province, levels = rev(prov_levels))
  )

# Fig 7.1: Seasonal Pearson Heatmap (Province x Season, faceted by Variable & Index)
p_fig7_1 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = season, y = province, fill = pearson_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", pearson_r, sig_fdr_p)), size = 2.65) +
  ggplot2::facet_grid(index ~ var_lbl) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.60, 0.60), oob = scales::squish, name = "Pearson r") +
  ggplot2::labs(
    title = "Seasonal Pearson Correlation Matrices Across Southeastern Turkiye (1981???2025)",
    subtitle = "Monthly anomalies grouped by meteorological season; stars denote BH-FDR adjusted p < 0.05",
    x = NULL, y = NULL
  ) +
  theme_journal(9.8) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), axis.text.x = ggplot2::element_text(angle = 20, hjust = 1),
                 legend.key.width = ggplot2::unit(1.5, "cm"))

# Fig 7.2: Seasonal Spearman Heatmap
p_fig7_2 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = season, y = province, fill = spearman_rho)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", spearman_rho, sig_fdr_s)), size = 2.65) +
  ggplot2::facet_grid(index ~ var_lbl) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.60, 0.60), oob = scales::squish, name = "Spearman ??") +
  ggplot2::labs(
    title = "Seasonal Spearman Rank Correlation Matrices (1981???2025)",
    subtitle = "Non-parametric seasonal associations; stars denote BH-FDR adjusted significance",
    x = NULL, y = NULL
  ) +
  theme_journal(9.8) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), axis.text.x = ggplot2::element_text(angle = 20, hjust = 1),
                 legend.key.width = ggplot2::unit(1.5, "cm"))

# Fig 7.3: Regional seasonal profile (lines + SD ribbon across 4 seasons)
reg_prof <- seas_reg_summary |>
  dplyr::mutate(var_lbl = factor(as.character(variable), levels = var_levels, labels = var_names))

p_fig7_3 <- ggplot2::ggplot(reg_prof, ggplot2::aes(x = season, y = mean_r, color = index, group = index)) +
  ggplot2::geom_hline(yintercept = 0, linetype = "dashed", color = "#4B5563") +
  ggplot2::geom_ribbon(ggplot2::aes(ymin = mean_r - sd_r, ymax = mean_r + sd_r, fill = index),
                       alpha = 0.14, color = NA) +
  ggplot2::geom_line(linewidth = 1.05) +
  ggplot2::geom_point(size = 2.6) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 2, scales = "free_y") +
  ggplot2::scale_color_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::scale_fill_manual(values  = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::labs(
    title = "Regional Seasonal Teleconnection Profiles (Mean r ?? 1 SD Across 9 Provinces)",
    subtitle = "Highlights winter dominance of NAO/AO and seasonal shifts in ENSO (ONI)",
    x = NULL, y = "Pearson r", color = "Index", fill = "Index"
  ) +
  theme_journal(10.5) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 15, hjust = 1))

# Fig 7.4: Winter (DJF) focus comparison (Temperature vs Precipitation)
winter_df <- plot_df |>
  dplyr::filter(season == "Winter (DJF)", variable %in% c("T2M_anom", "PRECTOTCORR_anom"))

p_fig7_4 <- ggplot2::ggplot(winter_df, ggplot2::aes(x = index, y = province, fill = pearson_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", pearson_r, sig_fdr_p)), size = 3.2) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.65, 0.65), oob = scales::squish, name = "Winter r") +
  ggplot2::labs(
    title = "Winter (DJF) Teleconnection Sensitivity: Temperature vs. Precipitation",
    subtitle = "NAO and AO winter coupling across nine provinces (1981???2025)",
    x = "Index", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())

# Fig 7.5: ENSO (ONI) seasonal bars for precipitation & mean temperature
enso_seas <- reg_prof |>
  dplyr::filter(index == "ONI", variable %in% c("T2M_anom", "PRECTOTCORR_anom"))

p_fig7_5 <- ggplot2::ggplot(enso_seas, ggplot2::aes(x = season, y = mean_r, fill = mean_r >= 0)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.5) +
  ggplot2::geom_col(width = 0.62, color = "black", linewidth = 0.25) +
  ggplot2::geom_errorbar(ggplot2::aes(ymin = mean_r - sd_r, ymax = mean_r + sd_r), width = 0.18) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1, scales = "free_y") +
  ggplot2::scale_fill_manual(values = c("TRUE" = "#D95F02", "FALSE" = "#2B6CB0"), guide = "none") +
  ggplot2::labs(
    title = "ENSO (ONI) Seasonal Coupling Across Four Seasons (Mean r ?? SD)",
    subtitle = "9-province regional mean correlation with ONI anomalies",
    x = NULL, y = "Pearson r"
  ) +
  theme_journal(10.5) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 15, hjust = 1))

save_fig7(p_fig7_1, "Fig7_01_Seasonal_Pearson_Heatmap",  w = 15.5, h = 8.8)
save_fig7(p_fig7_2, "Fig7_02_Seasonal_Spearman_Heatmap", w = 15.5, h = 8.8)
save_fig7(p_fig7_3, "Fig7_03_Regional_Seasonal_Profiles",  w = 12.5, h = 7.4)
save_fig7(p_fig7_4, "Fig7_04_Winter_DJF_Focus",          w = 11.5, h = 5.8)
save_fig7(p_fig7_5, "Fig7_05_ENSO_Seasonal_Bars",        w = 11.5, h = 5.4)

print(p_fig7_1)
print(p_fig7_3)
print(p_fig7_4)

# --- 7. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage7_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage7_dir))
} else {
  system2("xdg-open", shQuote(stage7_dir))
}

message("Stage 7 completed! Workbook: ", xlsx_path)