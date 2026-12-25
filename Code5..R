# ==============================================================================
# Stage 5: Mann-Kendall, Sen's Slope & Seasonal MK Trends (1981-2025)
# Author: Ahmet Solmaz | 9 Provinces | NASA POWER | Publication Outputs + XLSX
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(trend)
  library(Kendall)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage5_dir <- file.path(getwd(), "outputs_stage5_trends_1981_2025")
dir.create(file.path(stage5_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage5_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage5_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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

vars_clim <- c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR")

sig_stars <- function(p) {
  dplyr::case_when(
    is.na(p)    ~ "",
    p < 0.001   ~ "***",
    p < 0.01    ~ "**",
    p < 0.05    ~ "*",
    p < 0.10    ~ ".",
    TRUE        ~ "ns"
  )
}

trend_dir <- function(tau, p) {
  dplyr::case_when(
    is.na(p) | p >= 0.05 ~ "No significant trend",
    tau > 0               ~ "Increasing",
    tau < 0               ~ "Decreasing",
    TRUE                  ~ "No significant trend"
  )
}

df_s5 <- panel_df |>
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
      levels = c("Winter (DJF)", "Spring (MAM)", "Summer (JJA)", "Autumn (SON)")
    )
  ) |>
  dplyr::arrange(province, date)

# --- 3. Annual series & MK + Sen's Slope --------------------------------------
ann_df <- df_s5 |>
  dplyr::group_by(province, year) |>
  dplyr::summarise(
    T2M         = mean(T2M, na.rm = TRUE),
    T2M_MAX     = mean(T2M_MAX, na.rm = TRUE),
    T2M_MIN     = mean(T2M_MIN, na.rm = TRUE),
    PRECTOTCORR = sum(PRECTOTCORR, na.rm = TRUE),
    .groups = "drop"
  )

mk_annual <- ann_df |>
  tidyr::pivot_longer(dplyr::all_of(vars_clim), names_to = "variable", values_to = "val") |>
  dplyr::group_by(province, variable) |>
  dplyr::group_modify(~ {
    x  <- .x$val
    mk <- trend::mk.test(x)
    ss <- trend::sens.slope(x)
    tau_v <- unname(mk$estimates["tau"])
    p_v   <- mk$p.value
    sen_yr <- unname(ss$estimates)
    mean_v <- mean(x, na.rm = TRUE)
    tibble::tibble(
      n_years        = length(x),
      mean_val       = mean_v,
      tau            = tau_v,
      z_mk           = unname(mk$statistic),
      p_mk           = p_v,
      sig            = sig_stars(p_v),
      direction      = trend_dir(tau_v, p_v),
      sen_per_yr     = sen_yr,
      sen_per_decade = sen_yr * 10,
      sen_pct_decade = dplyr::if_else(abs(mean_v) > 1e-9, (sen_yr * 10 / mean_v) * 100, NA_real_),
      sen_ci_low_dec = ss$conf.int[1] * 10,
      sen_ci_high_dec = ss$conf.int[2] * 10
    )
  }) |>
  dplyr::ungroup() |>
  dplyr::mutate(p_fdr = stats::p.adjust(p_mk, method = "BH"))

# --- 4. Seasonal Mann-Kendall (monthly ts, 1981-2025) -------------------------
smk_tbl <- df_s5 |>
  tidyr::pivot_longer(dplyr::all_of(vars_clim), names_to = "variable", values_to = "val") |>
  dplyr::group_by(province, variable) |>
  dplyr::group_modify(~ {
    ts_obj <- ts(.x$val, start = c(1981, 1), frequency = 12)
    smk    <- Kendall::SeasonalMannKendall(ts_obj)
    tibble::tibble(
      S_seasonal   = unname(smk$S),
      varS_seas    = unname(smk$varS),
      tau_seasonal = unname(smk$tau),
      p_seasonal   = unname(smk$sl),
      sig_seas     = sig_stars(unname(smk$sl)),
      dir_seas     = trend_dir(unname(smk$tau), unname(smk$sl))
    )
  }) |>
  dplyr::ungroup() |>
  dplyr::mutate(p_fdr_seas = stats::p.adjust(p_seasonal, method = "BH"))

