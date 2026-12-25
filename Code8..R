# ==============================================================================
# Stage 8: Lagged Teleconnection Correlation Analysis (Lags 0-3, 1981-2025)
# Author: Ahmet Solmaz | 9 Provinces | NASA POWER + NOAA | XLSX + PNG/TIFF
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage8_dir <- file.path(getwd(), "outputs_stage8_lag_corr_1981_2025")
dir.create(file.path(stage8_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage8_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage8_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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

# Effective sample size (Bretherton et al. 1999) accounting for lag-1 autocorrelation
eff_n_corr <- function(x, y) {
  ok <- stats::complete.cases(x, y)
  x <- x[ok]; y <- y[ok]
  n <- length(x)
  if (n < 10) return(list(n = n, n_eff = n, r = NA_real_, p_raw = NA_real_, p_eff = NA_real_, acf_x = NA_real_, acf_y = NA_real_))
  rx <- tryCatch(stats::acf(x, lag.max = 1, plot = FALSE)$acf[2], error = function(e) 0)
  ry <- tryCatch(stats::acf(y, lag.max = 1, plot = FALSE)$acf[2], error = function(e) 0)
  rx <- max(min(rx, 0.95), -0.95)
  ry <- max(min(ry, 0.95), -0.95)
  n_eff <- max(4, n * (1 - rx * ry) / (1 + rx * ry))
  ct <- stats::cor.test(x, y, method = "pearson")
  r_val <- unname(ct$estimate)
  t_eff <- r_val * sqrt((n_eff - 2) / max(1e-9, 1 - r_val^2))
  p_eff <- 2 * stats::pt(-abs(t_eff), df = n_eff - 2)
  list(n = n, n_eff = n_eff, r = r_val, p_raw = ct$p.value, p_eff = p_eff, acf_x = rx, acf_y = ry)
}

# --- 3. Monthly anomalies & lagged indices (Lag k: index at t-k -> climate at t)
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
  ) |>
  dplyr::group_by(province) |>
  dplyr::mutate(
    NAO_lag0 = NAO, NAO_lag1 = dplyr::lag(NAO, 1), NAO_lag2 = dplyr::lag(NAO, 2), NAO_lag3 = dplyr::lag(NAO, 3),
    ONI_lag0 = ONI, ONI_lag1 = dplyr::lag(ONI, 1), ONI_lag2 = dplyr::lag(ONI, 2), ONI_lag3 = dplyr::lag(ONI, 3),
    AO_lag0  = AO,  AO_lag1  = dplyr::lag(AO,  1), AO_lag2  = dplyr::lag(AO,  2), AO_lag3  = dplyr::lag(AO,  3)
  ) |>
  dplyr::ungroup()

# --- 4. Index autocorrelation diagnostics (Lag 1-6) ----------------------------
idx_acf <- df_anom |>
  dplyr::filter(province == prov_levels[1]) |>
  dplyr::select(date, NAO, ONI, AO) |>
  tidyr::pivot_longer(dplyr::all_of(idx_levels), names_to = "index", values_to = "val") |>
  dplyr::group_by(index) |>
  dplyr::group_modify(~ {
    ac <- stats::acf(.x$val, lag.max = 6, plot = FALSE, na.action = stats::na.pass)
    tibble::tibble(lag = 0:6, acf = as.numeric(ac$acf))
  }) |>
  dplyr::ungroup()

# --- 5. Lagged correlations (Pearson, Spearman, Effective-N p, FDR) -----------
lag_corr <- purrr::map_dfr(prov_levels, function(prov) {
  d <- dplyr::filter(df_anom, province == prov)
  purrr::map_dfr(var_levels, function(y) {
    purrr::map_dfr(idx_levels, function(idx) {
      purrr::map_dfr(0:3, function(lg) {
        x_col <- paste0(idx, "_lag", lg)
        yv <- d[[y]]
        xv <- d[[x_col]]
        en <- eff_n_corr(xv, yv)
        ok <- stats::complete.cases(yv, xv)
        cs <- stats::cor.test(yv[ok], xv[ok], method = "spearman", exact = FALSE)
        tibble::tibble(
          province     = factor(prov, levels = prov_levels),
          variable     = factor(y, levels = var_levels),
          index        = factor(idx, levels = idx_levels),
          lag          = as.integer(lg),
          n            = en$n,
          n_eff        = round(en$n_eff, 1),
          acf_index    = en$acf_x,
          acf_climate  = en$acf_y,
          pearson_r    = en$r,
          p_raw        = en$p_raw,
          p_eff        = en$p_eff,
          sig_eff      = sig_stars(en$p_eff),
          spearman_rho = unname(cs$estimate),
          p_spearman   = cs$p.value
        )
      })
    })
  })
}) |>
  dplyr::group_by(variable, index) |>
  dplyr::mutate(p_fdr_eff = stats::p.adjust(p_eff, method = "BH"), sig_fdr_eff = sig_stars(p_fdr_eff)) |>
  dplyr::ungroup()

lag_reg_summary <- lag_corr |>
  dplyr::group_by(variable, index, lag) |>
  dplyr::summarise(
    mean_r       = mean(pearson_r, na.rm = TRUE),
    sd_r         = sd(pearson_r, na.rm = TRUE),
    mean_rho     = mean(spearman_rho, na.rm = TRUE),
    mean_n_eff   = mean(n_eff, na.rm = TRUE),
    n_sig_eff    = sum(p_eff < 0.05, na.rm = TRUE),
    n_sig_fdr    = sum(p_fdr_eff < 0.05, na.rm = TRUE),
    .groups      = "drop"
  )

best_lag <- lag_reg_summary |>
  dplyr::group_by(variable, index) |>
  dplyr::slice_max(order_by = abs(mean_r), n = 1, with_ties = FALSE) |>
  dplyr::ungroup()

# --- 6. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage8_dir, "tables", "Stage8_Lagged_Correlations_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s8 <- list(
  Lag_Corr_Long     = lag_corr,
  Regional_Lag_Sum  = lag_reg_summary,
  Best_Lag_Summary  = best_lag,
  Index_ACF_Diag    = idx_acf
)

