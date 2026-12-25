# ==============================================================================
# Stage 10: Partial Correlation Analysis (1981-2025) - Publication Figures + XLSX
# Author: Ahmet Solmaz | 9 Provinces | Monthly Anomalies | NASA POWER + NOAA
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage10_dir <- file.path(getwd(), "outputs_stage10_partial_corr_1981_2025")
dir.create(file.path(stage10_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage10_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage10_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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

# --- 3. Monthly climatological anomalies --------------------------------------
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

# --- 4. Partial correlation helper (ppcor if installed, else residual OLS) ---
calc_partial <- function(y, x, z_mat) {
  df <- dplyr::bind_cols(tibble::tibble(y = y, x = x), tibble::as_tibble(z_mat)) |>
    tidyr::drop_na()
  n <- nrow(df)
  k <- ncol(z_mat)
  if (n <= k + 4) {
    return(list(n = n, r = NA_real_, ci_l = NA_real_, ci_h = NA_real_, p = NA_real_))
  }
  
  if (requireNamespace("ppcor", quietly = TRUE)) {
    pc <- ppcor::pcor.test(df$y, df$x, df[, -(1:2), drop = FALSE])
    r_val <- unname(pc$estimate)
    p_val <- unname(pc$p.value)
  } else {
    ctrl_fml <- paste(names(df)[-(1:2)], collapse = " + ")
    ry <- stats::residuals(stats::lm(stats::as.formula(paste("y ~", ctrl_fml)), data = df))
    rx <- stats::residuals(stats::lm(stats::as.formula(paste("x ~", ctrl_fml)), data = df))
    ct <- stats::cor.test(ry, rx, method = "pearson")
    r_val <- unname(ct$estimate)
    p_val <- unname(ct$p.value)
  }
  
  # Fisher z 95% CI with df = n - k - 3
  df_eff <- max(1, n - k - 3)
  r_clamped <- max(min(r_val, 0.999), -0.999)
  z_val <- 0.5 * log((1 + r_clamped) / (1 - r_clamped))
  se_z  <- 1 / sqrt(df_eff)
  z_l   <- z_val - stats::qnorm(0.975) * se_z
  z_h   <- z_val + stats::qnorm(0.975) * se_z
  ci_l  <- (exp(2 * z_l) - 1) / (exp(2 * z_l) + 1)
  ci_h  <- (exp(2 * z_h) - 1) / (exp(2 * z_h) + 1)
  
  list(n = n, r = r_val, ci_l = ci_l, ci_h = ci_h, p = p_val)
}

# --- 5. Compute zero-order & partial correlations -----------------------------
pcor_tbl <- purrr::map_dfr(prov_levels, function(prov) {
  d <- dplyr::filter(df_anom, province == prov)
  purrr::map_dfr(var_levels, function(y) {
    purrr::map_dfr(idx_levels, function(idx) {
      ctrls <- setdiff(idx_levels, idx)
      ok <- stats::complete.cases(d[[y]], d[[idx]])
      cp <- stats::cor.test(d[[y]][ok], d[[idx]][ok], method = "pearson")
      pc <- calc_partial(d[[y]], d[[idx]], d[, ctrls, drop = FALSE])
      
      tibble::tibble(
        province       = factor(prov, levels = prov_levels),
        variable       = factor(y, levels = var_levels),
        index          = factor(idx, levels = idx_levels),
        controls       = paste(ctrls, collapse = "+"),
        n_zero         = sum(ok),
        zero_r         = unname(cp$estimate),
        zero_p         = cp$p.value,
        n_partial      = pc$n,
        partial_r      = pc$r,
        partial_ci_l   = pc$ci_l,
        partial_ci_h   = pc$ci_h,
        p_partial      = pc$p,
        sig_partial    = sig_stars(pc$p),
        delta_r        = pc$r - unname(cp$estimate),
        abs_attenuation = abs(unname(cp$estimate)) - abs(pc$r)
      )
    })
  })
}) |>
  dplyr::group_by(variable) |>
  dplyr::mutate(
    p_fdr_zero    = stats::p.adjust(zero_p, method = "BH"),
    p_fdr_partial = stats::p.adjust(p_partial, method = "BH"),
    sig_fdr_p     = sig_stars(p_fdr_partial)
  ) |>
  dplyr::ungroup()

reg_pcor <- pcor_tbl |>
  dplyr::group_by(variable, index, controls) |>
  dplyr::summarise(
    mean_zero_r    = mean(zero_r, na.rm = TRUE),
    mean_partial_r = mean(partial_r, na.rm = TRUE),
    mean_delta_r   = mean(delta_r, na.rm = TRUE),
    mean_atten     = mean(abs_attenuation, na.rm = TRUE),
    n_sig_fdr_p    = sum(p_fdr_partial < 0.05, na.rm = TRUE),
    .groups        = "drop"
  )

wide_partial <- pcor_tbl |>
  dplyr::mutate(lbl = sprintf("%.2f%s", partial_r, sig_fdr_p)) |>
  dplyr::select(province, variable, index, lbl) |>
  tidyr::pivot_wider(names_from = index, values_from = lbl)

# --- 6. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage10_dir, "tables", "Stage10_Partial_Correlations_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s10 <- list(
  Partial_Corr_Long = pcor_tbl,
  Regional_Summary  = reg_pcor,
  Wide_Partial_FDR  = wide_partial
)

for (nm in names(sheets_s10)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s10[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s10[[nm]])), widths = "auto")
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