# --- 5. Season-specific MK & Sen's Slope (DJF, MAM, JJA, SON) ----------------
seas_df <- df_s5 |>
  dplyr::group_by(province, season_year, season) |>
  dplyr::summarise(
    T2M         = mean(T2M, na.rm = TRUE),
    T2M_MAX     = mean(T2M_MAX, na.rm = TRUE),
    T2M_MIN     = mean(T2M_MIN, na.rm = TRUE),
    PRECTOTCORR = sum(PRECTOTCORR, na.rm = TRUE),
    .groups = "drop"
  ) |>
  dplyr::filter(season_year >= 1981L, season_year <= 2025L)

mk_seasonal <- seas_df |>
  tidyr::pivot_longer(dplyr::all_of(vars_clim), names_to = "variable", values_to = "val") |>
  dplyr::group_by(province, season, variable) |>
  dplyr::group_modify(~ {
    x  <- .x$val
    mk <- trend::mk.test(x)
    ss <- trend::sens.slope(x)
    tau_v <- unname(mk$estimates["tau"])
    p_v   <- mk$p.value
    tibble::tibble(
      tau            = tau_v,
      z_mk           = unname(mk$statistic),
      p_mk           = p_v,
      sig            = sig_stars(p_v),
      sen_per_decade = unname(ss$estimates) * 10
    )
  }) |>
  dplyr::ungroup()

# --- 6. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage5_dir, "tables", "Stage5_MK_Sens_Trends_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s5 <- list(
  Annual_MK_Sen   = mk_annual,
  Seasonal_MK_TS  = smk_tbl,
  Season_MK_Sen   = mk_seasonal,
  Annual_Series   = ann_df
)

for (nm in names(sheets_s5)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s5[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s5[[nm]])), widths = "auto")
  openxlsx::freezePane(wb, nm, firstRow = TRUE)
}
openxlsx::saveWorkbook(wb, xlsx_path, overwrite = TRUE)

# --- 7. Publication-grade English figures (PNG + TIFF) ------------------------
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

