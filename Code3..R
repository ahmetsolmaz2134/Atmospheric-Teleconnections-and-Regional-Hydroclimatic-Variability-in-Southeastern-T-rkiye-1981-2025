# ==============================================================================
# Stage 3: Descriptive Statistics (Overall, Monthly, Seasonal) + XLSX + Plots
# Author: Ahmet Solmaz | 9 Provinces | 1981-2025 | NASA POWER
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(openxlsx)
  library(scales)
})

# --- 1. Yeni cikti klasoru ----------------------------------------------------
stage3_dir <- file.path(getwd(), "outputs_stage3_descriptive_1981_2025")
dir.create(file.path(stage3_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage3_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage3_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

# --- 2. Panel verisini yukle --------------------------------------------------
cache_rds <- file.path(getwd(), "outputs_teleconnections_1981_2025", "cache", "panel_df_1981_2025.rds")
if (!exists("panel_df")) {
  if (!file.exists(cache_rds)) stop("panel_df bulunamadi: ", cache_rds)
  panel_df <- readRDS(cache_rds)
}

prov_levels <- c(
  "Adiyaman", "Batman", "Diyarbakir", "Gaziantep", "Kilis",
  "Mardin", "Sanliurfa", "Siirt", "Sirnak"
)

vars_clim <- c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR")
var_labels <- c(
  T2M         = "Mean Temp (T2M, ??C)",
  T2M_MAX     = "Max Temp (T2M_MAX, ??C)",
  T2M_MIN     = "Min Temp (T2M_MIN, ??C)",
  PRECTOTCORR = "Precipitation (mm/month)"
)

df_s3 <- panel_df |>
  dplyr::mutate(
    province = factor(province, levels = prov_levels),
    year     = as.integer(year),
    month    = as.integer(month),
    season_year = dplyr::if_else(month == 12L, year + 1L, year),
    season = factor(
      dplyr::case_when(
        month %in% c(12L, 1L, 2L) ~ "Winter (DJF)",
        month %in% c(3L, 4L, 5L)    ~ "Spring (MAM)",
        month %in% c(6L, 7L, 8L)    ~ "Summer (JJA)",
        TRUE                        ~ "Autumn (SON)"
      ),
      levels = c("Winter (DJF)", "Spring (MAM)", "Summer (JJA)", "Autumn (SON)")
    ),
    month_lbl = factor(month.abb[month], levels = month.abb)
  )

# --- 3. Tanimlayici istatistik tablolari -------------------------------------
# 3a) Genel (il x degisken)
desc_overall <- df_s3 |>
  tidyr::pivot_longer(dplyr::all_of(vars_clim), names_to = "variable", values_to = "value") |>
  dplyr::group_by(province, variable) |>
  dplyr::summarise(
    n      = sum(!is.na(value)),
    mean   = mean(value, na.rm = TRUE),
    sd     = sd(value, na.rm = TRUE),
    min    = min(value, na.rm = TRUE),
    max    = max(value, na.rm = TRUE),
    cv_pct = dplyr::if_else(abs(mean) > 1e-9, 100 * sd / abs(mean), NA_real_),
    .groups = "drop"
  ) |>
  dplyr::arrange(variable, province)

# 3b) Aylik (il x ay x degisken)
desc_monthly <- df_s3 |>
  tidyr::pivot_longer(dplyr::all_of(vars_clim), names_to = "variable", values_to = "value") |>
  dplyr::group_by(province, month, month_lbl, variable) |>
  dplyr::summarise(
    n      = sum(!is.na(value)),
    mean   = mean(value, na.rm = TRUE),
    sd     = sd(value, na.rm = TRUE),
    min    = min(value, na.rm = TRUE),
    max    = max(value, na.rm = TRUE),
    cv_pct = dplyr::if_else(abs(mean) > 1e-9, 100 * sd / abs(mean), NA_real_),
    .groups = "drop"
  ) |>
  dplyr::arrange(variable, province, month)

# 3c) Mevsimlik (il x mevsim x degisken)
desc_seasonal <- df_s3 |>
  tidyr::pivot_longer(dplyr::all_of(vars_clim), names_to = "variable", values_to = "value") |>
  dplyr::group_by(province, season, variable) |>
  dplyr::summarise(
    n      = sum(!is.na(value)),
    mean   = mean(value, na.rm = TRUE),
    sd     = sd(value, na.rm = TRUE),
    min    = min(value, na.rm = TRUE),
    max    = max(value, na.rm = TRUE),
    cv_pct = dplyr::if_else(abs(mean) > 1e-9, 100 * sd / abs(mean), NA_real_),
    .groups = "drop"
  ) |>
  dplyr::arrange(variable, province, season)

# 3d) Genis (wide) karsilastirma matrisleri (il x ay ortalama)
wide_t2m_mean <- desc_monthly |>
  dplyr::filter(variable == "T2M") |>
  dplyr::select(province, month_lbl, mean) |>
  tidyr::pivot_wider(names_from = month_lbl, values_from = mean)

wide_pre_mean <- desc_monthly |>
  dplyr::filter(variable == "PRECTOTCORR") |>
  dplyr::select(province, month_lbl, mean) |>
  tidyr::pivot_wider(names_from = month_lbl, values_from = mean)

# --- 4. Excel calisma kitabi (.xlsx) ------------------------------------------
xlsx_out <- file.path(stage3_dir, "tables", "Stage3_Descriptive_Stats_1981_2025.xlsx")

wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1F4E78", fontColour = "#FFFFFF", halign = "center"
)

sheets_s3 <- list(
  Overall_Stats   = desc_overall,
  Monthly_Stats   = desc_monthly,
  Seasonal_Stats  = desc_seasonal,
  T2M_Monthly_Avg = wide_t2m_mean,
  PRE_Monthly_Avg = wide_pre_mean
)

for (nm in names(sheets_s3)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s3[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s3[[nm]])), widths = "auto")
  openxlsx::freezePane(wb, nm, firstRow = TRUE)
}
openxlsx::saveWorkbook(wb, xlsx_out, overwrite = TRUE)

