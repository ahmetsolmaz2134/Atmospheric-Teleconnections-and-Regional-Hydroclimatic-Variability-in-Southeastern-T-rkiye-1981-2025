# ==============================================================================
# Stage 11: Temporal Stability Analysis (1981-2002 vs 2003-2025)
# Author: Ahmet Solmaz | 9 Provinces | Monthly Anomalies | XLSX + PNG/TIFF
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(broom)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage11_dir <- file.path(getwd(), "outputs_stage11_stability_1981_2025")
dir.create(file.path(stage11_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage11_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage11_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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
idx_levels <- c("NAO", "ONI", "AO")
var_levels <- c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom")

sig_stars <- function(p) {
  dplyr::case_when(
    is.na(p)  ~ "",
    p < 0.001 ~ "***",
    p < 0.01  ~ "**",
    p < 0.05  ~ "*",
    TRUE      ~ ""
  )
}

fisher_z_test <- function(r1, n1, r2, n2) {
  if (any(is.na(c(r1, r2, n1, n2))) || min(n1, n2) <= 3) {
    return(list(z = NA_real_, p = NA_real_))
  }
  r1c <- max(min(r1, 0.999), -0.999)
  r2c <- max(min(r2, 0.999), -0.999)
  z1 <- 0.5 * log((1 + r1c) / (1 - r1c))
  z2 <- 0.5 * log((1 + r2c) / (1 - r2c))
  se <- sqrt(1 / (n1 - 3) + 1 / (n2 - 3))
  z_stat <- (z2 - z1) / se
  p_val  <- 2 * (1 - stats::pnorm(abs(z_stat)))
  list(z = z_stat, p = p_val)
}

classify_shift <- function(r1, r2, p_diff) {
  if (is.na(p_diff) || p_diff >= 0.05) return("Stable (ns)")
  if (r1 * r2 < 0) return("Sign reversal")
  if (abs(r2) > abs(r1)) return("Strengthened")
  "Weakened"
}

# --- 3. Monthly anomalies & period split (1981-2002 vs 2003-2025) -------------
df_base <- panel_df |>
  dplyr::mutate(
    province = factor(province, levels = prov_levels),
    year     = as.integer(year),
    month    = as.integer(month),
    date     = lubridate::make_date(year, month, 1L),
    period   = factor(
      dplyr::if_else(year <= 2002L, "P1_1981_2002", "P2_2003_2025"),
      levels = c("P1_1981_2002", "P2_2003_2025")
    ),
    period_num = dplyr::if_else(year <= 2002L, 0, 1)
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

# --- 4. Sub-period correlation comparison (Fisher z-test) ---------------------
stab_corr <- purrr::map_dfr(prov_levels, function(prov) {
  d <- dplyr::filter(df_anom, province == prov)
  purrr::map_dfr(var_levels, function(y) {
    purrr::map_dfr(idx_levels, function(x) {
      d1 <- dplyr::filter(d, period == "P1_1981_2002")
      d2 <- dplyr::filter(d, period == "P2_2003_2025")
      ok1 <- stats::complete.cases(d1[[y]], d1[[x]])
      ok2 <- stats::complete.cases(d2[[y]], d2[[x]])
      c1 <- stats::cor.test(d1[[y]][ok1], d1[[x]][ok1], method = "pearson")
      c2 <- stats::cor.test(d2[[y]][ok2], d2[[x]][ok2], method = "pearson")
      r1 <- unname(c1$estimate); r2 <- unname(c2$estimate)
      n1 <- sum(ok1); n2 <- sum(ok2)
      fz <- fisher_z_test(r1, n1, r2, n2)
      
      tibble::tibble(
        province       = factor(prov, levels = prov_levels),
        variable       = factor(y, levels = var_levels),
        index          = factor(x, levels = idx_levels),
        n_P1           = n1,
        r_P1           = r1,
        p_P1           = c1$p.value,
        n_P2           = n2,
        r_P2           = r2,
        p_P2           = c2$p.value,
        delta_r        = r2 - r1,
        delta_abs_r    = abs(r2) - abs(r1),
        fisher_z       = fz$z,
        fisher_p       = fz$p,
        sig_fisher     = sig_stars(fz$p),
        regime_shift   = classify_shift(r1, r2, fz$p)
      )
    })
  })
}) |>
  dplyr::group_by(variable) |>
  dplyr::mutate(p_fdr_fisher = stats::p.adjust(fisher_p, method = "BH"), sig_fdr_f = sig_stars(p_fdr_fisher)) |>
  dplyr::ungroup()

# --- 5. Sub-period regression slope comparison (Interaction test) -------------
stab_slopes <- purrr::map_dfr(prov_levels, function(prov) {
  d <- dplyr::filter(df_anom, province == prov)
  purrr::map_dfr(var_levels, function(y) {
    # Separate period OLS slopes
    m1 <- stats::lm(stats::as.formula(paste(y, "~ NAO + ONI + AO")), data = dplyr::filter(d, period_num == 0))
    m2 <- stats::lm(stats::as.formula(paste(y, "~ NAO + ONI + AO")), data = dplyr::filter(d, period_num == 1))
    # Joint interaction model for formal slope-difference test
    mi <- stats::lm(stats::as.formula(paste(y, "~ (NAO + ONI + AO) * period_num")), data = d)
    
    t1 <- broom::tidy(m1) |> dplyr::filter(term %in% idx_levels) |> dplyr::select(term, beta_P1 = estimate, se_P1 = std.error, p_P1 = p.value)
    t2 <- broom::tidy(m2) |> dplyr::filter(term %in% idx_levels) |> dplyr::select(term, beta_P2 = estimate, se_P2 = std.error, p_P2 = p.value)
    ti <- broom::tidy(mi) |>
      dplyr::filter(stringr::str_detect(term, ":period_num$")) |>
      dplyr::mutate(term = stringr::str_remove(term, ":period_num$")) |>
      dplyr::select(term, delta_beta = estimate, se_diff = std.error, p_diff = p.value)
    
    t1 |>
      dplyr::left_join(t2, by = "term") |>
      dplyr::left_join(ti, by = "term") |>
      dplyr::mutate(
        province = factor(prov, levels = prov_levels),
        variable = factor(y, levels = var_levels),
        index    = factor(term, levels = idx_levels),
        sig_diff = sig_stars(p_diff)
      ) |>
      dplyr::select(province, variable, index, beta_P1, se_P1, p_P1, beta_P2, se_P2, p_P2, delta_beta, se_diff, p_diff, sig_diff)
  })
}) |>
  dplyr::group_by(variable) |>
  dplyr::mutate(p_fdr_diff = stats::p.adjust(p_diff, method = "BH"), sig_fdr_d = sig_stars(p_fdr_diff)) |>
  dplyr::ungroup()

# Regional shift summary table
shift_summary <- stab_corr |>
  dplyr::group_by(variable, index) |>
  dplyr::summarise(
    mean_r_P1      = mean(r_P1, na.rm = TRUE),
    mean_r_P2      = mean(r_P2, na.rm = TRUE),
    mean_delta_r   = mean(delta_r, na.rm = TRUE),
    n_strengthened = sum(regime_shift == "Strengthened"),
    n_weakened     = sum(regime_shift == "Weakened"),
    n_reversed     = sum(regime_shift == "Sign reversal"),
    n_stable       = sum(regime_shift == "Stable (ns)"),
    .groups        = "drop"
  )

# --- 6. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage11_dir, "tables", "Stage11_Temporal_Stability_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s11 <- list(
  Correlation_Stability = stab_corr,
  Slope_Stability       = stab_slopes,
  Shift_Summary         = shift_summary
)

for (nm in names(sheets_s11)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s11[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s11[[nm]])), widths = "auto")
  openxlsx::freezePane(wb, nm, firstRow = TRUE)
}
openxlsx::saveWorkbook(wb, xlsx_path, overwrite = TRUE)