for (nm in names(sheets_s8)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s8[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s8[[nm]])), widths = "auto")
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
      strip.text         = ggplot2::element_text(face = "bold", size = base_size * 0.92),
      plot.title         = ggplot2::element_text(face = "bold", size = base_size * 1.18, hjust = 0),
      plot.subtitle      = ggplot2::element_text(color = "#4A5568", size = base_size * 0.92, hjust = 0),
      plot.caption       = ggplot2::element_text(color = "#4A5568", size = base_size * 0.80, hjust = 0),
      legend.position    = "top",
      panel.grid.major.y = ggplot2::element_line(color = "#E5E7EB", linewidth = 0.35)
    )
}

save_fig8 <- function(p, fname, w = 13.0, h = 7.0, dpi = 300) {
  ggplot2::ggsave(file.path(stage8_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage8_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

var_names <- c(
  T2M_anom         = "(a) Mean Temp (??T2M)",
  T2M_MAX_anom     = "(b) Max Temp (??T2M_MAX)",
  T2M_MIN_anom     = "(c) Min Temp (??T2M_MIN)",
  PRECTOTCORR_anom = "(d) Precipitation (??P)"
)

# Fig 8.1: Regional lagged correlation decay profiles (Lags 0-3)
reg_lag_plot <- lag_reg_summary |>
  dplyr::mutate(var_lbl = factor(as.character(variable), levels = var_levels, labels = var_names))

p_fig8_1 <- ggplot2::ggplot(reg_lag_plot, ggplot2::aes(x = factor(lag), y = mean_r, color = index, group = index)) +
  ggplot2::geom_hline(yintercept = 0, linetype = "dashed", color = "#4B5563") +
  ggplot2::geom_ribbon(ggplot2::aes(ymin = mean_r - sd_r, ymax = mean_r + sd_r, fill = index),
                       alpha = 0.14, color = NA) +
  ggplot2::geom_line(linewidth = 1.05) +
  ggplot2::geom_point(size = 2.8) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 2, scales = "free_y") +
  ggplot2::scale_color_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::scale_fill_manual(values  = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::labs(
    title = "Lagged Teleconnection Profiles Across Southeastern Turkiye (1981???2025)",
    subtitle = "Index at lag k correlates with climate anomaly at month t; ribbon shows ??1 SD across 9 provinces",
    x = "Lag (months)", y = "Mean Pearson r", color = "Index", fill = "Index"
  ) +
  theme_journal(10.5)

# Fig 8.2: Province x Lag heatmap for T2M_anom
hm_t2m <- lag_corr |>
  dplyr::filter(variable == "T2M_anom") |>
  dplyr::mutate(province = factor(province, levels = rev(prov_levels)))

p_fig8_2 <- ggplot2::ggplot(hm_t2m, ggplot2::aes(x = factor(lag), y = province, fill = pearson_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", pearson_r, sig_eff)), size = 3.0) +
  ggplot2::facet_wrap(~ index, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.35, 0.35), oob = scales::squish, name = "Pearson r") +
  ggplot2::labs(
    title = "Lagged Correlations for Mean Temperature Anomaly (??T2M, Lags 0???3)",
    subtitle = "Stars denote effective-sample-size adjusted p < 0.05 (Bretherton et al., 1999)",
    x = "Lag (months)", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 8.3: Province x Lag heatmap for PRECTOTCORR_anom
hm_pre <- lag_corr |>
  dplyr::filter(variable == "PRECTOTCORR_anom") |>
  dplyr::mutate(province = factor(province, levels = rev(prov_levels)))

p_fig8_3 <- ggplot2::ggplot(hm_pre, ggplot2::aes(x = factor(lag), y = province, fill = pearson_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", pearson_r, sig_eff)), size = 3.0) +
  ggplot2::facet_wrap(~ index, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#8C510A", mid = "#F7F7F7", high = "#01665E",
                                limits = c(-0.30, 0.30), oob = scales::squish, name = "Pearson r") +
  ggplot2::labs(
    title = "Lagged Correlations for Precipitation Anomaly (??P, Lags 0???3)",
    subtitle = "Stars denote autocorrelation-adjusted p < 0.05",
    x = "Lag (months)", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 8.4: Index autocorrelation diagnostic (Lags 0-6) - highlights ONI persistence
p_fig8_4 <- ggplot2::ggplot(idx_acf, ggplot2::aes(x = factor(lag), y = acf, fill = index)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.45) +
  ggplot2::geom_col(position = ggplot2::position_dodge(width = 0.72), width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::scale_fill_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::labs(
    title = "Autocorrelation Structure of Teleconnection Indices (Lags 0???6 Months)",
    subtitle = "ONI's high persistence inflates apparent lagged correlations relative to NAO and AO",
    x = "Lag (months)", y = "Autocorrelation (ACF)", fill = "Index"
  ) +
  theme_journal(10.5)

# Fig 8.5: Effective sample size (n_eff) across lags by index
p_fig8_5 <- ggplot2::ggplot(lag_reg_summary, ggplot2::aes(x = factor(lag), y = mean_n_eff, color = index, group = index)) +
  ggplot2::geom_line(linewidth = 1.0) +
  ggplot2::geom_point(size = 2.6) +
  ggplot2::facet_wrap(~ variable, nrow = 1) +
  ggplot2::scale_color_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::labs(
    title = "Effective Sample Size (n_eff) After Autocorrelation Adjustment",
    subtitle = "Lower n_eff for ONI reflects 3-month running-mean smoothing",
    x = "Lag (months)", y = "Mean n_eff", color = "Index"
  ) +
  theme_journal(10.0)

save_fig8(p_fig8_1, "Fig8_01_Lagged_Profiles_AllVars", w = 13.0, h = 7.4)
save_fig8(p_fig8_2, "Fig8_02_Lag_Heatmap_T2M",         w = 13.0, h = 5.8)
save_fig8(p_fig8_3, "Fig8_03_Lag_Heatmap_Precip",      w = 13.0, h = 5.8)
save_fig8(p_fig8_4, "Fig8_04_Index_ACF_Diagnostics",   w = 10.5, h = 5.4)
save_fig8(p_fig8_5, "Fig8_05_Effective_N_By_Lag",      w = 13.0, h = 4.8)

print(p_fig8_1)
print(p_fig8_2)
print(p_fig8_4)

# --- 8. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage8_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage8_dir))
} else {
  system2("xdg-open", shQuote(stage8_dir))
}

message("Stage 8 completed! Workbook: ", xlsx_path)