save_fig10 <- function(p, fname, w = 13.5, h = 6.5, dpi = 300) {
  ggplot2::ggsave(file.path(stage10_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage10_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

var_names <- c(
  T2M_anom         = "(a) Mean Temp (??T2M)",
  T2M_MAX_anom     = "(b) Max Temp (??T2M_MAX)",
  T2M_MIN_anom     = "(c) Min Temp (??T2M_MIN)",
  PRECTOTCORR_anom = "(d) Precipitation (??P)"
)

plot_df <- pcor_tbl |>
  dplyr::mutate(
    var_lbl  = factor(as.character(variable), levels = var_levels, labels = var_names),
    province = factor(province, levels = rev(prov_levels))
  )

# Fig 10.1: Partial correlation heatmap (BH-FDR stars)
p_fig10_1 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = index, y = province, fill = partial_r)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f%s", partial_r, sig_fdr_p)), size = 3.0) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.30, 0.30), oob = scales::squish, name = "Partial r") +
  ggplot2::labs(
    title = "Partial Correlation Matrices Controlling for Co-Varying Indices (1981???2025)",
    subtitle = "Each index evaluated while holding the other two indices constant; stars denote BH-FDR p < 0.05",
    x = "Index", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 10.2: Zero-order vs Partial correlation dumbbell comparison
comp_long <- pcor_tbl |>
  dplyr::select(province, var_lbl = variable, index, zero_r, partial_r) |>
  dplyr::mutate(var_lbl = factor(as.character(var_lbl), levels = var_levels, labels = var_names)) |>
  tidyr::pivot_longer(c(zero_r, partial_r), names_to = "type", values_to = "r_val") |>
  dplyr::mutate(type = dplyr::recode(type, zero_r = "Zero-order r", partial_r = "Partial r"))

p_fig10_2 <- ggplot2::ggplot(pcor_tbl |> dplyr::mutate(var_lbl = factor(as.character(variable), levels = var_levels, labels = var_names)),
                             ggplot2::aes(y = province)) +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed", color = "#4B5563") +
  ggplot2::geom_segment(ggplot2::aes(x = zero_r, xend = partial_r, yend = province), color = "#9CA3AF", linewidth = 0.8) +
  ggplot2::geom_point(ggplot2::aes(x = zero_r, shape = "Zero-order r"), color = "#4B5563", size = 2.3) +
  ggplot2::geom_point(ggplot2::aes(x = partial_r, color = index, shape = "Partial r"), size = 2.7) +
  ggplot2::facet_grid(index ~ var_lbl, scales = "free_x") +
  ggplot2::scale_color_manual(values = c("NAO" = "#1B9E77", "ONI" = "#D95F02", "AO" = "#7570B3"), guide = "none") +
  ggplot2::scale_shape_manual(values = c("Zero-order r" = 1, "Partial r" = 16), name = "Metric") +
  ggplot2::labs(
    title = "Zero-Order vs. Partial Correlations Across All Nine Provinces",
    subtitle = "Segments show attenuation or amplification after removing shared index covariance",
    x = "Correlation Coefficient", y = NULL
  ) +
  theme_journal(9.8)

# Fig 10.3: Regional mean Zero-order vs Partial correlation bars
reg_long <- reg_pcor |>
  dplyr::mutate(var_lbl = factor(as.character(variable), levels = var_levels, labels = var_names)) |>
  tidyr::pivot_longer(c(mean_zero_r, mean_partial_r), names_to = "metric", values_to = "val") |>
  dplyr::mutate(metric = dplyr::recode(metric, mean_zero_r = "Zero-order r", mean_partial_r = "Partial r"))

p_fig10_3 <- ggplot2::ggplot(reg_long, ggplot2::aes(x = index, y = val, fill = metric)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.45) +
  ggplot2::geom_col(position = ggplot2::position_dodge(width = 0.72), width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_manual(values = c("Zero-order r" = "#94A3B8", "Partial r" = "#1B365D")) +
  ggplot2::labs(
    title = "Regional Mean Zero-Order vs. Partial Correlations (1981???2025)",
    subtitle = "9-province average before and after controlling for co-varying circulation indices",
    x = "Index", y = "Mean r", fill = "Type"
  ) +
  theme_journal(10.5)

# Fig 10.4: Forest plot of Partial r with 95% CI
p_fig10_4 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = partial_r, y = province, color = p_fdr_partial < 0.05)) +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed", color = "#374151") +
  ggplot2::geom_errorbarh(ggplot2::aes(xmin = partial_ci_l, xmax = partial_ci_h), height = 0.25) +
  ggplot2::geom_point(size = 2.3) +
  ggplot2::facet_grid(index ~ variable, scales = "free_x") +
  ggplot2::scale_color_manual(values = c("TRUE" = "#B2182B", "FALSE" = "#6B7280"), labels = c("FDR p >= 0.05", "FDR p < 0.05")) +
  ggplot2::labs(
    title = "Forest Plot of Partial Correlations with Approximate 95% CIs",
    subtitle = "Red points denote BH-FDR adjusted significance after controlling for remaining indices",
    x = "Partial r (95% CI)", y = NULL, color = "Significance"
  ) +
  theme_journal(9.8)

# Fig 10.5: Attenuation / amplification heatmap (|zero_r| - |partial_r|)
p_fig10_5 <- ggplot2::ggplot(plot_df, ggplot2::aes(x = index, y = province, fill = abs_attenuation)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%+.2f", abs_attenuation)), size = 3.0) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#01665E", mid = "#F7F7F7", high = "#D95F02",
                                midpoint = 0, name = "|r| Change") +
  ggplot2::labs(
    title = "Shared-Covariance Attenuation in Teleconnection Magnitudes",
    subtitle = "Positive values show |r| reduction after controlling for other indices; negative shows amplification",
    x = "Index", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.4, "cm"))

save_fig10(p_fig10_1, "Fig10_01_Partial_Corr_Heatmap",    w = 14.5, h = 6.2)
save_fig10(p_fig10_2, "Fig10_02_Zero_vs_Partial_Dumbbell", w = 15.0, h = 8.4)
save_fig10(p_fig10_3, "Fig10_03_Regional_Zero_vs_Partial", w = 13.5, h = 5.8)
save_fig10(p_fig10_4, "Fig10_04_Partial_Forest_Plot",     w = 14.5, h = 8.2)
save_fig10(p_fig10_5, "Fig10_05_Covariance_Attenuation",   w = 14.5, h = 6.2)

print(p_fig10_1)
print(p_fig10_3)
print(p_fig10_5)

# --- 7. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage10_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage10_dir))
} else {
  system2("xdg-open", shQuote(stage10_dir))
}

message("Stage 10 completed! Workbook: ", xlsx_path)