# --- 7. Journal theme & export helper ---------------------------------------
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

save_fig11 <- function(p, fname, w = 13.5, h = 6.8, dpi = 300) {
  ggplot2::ggsave(file.path(stage11_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage11_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

var_names <- c(
  T2M_anom         = "(a) Mean Temp (??T2M)",
  T2M_MAX_anom     = "(b) Max Temp (??T2M_MAX)",
  T2M_MIN_anom     = "(c) Min Temp (??T2M_MIN)",
  PRECTOTCORR_anom = "(d) Precipitation (??P)"
)

corr_plot <- stab_corr |>
  dplyr::mutate(
    var_lbl  = factor(as.character(variable), levels = var_levels, labels = var_names),
    province = factor(province, levels = rev(prov_levels))
  )

# Fig 11.1: Correlation shift heatmap (delta_r = P2 - P1, Fisher z stars)
p_fig11_1 <- ggplot2::ggplot(corr_plot, ggplot2::aes(x = index, y = province, fill = delta_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%+.2f%s", delta_r, sig_fisher)), size = 3.0) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.35, 0.35), oob = scales::squish, name = "??r (P2???P1)") +
  ggplot2::labs(
    title = "Temporal Shift in Teleconnection Correlations (2003???2025 minus 1981???2002)",
    subtitle = "Stars denote significant difference between sub-periods (Fisher z-test: * p<0.05, ** p<0.01)",
    x = "Index", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 11.2: P1 vs P2 correlation dumbbell plot
p_fig11_2 <- ggplot2::ggplot(corr_plot, ggplot2::aes(y = province)) +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed", color = "#4B5563") +
  ggplot2::geom_segment(ggplot2::aes(x = r_P1, xend = r_P2, yend = province), color = "#9CA3AF", linewidth = 0.85) +
  ggplot2::geom_point(ggplot2::aes(x = r_P1, color = "1981???2002"), size = 2.4) +
  ggplot2::geom_point(ggplot2::aes(x = r_P2, color = "2003???2025"), size = 2.6) +
  ggplot2::facet_grid(index ~ var_lbl, scales = "free_x") +
  ggplot2::scale_color_manual(values = c("1981???2002" = "#3B82F6", "2003???2025" = "#DC2626"), name = "Period") +
  ggplot2::labs(
    title = "Sub-Period Correlation Comparison Across Nine Provinces (P1 vs. P2)",
    subtitle = "Blue: 1981???2002 | Red: 2003???2025",
    x = "Pearson r", y = NULL
  ) +
  theme_journal(9.8)

# Fig 11.3: Regression slope difference heatmap (delta_beta = P2 - P1)
slope_plot <- stab_slopes |>
  dplyr::mutate(
    var_lbl  = factor(as.character(variable), levels = var_levels, labels = var_names),
    province = factor(province, levels = rev(prov_levels))
  )

p_fig11_3 <- ggplot2::ggplot(slope_plot, ggplot2::aes(x = index, y = province, fill = delta_beta)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%+.2f%s", delta_beta, sig_diff)), size = 2.8) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1, scales = "free_x") +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B", name = "????") +
  ggplot2::labs(
    title = "Change in Multiple Regression Slopes (2003???2025 minus 1981???2002)",
    subtitle = "Stars indicate significant index ?? period interaction (p < 0.05)",
    x = "Index", y = NULL
  ) +
  theme_journal(10.2) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())

# Fig 11.4: Regime shift classification summary (stacked bar)
shift_counts <- stab_corr |>
  dplyr::count(variable, index, regime_shift) |>
  dplyr::mutate(var_lbl = factor(as.character(variable), levels = var_levels, labels = var_names))

p_fig11_4 <- ggplot2::ggplot(shift_counts, ggplot2::aes(x = index, y = n, fill = regime_shift)) +
  ggplot2::geom_col(width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_manual(
    values = c("Stable (ns)" = "#CBD5E1", "Strengthened" = "#B2182B", "Weakened" = "#2166AC", "Sign reversal" = "#E69F00"),
    name = "Shift Type"
  ) +
  ggplot2::labs(
    title = "Classification of Teleconnection Stability Across Provinces (1981???2002 vs. 2003???2025)",
    subtitle = "Counts out of 9 provinces per index???variable pair (Fisher z p < 0.05)",
    x = "Index", y = "Number of Provinces"
  ) +
  theme_journal(10.5)

save_fig11(p_fig11_1, "Fig11_01_Correlation_Shift_Heatmap", w = 14.5, h = 6.2)
save_fig11(p_fig11_2, "Fig11_02_P1_vs_P2_Corr_Dumbbell",   w = 15.0, h = 8.4)
save_fig11(p_fig11_3, "Fig11_03_Regression_Slope_Diff",     w = 14.5, h = 6.2)
save_fig11(p_fig11_4, "Fig11_04_Regime_Shift_Summary",      w = 13.5, h = 5.6)

print(p_fig11_1)
print(p_fig11_2)
print(p_fig11_4)

# --- 8. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage11_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage11_dir))
} else {
  system2("xdg-open", shQuote(stage11_dir))
}

message("Stage 11 completed! Workbook: ", xlsx_path)