save_fig5 <- function(p, fname, w = 12.0, h = 6.5, dpi = 300) {
  ggplot2::ggsave(file.path(stage5_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage5_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

# Fig 5.1: Annual temperature Sen's slope with 95% CI & significance stars
temp_mk <- mk_annual |>
  dplyr::filter(variable %in% c("T2M", "T2M_MAX", "T2M_MIN")) |>
  dplyr::mutate(
    variable = factor(variable,
                      levels = c("T2M_MIN", "T2M", "T2M_MAX"),
                      labels = c("(a) Minimum Temp (T2M_MIN)", "(b) Mean Temp (T2M)", "(c) Maximum Temp (T2M_MAX)")
    )
  )

p_fig5_1 <- ggplot2::ggplot(temp_mk, ggplot2::aes(x = sen_per_decade, y = province)) +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed", color = "#374151") +
  ggplot2::geom_errorbarh(ggplot2::aes(xmin = sen_ci_low_dec, xmax = sen_ci_high_dec), height = 0.25, color = "#6B7280") +
  ggplot2::geom_point(ggplot2::aes(color = p_mk < 0.05), size = 2.8) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf(" %.2f %s", sen_per_decade, sig)),
                     hjust = -0.1, size = 3.0, color = "#111827") +
  ggplot2::scale_color_manual(values = c("TRUE" = "#B2182B", "FALSE" = "#6B7280"), labels = c("p >= 0.05", "p < 0.05")) +
  ggplot2::facet_wrap(~ variable, nrow = 1, scales = "free_x") +
  ggplot2::expand_limits(x = c(0, 1.35)) +
  ggplot2::labs(
    title = "Annual Temperature Trend Magnitudes (Sen's Slope, 1981???2025)",
    subtitle = "Horizontal bars show 95% confidence intervals; labels report ??C/decade and Mann-Kendall significance",
    x = "Sen's Slope (??C / decade)", y = NULL, color = "Significance",
    caption = "Significance codes: *** p<0.001, ** p<0.01, * p<0.05, . p<0.10, ns not significant."
  ) +
  theme_journal(10.5)

# Fig 5.2: Annual precipitation Sen's slope (mm/decade & %/decade)
pre_mk <- mk_annual |>
  dplyr::filter(variable == "PRECTOTCORR")

p_fig5_2 <- ggplot2::ggplot(pre_mk, ggplot2::aes(x = reorder(province, sen_per_decade), y = sen_per_decade, fill = sen_per_decade >= 0)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.5) +
  ggplot2::geom_col(width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.1f (%+.1f%%) %s", sen_per_decade, sen_pct_decade, sig)),
                     vjust = ifelse(pre_mk$sen_per_decade >= 0, -0.4, 1.3), size = 3.2) +
  ggplot2::coord_flip() +
  ggplot2::scale_fill_manual(values = c("TRUE" = "#01665E", "FALSE" = "#8C510A"), guide = "none") +
  ggplot2::labs(
    title = "Annual Precipitation Trend Magnitudes (Sen's Slope, 1981???2025)",
    subtitle = "Values show mm/decade, relative change (%/decade), and Mann-Kendall significance",
    x = NULL, y = "Sen's Slope (mm / decade)"
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid.major.y = ggplot2::element_blank())

# Fig 5.3: Seasonal Mann-Kendall tau heatmap (monthly 1981-2025)
p_fig5_3 <- ggplot2::ggplot(smk_tbl, ggplot2::aes(x = variable, y = province, fill = tau_seasonal)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.5) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.2f %s", tau_seasonal, sig_seas)), size = 3.3) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.45, 0.45), oob = scales::squish, name = "Seasonal ??") +
  ggplot2::labs(
    title = "Seasonal Mann-Kendall Trend Matrix (1981???2025)",
    subtitle = "Accounts for 12-month seasonality across all nine provinces",
    x = "Climate Variable", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())

# Fig 5.4: Season-specific Sen's slope heatmap (DJF, MAM, JJA, SON)
p_fig5_4 <- ggplot2::ggplot(mk_seasonal, ggplot2::aes(x = season, y = province, fill = sen_per_decade)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.4) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.1f%s", sen_per_decade, ifelse(p_mk < 0.05, "*", ""))), size = 3.0) +
  ggplot2::facet_wrap(~ variable, nrow = 2, scales = "free_x") +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B", name = "Sen / dec") +
  ggplot2::labs(
    title = "Seasonal Sen's Slope Magnitudes by Province (1981???2025)",
    subtitle = "Temperature in ??C/decade; precipitation in mm/decade (* p < 0.05)",
    x = NULL, y = NULL
  ) +
  theme_journal(10.0) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), axis.text.x = ggplot2::element_text(angle = 20, hjust = 1))

save_fig5(p_fig5_1, "Fig5_01_Annual_Temp_MK_Sen",      w = 13.5, h = 6.2)
save_fig5(p_fig5_2, "Fig5_02_Annual_Precip_MK_Sen",    w = 11.0, h = 5.8)
save_fig5(p_fig5_3, "Fig5_03_Seasonal_MK_Heatmap",     w = 9.5,  h = 5.5)
save_fig5(p_fig5_4, "Fig5_04_Season_Specific_Sen_Fac", w = 12.5, h = 7.8)

print(p_fig5_1)
print(p_fig5_2)
print(p_fig5_3)

# --- 8. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage5_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage5_dir))
} else {
  system2("xdg-open", shQuote(stage5_dir))
}

message("Stage 5 completed! Workbook: ", xlsx_path)