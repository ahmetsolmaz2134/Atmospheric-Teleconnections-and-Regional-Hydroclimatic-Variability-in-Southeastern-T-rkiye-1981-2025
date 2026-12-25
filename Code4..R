# ==============================================================================
# Stage 4: Climate Anomalies (1981-2025) - Publication Figures + XLSX
# Author: Ahmet Solmaz | 9 Provinces | Monthly | NASA POWER Reference
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(trend)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage4_dir <- file.path(getwd(), "outputs_stage4_anomalies_1981_2025")
dir.create(file.path(stage4_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage4_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage4_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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

df_s4 <- panel_df |>
  dplyr::mutate(
    province = factor(province, levels = prov_levels),
    year     = as.integer(year),
    month    = as.integer(month),
    date     = lubridate::make_date(year, month, 1L)
  ) |>
  dplyr::arrange(province, date)

# --- 3. Monthly climatological reference (1981-2025) & anomalies --------------
clim_ref <- df_s4 |>
  dplyr::group_by(province, month) |>
  dplyr::summarise(
    T2M_ref         = mean(T2M, na.rm = TRUE),
    T2M_MAX_ref     = mean(T2M_MAX, na.rm = TRUE),
    T2M_MIN_ref     = mean(T2M_MIN, na.rm = TRUE),
    PRECTOTCORR_ref = mean(PRECTOTCORR, na.rm = TRUE),
    PRE_sd_ref      = sd(PRECTOTCORR, na.rm = TRUE),
    .groups = "drop"
  )

anom_monthly <- df_s4 |>
  dplyr::left_join(clim_ref, by = c("province", "month")) |>
  dplyr::mutate(
    T2M_anom      = T2M - T2M_ref,
    T2M_MAX_anom  = T2M_MAX - T2M_MAX_ref,
    T2M_MIN_anom  = T2M_MIN - T2M_MIN_ref,
    PRE_anom      = PRECTOTCORR - PRECTOTCORR_ref,
    PRE_pct_anom  = dplyr::if_else(PRECTOTCORR_ref > 0, 100 * PRE_anom / PRECTOTCORR_ref, NA_real_),
    PRE_std_anom  = dplyr::if_else(PRE_sd_ref > 0, PRE_anom / PRE_sd_ref, NA_real_),
    DTR_anom      = (T2M_MAX - T2M_MIN) - (T2M_MAX_ref - T2M_MIN_ref)
  )

# Annual mean anomalies (for compact tables & trend checks)
anom_annual <- anom_monthly |>
  dplyr::group_by(province, year) |>
  dplyr::summarise(
    T2M_anom_ann     = mean(T2M_anom, na.rm = TRUE),
    T2M_MAX_anom_ann = mean(T2M_MAX_anom, na.rm = TRUE),
    T2M_MIN_anom_ann = mean(T2M_MIN_anom, na.rm = TRUE),
    PRE_anom_ann     = sum(PRE_anom, na.rm = TRUE),
    PRE_std_ann      = mean(PRE_std_anom, na.rm = TRUE),
    .groups = "drop"
  )

# Anomaly summary + Mann-Kendall / Sen's slope on annual anomalies
anom_summary <- anom_annual |>
  tidyr::pivot_longer(
    c(T2M_anom_ann, T2M_MAX_anom_ann, T2M_MIN_anom_ann, PRE_anom_ann),
    names_to = "metric", values_to = "val"
  ) |>
  dplyr::group_by(province, metric) |>
  dplyr::group_modify(~ {
    mk <- trend::mk.test(.x$val)
    ss <- trend::sens.slope(.x$val)
    tibble::tibble(
      mean_val       = mean(.x$val, na.rm = TRUE),
      sd_val         = sd(.x$val, na.rm = TRUE),
      min_val        = min(.x$val, na.rm = TRUE),
      max_val        = max(.x$val, na.rm = TRUE),
      mk_z           = unname(mk$statistic),
      mk_p           = mk$p.value,
      sen_per_decade = unname(ss$estimates) * 10
    )
  }) |>
  dplyr::ungroup()

# Regional (9-province mean) monthly anomaly series
reg_anom <- anom_monthly |>
  dplyr::group_by(date, year, month) |>
  dplyr::summarise(
    T2M_anom     = mean(T2M_anom, na.rm = TRUE),
    T2M_MAX_anom = mean(T2M_MAX_anom, na.rm = TRUE),
    T2M_MIN_anom = mean(T2M_MIN_anom, na.rm = TRUE),
    PRE_anom     = mean(PRE_anom, na.rm = TRUE),
    PRE_std_anom = mean(PRE_std_anom, na.rm = TRUE),
    .groups = "drop"
  )

# --- 4. Export formatted Excel workbook ---------------------------------------
xlsx_path <- file.path(stage4_dir, "tables", "Stage4_Climate_Anomalies_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()

hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s4 <- list(
  Anomaly_Summary = anom_summary,
  Climatology_Ref = clim_ref,
  Annual_Anomalies = anom_annual,
  Regional_Monthly = reg_anom,
  Monthly_Anomalies = anom_monthly |>
    dplyr::select(province, year, month, date, T2M_anom, T2M_MAX_anom, T2M_MIN_anom, PRE_anom, PRE_pct_anom, PRE_std_anom, DTR_anom)
)

for (nm in names(sheets_s4)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s4[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(min(ncol(sheets_s4[[nm]]), 15)), widths = "auto")
  openxlsx::freezePane(wb, nm, firstRow = TRUE)
}
openxlsx::saveWorkbook(wb, xlsx_path, overwrite = TRUE)

# --- 5. Journal-style ggplot2 theme & export helper ---------------------------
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
      legend.box.margin  = ggplot2::margin(0, 0, -4, 0),
      panel.grid.major.y = ggplot2::element_line(color = "#E5E7EB", linewidth = 0.35)
    )
}

save_pub_fig <- function(p, fname, w = 12.5, h = 7.2, dpi = 300) {
  ggplot2::ggsave(file.path(stage4_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage4_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

# Fig 4.1: Regional multi-variable anomaly time series (12-month rolling + bars)
reg_long <- reg_anom |>
  tidyr::pivot_longer(
    c(T2M_anom, T2M_MAX_anom, T2M_MIN_anom, PRE_std_anom),
    names_to = "var", values_to = "val"
  ) |>
  dplyr::mutate(
    var = factor(var,
                 levels = c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRE_std_anom"),
                 labels = c(
                   "(a) Mean Temperature Anomaly (??T2M, ??C)",
                   "(b) Max Temperature Anomaly (??T2M_MAX, ??C)",
                   "(c) Min Temperature Anomaly (??T2M_MIN, ??C)",
                   "(d) Standardized Precipitation Anomaly (SPI-like z)"
                 )
    )
  ) |>
  dplyr::group_by(var) |>
  dplyr::mutate(roll_12m = zoo::rollmean(val, k = 12, fill = NA, align = "right")) |>
  dplyr::ungroup()

p_fig4_1 <- ggplot2::ggplot(reg_long, ggplot2::aes(x = date)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.45, color = "#374151") +
  ggplot2::geom_col(ggplot2::aes(y = val, fill = val >= 0), width = 26, alpha = 0.45, show.legend = FALSE) +
  ggplot2::scale_fill_manual(values = c("TRUE" = "#B2182B", "FALSE" = "#2166AC")) +
  ggplot2::geom_line(ggplot2::aes(y = roll_12m), color = "#111827", linewidth = 0.95, na.rm = TRUE) +
  ggplot2::facet_wrap(~ var, ncol = 1, scales = "free_y") +
  ggplot2::scale_x_date(date_breaks = "5 years", date_labels = "%Y", expand = c(0.01, 0.01)) +
  ggplot2::labs(
    title = "Regional Climate Anomalies Across Southeastern Turkiye (1981???2025)",
    subtitle = "Monthly anomalies relative to 1981???2025 monthly climatology; solid line shows 12-month trailing mean",
    x = "Year", y = "Anomaly",
    caption = "Source: NASA POWER (9-province mean). Negative/positive bars indicate below/above climatological reference."
  ) +
  theme_journal(10.5)

# Fig 4.2: Province x Year heatmap of T2M_anom_ann
p_fig4_2 <- ggplot2::ggplot(anom_annual, ggplot2::aes(x = year, y = province, fill = T2M_anom_ann)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.25) +
  ggplot2::scale_fill_gradient2(
    low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
    midpoint = 0, limits = c(-2.2, 2.2), oob = scales::squish,
    name = "??T2M (??C)"
  ) +
  ggplot2::scale_x_continuous(breaks = seq(1985, 2025, by = 5), expand = c(0, 0)) +
  ggplot2::labs(
    title = "Annual Mean Temperature Anomaly Matrix (1981???2025)",
    subtitle = "Departure from 1981???2025 monthly climatological reference across nine provinces",
    x = "Year", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid.major.y = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.6, "cm"))

# Fig 4.3: Province x Year heatmap of standardized precipitation anomaly
p_fig4_3 <- ggplot2::ggplot(anom_annual, ggplot2::aes(x = year, y = province, fill = PRE_std_ann)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.25) +
  ggplot2::scale_fill_gradient2(
    low = "#8C510A", mid = "#F7F7F7", high = "#01665E",
    midpoint = 0, limits = c(-1.2, 1.2), oob = scales::squish,
    name = "Std. ??P"
  ) +
  ggplot2::scale_x_continuous(breaks = seq(1985, 2025, by = 5), expand = c(0, 0)) +
  ggplot2::labs(
    title = "Annual Standardized Precipitation Anomaly Matrix (1981???2025)",
    subtitle = "Brown indicates drier-than-normal regimes; teal indicates wetter-than-normal regimes",
    x = "Year", y = NULL
  ) +
  theme_journal(10.5) +
  ggplot2::theme(panel.grid.major.y = ggplot2::element_blank(), legend.key.width = ggplot2::unit(1.6, "cm"))

# Fig 4.4: Daytime vs Nighttime warming asymmetry (Sen's slope per decade)
sen_df <- anom_summary |>
  dplyr::filter(metric %in% c("T2M_MAX_anom_ann", "T2M_MIN_anom_ann")) |>
  dplyr::mutate(
    metric = factor(metric,
                    levels = c("T2M_MAX_anom_ann", "T2M_MIN_anom_ann"),
                    labels = c("Daytime (T2M_MAX)", "Nighttime (T2M_MIN)")
    ),
    sig = dplyr::if_else(mk_p < 0.05, "p < 0.05", "ns")
  )

p_fig4_4 <- ggplot2::ggplot(sen_df, ggplot2::aes(x = province, y = sen_per_decade, fill = metric)) +
  ggplot2::geom_hline(yintercept = 0, linetype = "dashed", color = "#4B5563") +
  ggplot2::geom_col(position = ggplot2::position_dodge(width = 0.72), width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::scale_fill_manual(values = c("Daytime (T2M_MAX)" = "#E69F00", "Nighttime (T2M_MIN)" = "#0072B2")) +
  ggplot2::labs(
    title = "Decadal Trends in Temperature Anomalies (Sen's Slope, 1981???2025)",
    subtitle = "Comparison of maximum (daytime) and minimum (nighttime) anomaly trends across provinces",
    x = NULL, y = "Sen's Slope (??C / decade)", fill = "Component"
  ) +
  theme_journal(10.5) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 25, hjust = 1))

# Fig 4.5: Distribution of monthly temperature anomalies (violin + boxplot)
temp_dist <- anom_monthly |>
  tidyr::pivot_longer(c(T2M_anom, T2M_MAX_anom, T2M_MIN_anom), names_to = "var", values_to = "anom") |>
  dplyr::mutate(var = factor(var, levels = c("T2M_MIN_anom", "T2M_anom", "T2M_MAX_anom"),
                             labels = c("T2M_MIN", "T2M", "T2M_MAX")))

p_fig4_5 <- ggplot2::ggplot(temp_dist, ggplot2::aes(x = province, y = anom, fill = var)) +
  ggplot2::geom_hline(yintercept = 0, linetype = "dotted", color = "#374151") +
  ggplot2::geom_boxplot(outlier.size = 0.5, outlier.alpha = 0.35, width = 0.72, linewidth = 0.35) +
  ggplot2::facet_wrap(~ var, ncol = 1) +
  ggplot2::scale_fill_brewer(palette = "Set2") +
  ggplot2::labs(
    title = "Monthly Temperature Anomaly Distributions by Province (1981???2025)",
    subtitle = "Boxes show IQR and median; whiskers show 1.5??IQR",
    x = NULL, y = "Anomaly (??C)"
  ) +
  theme_journal(10) +
  ggplot2::theme(legend.position = "none", axis.text.x = ggplot2::element_text(angle = 25, hjust = 1))

save_pub_fig(p_fig4_1, "Fig4_01_Regional_Anomalies_Timeseries", w = 13.0, h = 9.2)
save_pub_fig(p_fig4_2, "Fig4_02_T2M_Anomaly_Heatmap",         w = 12.5, h = 5.6)
save_pub_fig(p_fig4_3, "Fig4_03_PRE_StdAnomaly_Heatmap",      w = 12.5, h = 5.6)
save_pub_fig(p_fig4_4, "Fig4_04_Sen_Slope_Asymmetry",         w = 11.5, h = 5.8)
save_pub_fig(p_fig4_5, "Fig4_05_Temp_Anomaly_Boxplots",       w = 12.0, h = 8.2)

# Show main figures in RStudio Plots pane
print(p_fig4_1)
print(p_fig4_2)
print(p_fig4_4)

# --- 6. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage4_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage4_dir))
} else {
  system2("xdg-open", shQuote(stage4_dir))
}

message("Stage 4 completed. Workbook: ", xlsx_path)