# --- 5. Grafik yardimcisi (PNG + TIFF) ----------------------------------------
save_stage3_plot <- function(p, fname, w = 12, h = 6.5, dpi = 300) {
  ggplot2::ggsave(file.path(stage3_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage3_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

# Fig 3.1: Overall Mean & SD (T2M, T2M_MAX, T2M_MIN)
p_temp_ov <- desc_overall |>
  dplyr::filter(variable %in% c("T2M", "T2M_MAX", "T2M_MIN")) |>
  dplyr::mutate(variable = factor(variable, levels = c("T2M_MIN", "T2M", "T2M_MAX"))) |>
  ggplot2::ggplot(ggplot2::aes(x = province, y = mean, color = variable)) +
  ggplot2::geom_pointrange(ggplot2::aes(ymin = mean - sd, ymax = mean + sd),
                           position = ggplot2::position_dodge(width = 0.5), size = 0.55) +
  ggplot2::labs(
    title = "Overall Temperature Summary (Mean ?? 1 SD, 1981???2025)",
    subtitle = "Southeastern Turkiye (9 provinces, NASA POWER monthly)",
    x = NULL, y = "Temperature (??C)", color = "Variable"
  ) +
  ggplot2::theme_bw(base_size = 11) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 25, hjust = 1))

# Fig 3.2: Overall Precipitation Mean & CV (%)
p_pre_ov <- desc_overall |>
  dplyr::filter(variable == "PRECTOTCORR") |>
  ggplot2::ggplot(ggplot2::aes(x = reorder(province, mean), y = mean, fill = cv_pct)) +
  ggplot2::geom_col(width = 0.7) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("CV: %.0f%%", cv_pct)),
                     hjust = -0.1, size = 3.2) +
  ggplot2::coord_flip() +
  ggplot2::scale_fill_viridis_c(option = "C", end = 0.9) +
  ggplot2::expand_limits(y = max(desc_overall$mean[desc_overall$variable == "PRECTOTCORR"], na.rm = TRUE) * 1.22) +
  ggplot2::labs(
    title = "Mean Monthly Precipitation & Coefficient of Variation (1981???2025)",
    x = NULL, y = "Mean Precipitation (mm/month)", fill = "CV (%)"
  ) +
  ggplot2::theme_minimal(base_size = 11)

# Fig 3.3: Monthly Climatology Heatmap (T2M)
p_t2m_hm <- desc_monthly |>
  dplyr::filter(variable == "T2M") |>
  ggplot2::ggplot(ggplot2::aes(x = month_lbl, y = province, fill = mean)) +
  ggplot2::geom_tile(color = "white") +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.1f", mean)), size = 3) +
  ggplot2::scale_fill_gradient2(low = "#313695", mid = "#FFFFBF", high = "#A50026", midpoint = 16) +
  ggplot2::labs(title = "Monthly Mean Temperature Climatology (??C, 1981???2025)", x = NULL, y = NULL, fill = "??C") +
  ggplot2::theme_minimal(base_size = 11) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())

