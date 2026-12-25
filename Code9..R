# ==============================================================================
# Stage 9: Multiple Linear Regression (NAO + ONI + AO + Seasonality + Trend)
# Author: Ahmet Solmaz | 9 Provinces | 1981-2025 | NASA POWER + NOAA
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(broom)
  library(car)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage9_dir <- file.path(getwd(), "outputs_stage9_mlr_1981_2025")
dir.create(file.path(stage9_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage9_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage9_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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
var_levels <- c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR")
idx_terms  <- c("NAO", "ONI", "AO")

sig_stars <- function(p) {
  dplyr::case_when(
    is.na(p)  ~ "",
    p < 0.001 ~ "***",
    p < 0.01  ~ "**",
    p < 0.05  ~ "*",
    TRUE      ~ ""
  )
}

# --- 3. Prepare covariates (seasonality harmonics + linear trend) -------------
df_s9 <- panel_df |>
  dplyr::mutate(
    province    = factor(province, levels = prov_levels),
    year        = as.integer(year),
    month       = as.integer(month),
    date        = lubridate::make_date(year, month, 1L),
    time_dec    = as.numeric(date - as.Date("1981-01-01")) / 365.25,
    sin1        = sin(2 * pi * month / 12),
    cos1        = cos(2 * pi * month / 12),
    sin2        = sin(4 * pi * month / 12),
    cos2        = cos(4 * pi * month / 12),
    month_f     = factor(month)
  ) |>
  dplyr::arrange(province, date)

# Standardized indices for comparable effect sizes (beta_std)
df_s9 <- df_s9 |>
  dplyr::mutate(
    NAO_z = as.numeric(scale(NAO)),
    ONI_z = as.numeric(scale(ONI)),
    AO_z  = as.numeric(scale(AO))
  )

# --- 4. Fit province-level MLR models (Controlled for Seasonality & Trend) ---
has_sandwich <- requireNamespace("sandwich", quietly = TRUE) && requireNamespace("lmtest", quietly = TRUE)

coef_rows <- list()
diag_rows <- list()

for (prov in prov_levels) {
  d <- dplyr::filter(df_s9, province == prov)
  for (y in var_levels) {
    # Base controlled model: Y ~ NAO + ONI + AO + harmonics + trend
    fml_raw <- stats::as.formula(paste(y, "~ NAO + ONI + AO + sin1 + cos1 + sin2 + cos2 + time_dec"))
    m_raw   <- stats::lm(fml_raw, data = d)
    
    # Standardized index model (same controls) for comparable beta_std
    y_std_vec <- as.numeric(scale(d[[y]]))
    d_std <- d
    d_std[[y]] <- y_std_vec
    m_std <- stats::lm(fml_raw, data = d_std)
    
    # Diagnostics: VIF, Durbin-Watson, Ljung-Box (lag 1 & 12), AIC/BIC, Adj R2
    g <- broom::glance(m_raw)
    dw <- tryCatch(car::durbinWatsonTest(m_raw), error = function(e) list(dw = NA_real_, p = NA_real_))
    lb1 <- stats::Box.test(stats::residuals(m_raw), lag = 1,  type = "Ljung-Box")
    lb12 <- stats::Box.test(stats::residuals(m_raw), lag = 12, type = "Ljung-Box")
    
    vif_vals <- tryCatch({
      v <- car::vif(m_raw)
      if (is.matrix(v)) v[, "GVIF^(1/(2*Df))"] else v
    }, error = function(e) numeric(0))
    
    diag_rows[[length(diag_rows) + 1L]] <- tibble::tibble(
      province    = factor(prov, levels = prov_levels),
      variable    = factor(y, levels = var_levels),
      n           = stats::nobs(m_raw),
      r2          = g$r.squared,
      adj_r2      = g$adj.r.squared,
      sigma       = g$sigma,
      f_stat      = g$statistic,
      f_p_value   = g$p.value,
      aic         = g$AIC,
      bic         = g$BIC,
      dw_stat     = unname(dw$dw),
      dw_p        = unname(dw$p),
      lb1_p       = unname(lb1$p.value),
      lb12_p      = unname(lb12$p.value),
      vif_NAO     = unname(vif_vals["NAO"]),
      vif_ONI     = unname(vif_vals["ONI"]),
      vif_AO      = unname(vif_vals["AO"]),
      vif_time    = unname(vif_vals["time_dec"])
    )
    
    # Tidy OLS & HAC (Newey-West) robust SEs for teleconnection terms + trend
    td_ols <- broom::tidy(m_raw, conf.int = TRUE) |>
      dplyr::filter(term %in% c(idx_terms, "time_dec"))
    
    td_std <- broom::tidy(m_std, conf.int = FALSE) |>
      dplyr::filter(term %in% c(idx_terms, "time_dec")) |>
      dplyr::select(term, beta_std = estimate)
    
    if (has_sandwich) {
      vc_hac <- sandwich::NeweyWest(m_raw, lag = 6, prewhite = FALSE)
      ct_hac <- lmtest::coeftest(m_raw, vcov. = vc_hac)
      ci_hac <- stats::confint(ct_hac)
      hac_df <- tibble::tibble(
        term        = rownames(ct_hac),
        hac_se      = as.numeric(ct_hac[, "Std. Error"]),
        hac_p       = as.numeric(ct_hac[, "Pr(>|t|)"]),
        hac_ci_low  = as.numeric(ci_hac[, 1]),
        hac_ci_high = as.numeric(ci_hac[, 2])
      ) |> dplyr::filter(term %in% c(idx_terms, "time_dec"))
    } else {
      hac_df <- td_ols |>
        dplyr::transmute(term = term, hac_se = std.error, hac_p = p.value, hac_ci_low = conf.low, hac_ci_high = conf.high)
    }
    
    merged_t <- td_ols |>
      dplyr::left_join(td_std, by = "term") |>
      dplyr::left_join(hac_df, by = "term") |>
      dplyr::mutate(
        province = factor(prov, levels = prov_levels),
        variable = factor(y, levels = var_levels),
        sig_ols  = sig_stars(p.value),
        sig_hac  = sig_stars(hac_p)
      )
    
    coef_rows[[length(coef_rows) + 1L]] <- merged_t
  }
}

mlr_coefs <- dplyr::bind_rows(coef_rows) |>
  dplyr::group_by(variable, term) |>
  dplyr::mutate(p_fdr_hac = stats::p.adjust(hac_p, method = "BH"), sig_fdr_hac = sig_stars(p_fdr_hac)) |>
  dplyr::ungroup()

mlr_diag <- dplyr::bind_rows(diag_rows)

# Compact wide table of VIF & autocorrelation diagnostics
diag_wide <- mlr_diag |>
  dplyr::select(province, variable, adj_r2, dw_stat, dw_p, lb1_p, lb12_p, vif_NAO, vif_ONI, vif_AO, vif_time)

# --- 5. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage9_dir, "tables", "Stage9_MLR_Models_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s9 <- list(
  Model_Diagnostics = mlr_diag,
  Coefficients_HAC  = mlr_coefs,
  VIF_Autocorr_Sum  = diag_wide
)

for (nm in names(sheets_s9)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s9[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s9[[nm]])), widths = "auto")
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
      strip.text         = ggplot2::element_text(face = "bold", size = base_size * 0.92),
      plot.title         = ggplot2::element_text(face = "bold", size = base_size * 1.18, hjust = 0),
      plot.subtitle      = ggplot2::element_text(color = "#4A5568", size = base_size * 0.92, hjust = 0),
      plot.caption       = ggplot2::element_text(color = "#4A5568", size = base_size * 0.80, hjust = 0),
      legend.position    = "top",
      panel.grid.major.y = ggplot2::element_line(color = "#E5E7EB", linewidth = 0.35)
    )
}

