# ==============================================================================
# Stages 3-12: Full Teleconnection Analysis, XLSX Tables & PNG/TIFF Figures
# Author: Ahmet Solmaz | 9 Provinces | 1981-2025 | NASA POWER + NOAA
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(trend)
  library(Kendall)
  library(broom)
  library(car)
  library(openxlsx)
  library(scales)
  library(patchwork)
})

out_dir <- "outputs_teleconnections_1981_2025"
dir.create(file.path(out_dir, "tables"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out_dir, "figures_png"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

if (!exists("panel_df")) {
  panel_df <- readRDS(file.path(out_dir, "cache", "panel_df_1981_2025.rds"))
}

# Ensure phase columns exist
panel_df <- panel_df |>
  dplyr::mutate(
    season_year = dplyr::if_else(month == 12L, year + 1L, year),
    season = factor(
      dplyr::case_when(
        month %in% c(12L, 1L, 2L) ~ "Winter",
        month %in% c(3L, 4L, 5L)    ~ "Spring",
        month %in% c(6L, 7L, 8L)    ~ "Summer",
        TRUE                        ~ "Autumn"
      ),
      levels = c("Winter", "Spring", "Summer", "Autumn")
    ),
    enso_phase = dplyr::case_when(is.na(ONI) ~ NA_character_, ONI >= 0.5 ~ "El Nino", ONI <= -0.5 ~ "La Nina", TRUE ~ "Neutral"),
    nao_phase  = dplyr::case_when(is.na(NAO) ~ NA_character_, NAO >= 0.5 ~ "Positive", NAO <= -0.5 ~ "Negative", TRUE ~ "Neutral"),
    ao_phase   = dplyr::case_when(is.na(AO)  ~ NA_character_, AO  >= 0.5 ~ "Positive", AO  <= -0.5 ~ "Negative", TRUE ~ "Neutral")
  )

save_pub <- function(p, name, w = 11.5, h = 6.5, dpi = 300) {
  ggplot2::ggsave(file.path(out_dir, "figures_png", paste0(name, ".png")), p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(out_dir, "figures_tiff", paste0(name, ".tiff")), p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
}

vars_raw  <- c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR")
vars_anom <- c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRE_anom")
idx_cols  <- c("NAO", "ONI", "AO")

# --- Stage 3: Descriptive statistics ------------------------------------------
desc_overall <- panel_df |>
  tidyr::pivot_longer(dplyr::all_of(vars_raw), names_to = "var", values_to = "val") |>
  dplyr::group_by(province, var) |>
  dplyr::summarise(
    n = sum(!is.na(val)),
    mean = mean(val, na.rm = TRUE),
    sd = sd(val, na.rm = TRUE),
    min = min(val, na.rm = TRUE),
    max = max(val, na.rm = TRUE),
    cv = dplyr::if_else(abs(mean) > 1e-9, sd / abs(mean), NA_real_),
    .groups = "drop"
  )

desc_seasonal <- panel_df |>
  tidyr::pivot_longer(dplyr::all_of(vars_raw), names_to = "var", values_to = "val") |>
  dplyr::group_by(province, season, var) |>
  dplyr::summarise(mean = mean(val, na.rm = TRUE), sd = sd(val, na.rm = TRUE), .groups = "drop")

# --- Stage 4: Monthly climatological anomalies --------------------------------
clim_ref <- panel_df |>
  dplyr::group_by(province, month) |>
  dplyr::summarise(
    dplyr::across(dplyr::all_of(vars_raw), ~ mean(.x, na.rm = TRUE), .names = "{.col}_ref"),
    PRE_sd = sd(PRECTOTCORR, na.rm = TRUE),
    .groups = "drop"
  )

panel_anom <- panel_df |>
  dplyr::left_join(clim_ref, by = c("province", "month")) |>
  dplyr::mutate(
    T2M_anom     = T2M - T2M_ref,
    T2M_MAX_anom = T2M_MAX - T2M_MAX_ref,
    T2M_MIN_anom = T2M_MIN - T2M_MIN_ref,
    PRE_anom     = PRECTOTCORR - PRECTOTCORR_ref,
    PRE_pct_anom = dplyr::if_else(PRECTOTCORR_ref > 0, 100 * PRE_anom / PRECTOTCORR_ref, NA_real_),
    PRE_std_anom = dplyr::if_else(PRE_sd > 0, PRE_anom / PRE_sd, NA_real_),
    time_idx     = as.numeric(date - min(date)) / 365.25
  )

# --- Stage 5: Annual MK + Sen's Slope & Seasonal MK -------------------------
ann_df <- panel_df |>
  dplyr::group_by(province, year) |>
  dplyr::summarise(
    T2M = mean(T2M, na.rm = TRUE),
    T2M_MAX = mean(T2M_MAX, na.rm = TRUE),
    T2M_MIN = mean(T2M_MIN, na.rm = TRUE),
    PRECTOTCORR = sum(PRECTOTCORR, na.rm = TRUE),
    .groups = "drop"
  )

mk_annual <- ann_df |>
  tidyr::pivot_longer(dplyr::all_of(vars_raw), names_to = "var", values_to = "val") |>
  dplyr::group_by(province, var) |>
  dplyr::group_modify(~ {
    mk <- trend::mk.test(.x$val)
    ss <- trend::sens.slope(.x$val)
    tibble::tibble(
      tau = unname(mk$estimates["tau"]),
      z_mk = unname(mk$statistic),
      p_mk = mk$p.value,
      sen_per_yr = unname(ss$estimates),
      sen_per_decade = unname(ss$estimates) * 10
    )
  }) |>
  dplyr::ungroup()

smk_monthly <- panel_df |>
  tidyr::pivot_longer(dplyr::all_of(vars_raw), names_to = "var", values_to = "val") |>
  dplyr::group_by(province, var) |>
  dplyr::group_modify(~ {
    ts_obj <- ts(.x$val, start = c(1981, 1), frequency = 12)
    smk <- Kendall::SeasonalMannKendall(ts_obj)
    tibble::tibble(tau_seasonal = unname(smk$tau), sl_seasonal = unname(smk$sl), S_seasonal = unname(smk$S))
  }) |>
  dplyr::ungroup()

# --- Safe partial correlation (ppcor if installed, else lm residuals) --------
safe_pcor <- function(y, x, ctrl_df) {
  df <- dplyr::bind_cols(tibble::tibble(y = y, x = x), tibble::as_tibble(ctrl_df)) |> tidyr::drop_na()
  if (nrow(df) < 5) return(list(estimate = NA_real_, p.value = NA_real_))
  if (requireNamespace("ppcor", quietly = TRUE)) {
    pc <- ppcor::pcor.test(df$y, df$x, df[, -(1:2), drop = FALSE])
    return(list(estimate = unname(pc$estimate), p.value = unname(pc$p.value)))
  }
  ctrl_terms <- paste(names(df)[-(1:2)], collapse = " + ")
  ry <- resid(lm(stats::as.formula(paste("y ~", ctrl_terms)), data = df))
  rx <- resid(lm(stats::as.formula(paste("x ~", ctrl_terms)), data = df))
  ct <- stats::cor.test(ry, rx, method = "pearson")
  list(estimate = unname(ct$estimate), p.value = unname(ct$p.value))
}

# --- Stage 6 & 10: Pearson, Spearman & Partial Correlations ----------------
corr_partial <- panel_anom |>
  dplyr::group_by(province) |>
  dplyr::group_modify(~ {
    d <- .x
    purrr::map_dfr(vars_anom, function(y) {
      purrr::map_dfr(idx_cols, function(x) {
        ok <- stats::complete.cases(d[[y]], d[[x]])
        cp <- stats::cor.test(d[[y]][ok], d[[x]][ok], method = "pearson")
        cs <- stats::cor.test(d[[y]][ok], d[[x]][ok], method = "spearman", exact = FALSE)
        others <- setdiff(idx_cols, x)
        pc <- safe_pcor(d[[y]], d[[x]], d[, others])
        tibble::tibble(
          var_anom = y, index = x, n = sum(ok),
          pearson_r = unname(cp$estimate), p_pearson = cp$p.value,
          spearman_rho = unname(cs$estimate), p_spearman = cs$p.value,
          partial_r = pc$estimate, p_partial = pc$p.value
        )
      })
    }) |> dplyr::mutate(p_fdr_pearson = stats::p.adjust(p_pearson, method = "BH"))
  }) |>
  dplyr::ungroup()

# --- Stage 7: Seasonal correlations -----------------------------------------
seas_corr <- panel_anom |>
  tidyr::pivot_longer(dplyr::all_of(vars_anom), names_to = "var_anom", values_to = "y_val") |>
  tidyr::pivot_longer(dplyr::all_of(idx_cols), names_to = "index", values_to = "x_val") |>
  dplyr::group_by(province, season, var_anom, index) |>
  dplyr::summarise(
    n = sum(!is.na(y_val) & !is.na(x_val)),
    pearson_r = cor(y_val, x_val, use = "complete.obs", method = "pearson"),
    spearman_rho = cor(y_val, x_val, use = "complete.obs", method = "spearman"),
    .groups = "drop"
  )

# --- Stage 8: Lagged correlations (0..3 months) -------------------------------
lag_corr <- panel_anom |>
  dplyr::arrange(province, date) |>
  dplyr::group_by(province) |>
  dplyr::mutate(dplyr::across(dplyr::all_of(idx_cols), list(
    l0 = ~ .x, l1 = ~ dplyr::lag(.x, 1), l2 = ~ dplyr::lag(.x, 2), l3 = ~ dplyr::lag(.x, 3)
  ), .names = "{.col}__{.fn}")) |>
  dplyr::ungroup() |>
  tidyr::pivot_longer(matches("__(l0|l1|l2|l3)$"), names_to = "idx_lag", values_to = "x_lag") |>
  tidyr::separate(idx_lag, into = c("index", "lag"), sep = "__l") |>
  dplyr::mutate(lag = as.integer(lag)) |>
  tidyr::pivot_longer(dplyr::all_of(vars_anom), names_to = "var_anom", values_to = "y_val") |>
  dplyr::group_by(province, var_anom, index, lag) |>
  dplyr::summarise(r = cor(y_val, x_lag, use = "complete.obs"), .groups = "drop")

# --- Stage 9: Multiple linear regression (Anomaly + Trend control + VIF + DW)
mlr_diag <- panel_anom |>
  dplyr::group_by(province) |>
  dplyr::group_modify(~ {
    d <- .x |> tidyr::drop_na(dplyr::all_of(c(vars_anom, idx_cols, "time_idx")))
    purrr::map_dfr(vars_anom, function(y) {
      m <- lm(stats::as.formula(paste(y, "~ NAO + ONI + AO + time_idx")), data = d)
      dw <- car::durbinWatsonTest(m)
      v  <- car::vif(m)
      g  <- broom::glance(m)
      broom::tidy(m, conf.int = TRUE) |>
        dplyr::mutate(
          model_y = y, adj_r2 = g$adj.r.squared,
          dw_stat = dw$dw, dw_p = dw$p,
          vif_NAO = v["NAO"], vif_ONI = v["ONI"], vif_AO = v["AO"], vif_time = v["time_idx"]
        )
    })
  }) |>
  dplyr::ungroup()

# --- Stage 11: Temporal stability (1981-2002 vs 2003-2025) ------------------
fisher_z_p <- function(r1, n1, r2, n2) {
  if (any(is.na(c(r1, r2, n1, n2))) || min(n1, n2) <= 3) return(NA_real_)
  r1 <- max(min(r1, 0.999), -0.999); r2 <- max(min(r2, 0.999), -0.999)
  z1 <- 0.5 * log((1 + r1) / (1 - r1)); z2 <- 0.5 * log((1 + r2) / (1 - r2))
  se <- sqrt(1 / (n1 - 3) + 1 / (n2 - 3))
  2 * (1 - stats::pnorm(abs(z1 - z2) / se))
}

stab_corr <- panel_anom |>
  dplyr::mutate(period = dplyr::if_else(year <= 2002L, "P1_1981_2002", "P2_2003_2025")) |>
  tidyr::pivot_longer(dplyr::all_of(vars_anom), names_to = "var_anom", values_to = "y_val") |>
  tidyr::pivot_longer(dplyr::all_of(idx_cols), names_to = "index", values_to = "x_val") |>
  dplyr::group_by(province, var_anom, index, period) |>
  dplyr::summarise(n = sum(!is.na(y_val) & !is.na(x_val)), r = cor(y_val, x_val, use = "complete.obs"), .groups = "drop") |>
  tidyr::pivot_wider(names_from = period, values_from = c(n, r)) |>
  dplyr::rowwise() |>
  dplyr::mutate(fisher_p = fisher_z_p(r_P1_1981_2002, n_P1_1981_2002, r_P2_2003_2025, n_P2_2003_2025)) |>
  dplyr::ungroup()

stab_slopes <- panel_anom |>
  dplyr::mutate(period = dplyr::if_else(year <= 2002L, "P1_1981_2002", "P2_2003_2025")) |>
  dplyr::group_by(province, period) |>
  dplyr::group_modify(~ {
    d <- .x
    purrr::map_dfr(vars_anom, function(y) {
      m <- lm(stats::as.formula(paste(y, "~ NAO + ONI + AO")), data = d)
      broom::tidy(m) |> dplyr::filter(term %in% idx_cols) |> dplyr::mutate(model_y = y)
    })
  }) |>
  dplyr::ungroup()

# --- Stage 12: Phase composites (ENSO, NAO, AO) -------------------------------
comp_phase <- dplyr::bind_rows(
  panel_anom |> dplyr::mutate(regime = "ENSO", phase = enso_phase),
  panel_anom |> dplyr::mutate(regime = "NAO",  phase = nao_phase),
  panel_anom |> dplyr::mutate(regime = "AO",   phase = ao_phase)
) |>
  dplyr::filter(!is.na(phase)) |>
  dplyr::group_by(province, regime, phase) |>
  dplyr::summarise(
    n = dplyr::n(),
    dplyr::across(dplyr::all_of(vars_anom), ~ mean(.x, na.rm = TRUE), .names = "mean_{.col}"),
    .groups = "drop"
  )

# --- Export Excel Workbook ----------------------------------------------------
wb <- openxlsx::createWorkbook()
sheets <- list(
  Desc_Overall = desc_overall, Desc_Seasonal = desc_seasonal,
  MK_Annual = mk_annual, SMK_Monthly = smk_monthly,
  Corr_Partial = corr_partial, Seasonal_Corr = seas_corr,
  Lag_Corr = lag_corr, MLR_Diag = mlr_diag,
  Stability_Corr = stab_corr, Stability_Slopes = stab_slopes,
  Composites = comp_phase
)
for (nm in names(sheets)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets[[nm]])
}
openxlsx::saveWorkbook(wb, file.path(out_dir, "tables", "teleconnections_full_1981_2025.xlsx"), overwrite = TRUE)

# --- Key Figures (PNG + TIFF) -------------------------------------------------
p_heat <- ggplot2::ggplot(corr_partial, ggplot2::aes(x = index, y = province, fill = pearson_r)) +
  ggplot2::geom_tile(color = "white") +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", pearson_r, dplyr::if_else(p_fdr_pearson < 0.05, "*", ""))), size = 2.8) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "white", high = "#B2182B", limits = c(-0.5, 0.5), oob = scales::squish) +
  ggplot2::facet_wrap(~ var_anom, nrow = 1) +
  ggplot2::labs(title = "Teleconnection Pearson Correlations (1981-2025 Anomalies)",
                subtitle = "* BH-FDR adjusted p < 0.05 | Southeastern Turkiye (9 provinces)",
                x = NULL, y = NULL, fill = "r") +
  ggplot2::theme_minimal(base_size = 10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())
save_pub(p_heat, "Fig07_Correlation_Heatmap", w = 13, h = 5.5)

p_lag <- ggplot2::ggplot(lag_corr |> dplyr::filter(var_anom %in% c("T2M_anom", "PRE_anom")),
                         ggplot2::aes(x = factor(lag), y = r, color = index, group = index)) +
  ggplot2::geom_hline(yintercept = 0, linetype = "dashed", color = "grey50") +
  ggplot2::stat_summary(fun = mean, geom = "line", linewidth = 1) +
  ggplot2::stat_summary(fun = mean, geom = "point", size = 2.2) +
  ggplot2::facet_grid(var_anom ~ province, scales = "free_y") +
  ggplot2::labs(title = "Mean Lagged Correlations (Lags 0-3 Months)", x = "Lag (months)", y = "Pearson r", color = "Index") +
  ggplot2::theme_bw(base_size = 9.5)
save_pub(p_lag, "Fig09_Lagged_Correlations", w = 14, h = 6.5)

p_comp <- ggplot2::ggplot(comp_phase |> dplyr::filter(regime == "ENSO"),
                          ggplot2::aes(x = phase, y = mean_PRE_anom, fill = phase)) +
  ggplot2::geom_col(width = 0.65) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.4) +
  ggplot2::facet_wrap(~ province, nrow = 3) +
  ggplot2::labs(title = "ENSO Phase Composite: Mean Precipitation Anomaly (1981-2025)",
                x = NULL, y = "Precipitation Anomaly (mm/month)") +
  ggplot2::theme_minimal(base_size = 10) +
  ggplot2::theme(legend.position = "none", axis.text.x = ggplot2::element_text(angle = 20, hjust = 1))
save_pub(p_comp, "Fig13_ENSO_Precip_Composite", w = 11.5, h = 7.5)

message("Completed! Excel workbook & key figures saved in: ", out_dir)