# Fig 3.4: Monthly Climatology Heatmap (Precipitation)
p_pre_hm <- desc_monthly |>
  dplyr::filter(variable == "PRECTOTCORR") |>
  ggplot2::ggplot(ggplot2::aes(x = month_lbl, y = province, fill = mean)) +
  ggplot2::geom_tile(color = "white") +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%.0f", mean)), size = 3) +
  ggplot2::scale_fill_gradient(low = "#F7FBFF", high = "#084594") +
  ggplot2::labs(title = "Monthly Mean Precipitation Climatology (mm/month, 1981???2025)", x = NULL, y = NULL, fill = "mm") +
  ggplot2::theme_minimal(base_size = 11) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())

# Fig 3.5: Seasonal Mean Temperature (Faceted by Province)
p_t2m_seas <- desc_seasonal |>
  dplyr::filter(variable == "T2M") |>
  ggplot2::ggplot(ggplot2::aes(x = season, y = mean, fill = season)) +
  ggplot2::geom_col(width = 0.65) +
  ggplot2::geom_errorbar(ggplot2::aes(ymin = mean - sd, ymax = mean + sd), width = 0.2) +
  ggplot2::facet_wrap(~ province, nrow = 3) +
  ggplot2::labs(title = "Seasonal Mean Temperature ?? 1 SD (1981???2025)", x = NULL, y = "T2M (??C)") +
  ggplot2::theme_bw(base_size = 10) +
  ggplot2::theme(legend.position = "none", axis.text.x = ggplot2::element_text(angle = 25, hjust = 1))

# Fig 3.6: Seasonal Precipitation (Faceted by Province)
p_pre_seas <- desc_seasonal |>
  dplyr::filter(variable == "PRECTOTCORR") |>
  ggplot2::ggplot(ggplot2::aes(x = season, y = mean, fill = season)) +
  ggplot2::geom_col(width = 0.65) +
  ggplot2::geom_errorbar(ggplot2::aes(ymin = pmax(0, mean - sd), ymax = mean + sd), width = 0.2) +
  ggplot2::facet_wrap(~ province, nrow = 3) +
  ggplot2::labs(title = "Seasonal Mean Precipitation ?? 1 SD (1981???2025)", x = NULL, y = "Precipitation (mm/month)") +
  ggplot2::theme_bw(base_size = 10) +
  ggplot2::theme(legend.position = "none", axis.text.x = ggplot2::element_text(angle = 25, hjust = 1))

# Fig 3.7: Min-Max Range (T2M_MIN to T2M_MAX)
p_range <- desc_overall |>
  dplyr::filter(variable %in% c("T2M_MIN", "T2M_MAX")) |>
  dplyr::select(province, variable, min, max) |>
  tidyr::pivot_wider(names_from = variable, values_from = c(min, max)) |>
  ggplot2::ggplot(ggplot2::aes(y = province)) +
  ggplot2::geom_segment(ggplot2::aes(x = min_T2M_MIN, xend = max_T2M_MAX, yend = province), linewidth = 3, color = "#D95F02", alpha = 0.7) +
  ggplot2::labs(title = "Monthly Extreme Envelope (Min of T2M_MIN to Max of T2M_MAX)", x = "Temperature (??C)", y = NULL) +
  ggplot2::theme_minimal(base_size = 11)

save_stage3_plot(p_temp_ov,  "Fig3_01_Temp_Overall_Mean_SD",   w = 11.5, h = 6.0)
save_stage3_plot(p_pre_ov,   "Fig3_02_Precip_Overall_Mean_CV", w = 10.5, h = 5.5)
save_stage3_plot(p_t2m_hm,   "Fig3_03_T2M_Monthly_Heatmap",      w = 12.0, h = 5.8)
save_stage3_plot(p_pre_hm,   "Fig3_04_Precip_Monthly_Heatmap",   w = 12.0, h = 5.8)
save_stage3_plot(p_t2m_seas, "Fig3_05_T2M_Seasonal_Bars",        w = 12.0, h = 7.5)
save_stage3_plot(p_pre_seas, "Fig3_06_Precip_Seasonal_Bars",     w = 12.0, h = 7.5)
save_stage3_plot(p_range,    "Fig3_07_Temp_MinMax_Envelope",     w = 10.5, h = 5.2)

# RStudio Plots penceresinde goster
print(p_temp_ov)
print(p_pre_ov)
print(p_t2m_hm)
print(p_pre_hm)

# --- 6. Yeni klasoru pencere olarak ac (Windows / macOS / Linux) -------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage3_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage3_dir))
} else {
  system2("xdg-open", shQuote(stage3_dir))
}

message("Stage 3 tamamlandi. Excel: ", xlsx_out)