save_fig9 <- function(p, fname, w = 13.0, h = 6.8, dpi = 300) {
  ggplot2::ggsave(file.path(stage9_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage9_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

var_names <- c(
  T2M         = "(a) Mean Temp (T2M)",
  T2M_MAX     = "(b) Max Temp (T2M_MAX)",
  T2M_MIN     = "(c) Min Temp (T2M_MIN)",
  PRECTOTCORR = "(d) Precipitation (P)"
)

# Fig 9.1: Standardized regression coefficients (beta_std) with HAC 95% CI
idx_coef_df <- mlr_coefs |>
  dplyr::filter(term %in% idx_terms) |>
  dplyr::mutate(
    var_lbl  = factor(as.character(variable), levels = var_levels, labels = var_names),
    province = factor(province, levels = rev(prov_levels)),
    term     = factor(term, levels = idx_terms)
  )

p_fig9_1 <- ggplot2::ggplot(idx_coef_df, ggplot2::aes(x = beta_std, y = province, color = term)) +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed", color = "#374151") +
  ggplot2::geom_point(position = ggplot2::position_dodge(width = 0.65), size = 2.4) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1, scales = "free_x") +
  ggplot2::scale_color_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3")) +
  ggplot2::labs(
    title = "Standardized Multiple Regression Coefficients (Seasonality & Trend Controlled)",
    subtitle = "Effect size per 1 SD index shift across nine provinces (1981???2025)",
    x = "Standardized ??", y = NULL, color = "Index"
  ) +
  theme_journal(10.2)

# Fig 9.2: Adjusted R2 across provinces and variables
diag_plot <- mlr_diag |>
  dplyr::mutate(
    var_lbl  = factor(as.character(variable), levels = var_levels, labels = var_names),
    province = factor(province, levels = rev(prov_levels))
  )

p_fig9_2 <- ggplot2::ggplot(diag_plot, ggplot2::aes(x = adj_r2, y = province, fill = var_lbl)) +
  ggplot2::geom_col(position = ggplot2::position_dodge(width = 0.75), width = 0.68, color = "black", linewidth = 0.25) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_brewer(palette = "Set2", guide = "none") +
  ggplot2::labs(
    title = "Adjusted R?? of Controlled Multiple Linear Regression Models",
    subtitle = "Includes NAO, ONI, AO, harmonic seasonality (sin/cos), and linear trend",
    x = "Adjusted R??", y = NULL
  ) +
  theme_journal(10.2)

# Fig 9.3: HAC-adjusted significance heatmap (beta_std with FDR stars)
p_fig9_3 <- ggplot2::ggplot(idx_coef_df, ggplot2::aes(x = term, y = province, fill = beta_std)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", beta_std, sig_fdr_hac)), size = 3.0) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.25, 0.25), oob = scales::squish, name = "Std. ??") +
  ggplot2::labs(
    title = "Teleconnection Effect Sizes Under Newey-West HAC Inference",
    subtitle = "Stars indicate BH-FDR adjusted HAC p < 0.05",
    x = "Index", y = NULL
  ) +
  theme_journal(10.2) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 9.4: Multicollinearity (VIF) diagnostic
vif_long <- mlr_diag |>
  dplyr::select(province, variable, vif_NAO, vif_ONI, vif_AO, vif_time) |>
  tidyr::pivot_longer(starts_with("vif_"), names_to = "predictor", values_to = "vif") |>
  dplyr::mutate(
    predictor = dplyr::recode(predictor, vif_NAO = "NAO", vif_ONI = "ONI", vif_AO = "AO", vif_time = "Trend"),
    var_lbl   = factor(as.character(variable), levels = var_levels, labels = var_names)
  )

p_fig9_4 <- ggplot2::ggplot(vif_long, ggplot2::aes(x = predictor, y = vif, fill = predictor)) +
  ggplot2::geom_hline(yintercept = 5, linetype = "dashed", color = "#B2182B") +
  ggplot2::geom_boxplot(outlier.size = 0.8, linewidth = 0.35) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_brewer(palette = "Pastel1", guide = "none") +
  ggplot2::labs(
    title = "Multicollinearity Diagnostics (Variance Inflation Factors)",
    subtitle = "Dashed line marks VIF = 5 threshold; low VIF confirms independent index estimation",
    x = NULL, y = "VIF"
  ) +
  theme_journal(10.2)

# Fig 9.5: Residual autocorrelation diagnostics (Durbin-Watson & Ljung-Box lag-12 p)
ac_long <- mlr_diag |>
  dplyr::select(province, variable, dw_p, lb1_p, lb12_p) |>
  tidyr::pivot_longer(c(dw_p, lb1_p, lb12_p), names_to = "test", values_to = "p_val") |>
  dplyr::mutate(
    test    = dplyr::recode(test, dw_p = "Durbin-Watson p", lb1_p = "Ljung-Box (lag 1) p", lb12_p = "Ljung-Box (lag 12) p"),
    var_lbl = factor(as.character(variable), levels = var_levels, labels = var_names)
  )

p_fig9_5 <- ggplot2::ggplot(ac_long, ggplot2::aes(x = province, y = p_val, color = test, group = test)) +
  ggplot2::geom_hline(yintercept = 0.05, linetype = "dashed", color = "#B2182B") +
  ggplot2::geom_point(size = 2.3) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 2) +
  ggplot2::labs(
    title = "Residual Autocorrelation Tests Across Provinces",
    subtitle = "Values below 0.05 indicate remaining serial correlation (addressed via HAC SEs)",
    x = NULL, y = "p-value", color = "Test"
  ) +
  theme_journal(10.0) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 25, hjust = 1))

save_fig9(p_fig9_1, "Fig9_01_MLR_Std_Betas",          w = 14.0, h = 6.2)
save_fig9(p_fig9_2, "Fig9_02_MLR_Adjusted_R2",        w = 14.0, h = 5.6)
save_fig9(p_fig9_3, "Fig9_03_MLR_HAC_Heatmap",        w = 14.0, h = 6.2)
save_fig9(p_fig9_4, "Fig9_04_MLR_VIF_Diagnostics",    w = 13.5, h = 5.2)
save_fig9(p_fig9_5, "Fig9_05_Residual_Autocorr_Tests", w = 13.5, h = 6.8)

print(p_fig9_1)
print(p_fig9_2)
print(p_fig9_3)

# --- 7. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage9_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage9_dir))
} else {
  system2("xdg-open", shQuote(stage9_dir))
}

message("Stage 9 completed! Workbook: ", xlsx_path)