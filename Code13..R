# ==============================================================================
# Stage 12: Phase-Based Composite Analysis (1981-2025) - XLSX + PNG/TIFF
# Author: Ahmet Solmaz | 9 Provinces | ENSO (ONI), NAO, AO | NASA POWER + NOAA
# ==============================================================================

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(openxlsx)
  library(scales)
})

# --- 1. New output directory --------------------------------------------------
stage12_dir <- file.path(getwd(), "outputs_stage12_phase_composites_1981_2025")
dir.create(file.path(stage12_dir, "tables"),       recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage12_dir, "figures_png"),  recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(stage12_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)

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
anom_vars <- c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom", "PRE_pct_anom", "PRE_std_anom")

sig_stars <- function(p) {
  dplyr::case_when(
    is.na(p)  ~ "",
    p < 0.001 ~ "***",
    p < 0.01  ~ "**",
    p < 0.05  ~ "*",
    TRUE      ~ ""
  )
}

cohens_d <- function(x, y) {
  x <- x[is.finite(x)]; y <- y[is.finite(y)]
  nx <- length(x); ny <- length(y)
  if (nx < 2 || ny < 2) return(NA_real_)
  sp <- sqrt(((nx - 1) * stats::var(x) + (ny - 1) * stats::var(y)) / (nx + ny - 2))
  if (sp <= 1e-12) return(0)
  (mean(x) - mean(y)) / sp
}

# --- 3. Monthly anomalies & NOAA phase classification -------------------------
df_base <- panel_df |>
  dplyr::mutate(
    province = factor(province, levels = prov_levels),
    year     = as.integer(year),
    month    = as.integer(month),
    date     = lubridate::make_date(year, month, 1L),
    season   = factor(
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

clim_ref <- df_base |>
  dplyr::group_by(province, month) |>
  dplyr::summarise(
    dplyr::across(c(T2M, T2M_MAX, T2M_MIN, PRECTOTCORR), ~ mean(.x, na.rm = TRUE), .names = "{.col}_ref"),
    PRE_sd_ref = stats::sd(PRECTOTCORR, na.rm = TRUE),
    .groups = "drop"
  )

df_phases <- df_base |>
  dplyr::left_join(clim_ref, by = c("province", "month")) |>
  dplyr::mutate(
    T2M_anom         = T2M - T2M_ref,
    T2M_MAX_anom     = T2M_MAX - T2M_MAX_ref,
    T2M_MIN_anom     = T2M_MIN - T2M_MIN_ref,
    PRECTOTCORR_anom = PRECTOTCORR - PRECTOTCORR_ref,
    PRE_pct_anom     = dplyr::if_else(PRECTOTCORR_ref > 0, 100 * PRECTOTCORR_anom / PRECTOTCORR_ref, NA_real_),
    PRE_std_anom     = dplyr::if_else(PRE_sd_ref > 0, PRECTOTCORR_anom / PRE_sd_ref, NA_real_),
    enso_phase = dplyr::case_when(
      is.na(ONI)  ~ NA_character_,
      ONI >=  0.5 ~ "El Nino",
      ONI <= -0.5 ~ "La Nina",
      TRUE        ~ "ENSO Neutral"
    ),
    nao_phase = dplyr::case_when(
      is.na(NAO)  ~ NA_character_,
      NAO >=  0.5 ~ "NAO Positive",
      NAO <= -0.5 ~ "NAO Negative",
      TRUE        ~ "NAO Neutral"
    ),
    ao_phase = dplyr::case_when(
      is.na(AO)   ~ NA_character_,
      AO  >=  0.5 ~ "AO Positive",
      AO  <= -0.5 ~ "AO Negative",
      TRUE        ~ "AO Neutral"
    )
  )

phase_levels <- c(
  "El Nino", "ENSO Neutral", "La Nina",
  "NAO Positive", "NAO Neutral", "NAO Negative",
  "AO Positive", "AO Neutral", "AO Negative"
)

df_long_phase <- dplyr::bind_rows(
  df_phases |> dplyr::filter(!is.na(enso_phase)) |> dplyr::mutate(regime = "ENSO", phase = enso_phase),
  df_phases |> dplyr::filter(!is.na(nao_phase))  |> dplyr::mutate(regime = "NAO",  phase = nao_phase),
  df_phases |> dplyr::filter(!is.na(ao_phase))   |> dplyr::mutate(regime = "AO",   phase = ao_phase)
) |>
  dplyr::mutate(
    regime = factor(regime, levels = c("ENSO", "NAO", "AO")),
    phase  = factor(phase, levels = phase_levels)
  )

# --- 4. Province & Regional composites ----------------------------------------
comp_prov <- df_long_phase |>
  tidyr::pivot_longer(dplyr::all_of(anom_vars), names_to = "variable", values_to = "val") |>
  dplyr::group_by(province, regime, phase, variable) |>
  dplyr::summarise(
    n      = sum(is.finite(val)),
    mean   = mean(val, na.rm = TRUE),
    sd     = stats::sd(val, na.rm = TRUE),
    se     = sd / sqrt(pmax(1L, n)),
    median = stats::median(val, na.rm = TRUE),
    iqr    = stats::IQR(val, na.rm = TRUE),
    .groups = "drop"
  )

comp_reg <- df_long_phase |>
  tidyr::pivot_longer(dplyr::all_of(anom_vars), names_to = "variable", values_to = "val") |>
  dplyr::group_by(regime, phase, variable) |>
  dplyr::summarise(
    n      = sum(is.finite(val)),
    mean   = mean(val, na.rm = TRUE),
    sd     = stats::sd(val, na.rm = TRUE),
    se     = sd / sqrt(pmax(1L, n)),
    median = stats::median(val, na.rm = TRUE),
    .groups = "drop"
  )

# Winter (DJF) regional composites
comp_reg_djf <- df_long_phase |>
  dplyr::filter(season == "Winter (DJF)") |>
  tidyr::pivot_longer(c(T2M_anom, PRECTOTCORR_anom, PRE_pct_anom), names_to = "variable", values_to = "val") |>
  dplyr::group_by(regime, phase, variable) |>
  dplyr::summarise(
    n    = sum(is.finite(val)),
    mean = mean(val, na.rm = TRUE),
    sd   = stats::sd(val, na.rm = TRUE),
    .groups = "drop"
  )

# --- 5. Phase contrast tests (Welch t, Wilcoxon, Cohen's d) -------------------
contrasts_spec <- tibble::tribble(
  ~regime, ~contrast_label,        ~p_pos,         ~p_neg,
  "ENSO",  "El Nino - La Nina",      "El Nino",      "La Nina",
  "NAO",   "NAO Positive - Negative","NAO Positive", "NAO Negative",
  "AO",    "AO Positive - Negative", "AO Positive",  "AO Negative"
)

contrast_tbl <- purrr::pmap_dfr(contrasts_spec, function(regime, contrast_label, p_pos, p_neg) {
  d_reg <- dplyr::filter(df_long_phase, regime == !!regime)
  purrr::map_dfr(prov_levels, function(prov) {
    d_p <- dplyr::filter(d_reg, province == prov)
    purrr::map_dfr(c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom", "PRE_pct_anom"), function(v) {
      x <- d_p[[v]][d_p$phase == p_pos]
      y <- d_p[[v]][d_p$phase == p_neg]
      x <- x[is.finite(x)]; y <- y[is.finite(y)]
      wt <- stats::t.test(x, y, var.equal = FALSE)
      wx <- stats::wilcox.test(x, y, exact = FALSE)
      d_val <- cohens_d(x, y)
      tibble::tibble(
        province      = factor(prov, levels = prov_levels),
        regime        = regime,
        contrast      = contrast_label,
        variable      = v,
        n_pos         = length(x),
        n_neg         = length(y),
        mean_pos      = mean(x),
        mean_neg      = mean(y),
        diff_mean     = mean(x) - mean(y),
        welch_t       = unname(wt$statistic),
        welch_p       = wt$p.value,
        sig_welch     = sig_stars(wt$p.value),
        wilcox_p      = wx$p.value,
        cohens_d      = d_val
      )
    })
  })
}) |>
  dplyr::group_by(regime, variable) |>
  dplyr::mutate(p_fdr_welch = stats::p.adjust(welch_p, method = "BH"), sig_fdr = sig_stars(p_fdr_welch)) |>
  dplyr::ungroup()

# --- 6. Export Excel workbook -------------------------------------------------
xlsx_path <- file.path(stage12_dir, "tables", "Stage12_Phase_Composites_1981_2025.xlsx")
wb <- openxlsx::createWorkbook()
hdr_style <- openxlsx::createStyle(
  textDecoration = "bold", fgFill = "#1B365D", fontColour = "#FFFFFF",
  halign = "center", border = "TopBottomLeftRight"
)

sheets_s12 <- list(
  Province_Composites = comp_prov,
  Regional_Composites = comp_reg,
  Contrast_Tests      = contrast_tbl,
  Winter_DJF_Regional = comp_reg_djf
)

for (nm in names(sheets_s12)) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, sheets_s12[[nm]], headerStyle = hdr_style)
  openxlsx::setColWidths(wb, nm, cols = seq_len(ncol(sheets_s12[[nm]])), widths = "auto")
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

save_fig12 <- function(p, fname, w = 13.5, h = 6.8, dpi = 300) {
  ggplot2::ggsave(file.path(stage12_dir, "figures_png",  paste0(fname, ".png")),
                  p, width = w, height = h, dpi = dpi, bg = "white")
  ggplot2::ggsave(file.path(stage12_dir, "figures_tiff", paste0(fname, ".tiff")),
                  p, width = w, height = h, dpi = dpi, compression = "lzw", bg = "white")
  p
}

phase_colors <- c(
  "El Nino"      = "#D95F02", "ENSO Neutral" = "#94A3B8", "La Nina"      = "#1B9E77",
  "NAO Positive" = "#B2182B", "NAO Neutral"  = "#94A3B8", "NAO Negative" = "#2166AC",
  "AO Positive"  = "#7570B3", "AO Neutral"   = "#94A3B8", "AO Negative"  = "#01665E"
)

# Fig 12.1: Regional composite anomalies (T2M_anom & PRECTOTCORR_anom) across all 9 phases
reg_p12 <- comp_reg |>
  dplyr::filter(variable %in% c("T2M_anom", "PRECTOTCORR_anom")) |>
  dplyr::mutate(
    var_lbl = dplyr::recode(variable,
                            T2M_anom         = "(a) Mean Temperature Anomaly (??T2M, ??C)",
                            PRECTOTCORR_anom = "(b) Precipitation Anomaly (??P, mm/month)"
    )
  )

p_fig12_1 <- ggplot2::ggplot(reg_p12, ggplot2::aes(x = phase, y = mean, fill = phase)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.45) +
  ggplot2::geom_col(width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::geom_errorbar(ggplot2::aes(ymin = mean - 1.96 * se, ymax = mean + 1.96 * se), width = 0.2) +
  ggplot2::facet_grid(var_lbl ~ regime, scales = "free", space = "free_x") +
  ggplot2::scale_fill_manual(values = phase_colors, guide = "none") +
  ggplot2::labs(
    title = "Regional Phase Composites Across ENSO, NAO, and AO Regimes (1981???2025)",
    subtitle = "Bars show 9-province mean anomaly ??95% CI using NOAA phase thresholds (??0.5)",
    x = NULL, y = "Composite Anomaly"
  ) +
  theme_journal(10.2) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 22, hjust = 1))

# Fig 12.2: Province x Phase heatmap of T2M_anom
hm_t2m_p <- comp_prov |>
  dplyr::filter(variable == "T2M_anom") |>
  dplyr::mutate(province = factor(province, levels = rev(prov_levels)))

p_fig12_2 <- ggplot2::ggplot(hm_t2m_p, ggplot2::aes(x = phase, y = province, fill = mean)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%+.2f", mean)), size = 2.9) +
  ggplot2::facet_grid(~ regime, scales = "free_x", space = "free_x") +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.8, 0.8), oob = scales::squish, name = "??T2M (??C)") +
  ggplot2::labs(
    title = "Temperature Anomaly Composites by Province and Circulation Phase",
    subtitle = "Monthly mean departure (??C) relative to 1981???2025 climatology",
    x = NULL, y = NULL
  ) +
  theme_journal(10.2) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), axis.text.x = ggplot2::element_text(angle = 22, hjust = 1),
                 legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 12.3: Province x Phase heatmap of PRE_pct_anom (%)
hm_pre_p <- comp_prov |>
  dplyr::filter(variable == "PRE_pct_anom") |>
  dplyr::mutate(province = factor(province, levels = rev(prov_levels)))

p_fig12_3 <- ggplot2::ggplot(hm_pre_p, ggplot2::aes(x = phase, y = province, fill = mean)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%+.0f%%", mean)), size = 2.9) +
  ggplot2::facet_grid(~ regime, scales = "free_x", space = "free_x") +
  ggplot2::scale_fill_gradient2(low = "#8C510A", mid = "#F7F7F7", high = "#01665E",
                                limits = c(-35, 35), oob = scales::squish, name = "??P (%)") +
  ggplot2::labs(
    title = "Relative Precipitation Anomaly Composites by Province and Phase",
    subtitle = "Percentage departure from 1981???2025 monthly climatological reference",
    x = NULL, y = NULL
  ) +
  theme_journal(10.2) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), axis.text.x = ggplot2::element_text(angle = 22, hjust = 1),
                 legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 12.4: Phase contrast effect sizes (Cohen's d) heatmap
cd_plot <- contrast_tbl |>
  dplyr::filter(variable %in% c("T2M_anom", "T2M_MAX_anom", "T2M_MIN_anom", "PRECTOTCORR_anom")) |>
  dplyr::mutate(
    var_lbl  = dplyr::recode(variable,
                             T2M_anom         = "(a) ??T2M",
                             T2M_MAX_anom     = "(b) ??T2M_MAX",
                             T2M_MIN_anom     = "(c) ??T2M_MIN",
                             PRECTOTCORR_anom = "(d) ??P"
    ),
    province = factor(province, levels = rev(prov_levels))
  )

p_fig12_4 <- ggplot2::ggplot(cd_plot, ggplot2::aes(x = contrast, y = province, fill = cohens_d)) +
  ggplot2::geom_tile(color = "white", linewidth = 0.45) +
  ggplot2::geom_text(ggplot2::aes(label = sprintf("%+.2f%s", cohens_d, sig_fdr)), size = 2.8) +
  ggplot2::facet_wrap(~ var_lbl, nrow = 1) +
  ggplot2::scale_fill_gradient2(low = "#2166AC", mid = "#F7F7F7", high = "#B2182B",
                                limits = c(-0.75, 0.75), oob = scales::squish, name = "Cohen's d") +
  ggplot2::labs(
    title = "Opposite-Phase Contrast Effect Sizes (Cohen's d, 1981???2025)",
    subtitle = "Stars denote BH-FDR adjusted Welch t-test significance (* p<0.05, ** p<0.01, *** p<0.001)",
    x = NULL, y = NULL
  ) +
  theme_journal(10.0) +
  ggplot2::theme(panel.grid = ggplot2::element_blank(), axis.text.x = ggplot2::element_text(angle = 20, hjust = 1),
                 legend.key.width = ggplot2::unit(1.4, "cm"))

# Fig 12.5: Winter (DJF) regional phase composites
djf_plot <- comp_reg_djf |>
  dplyr::filter(variable %in% c("T2M_anom", "PRE_pct_anom")) |>
  dplyr::mutate(var_lbl = dplyr::recode(variable, T2M_anom = "(a) Winter ??T2M (??C)", PRE_pct_anom = "(b) Winter ??P (%)"))

p_fig12_5 <- ggplot2::ggplot(djf_plot, ggplot2::aes(x = phase, y = mean, fill = phase)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.45) +
  ggplot2::geom_col(width = 0.65, color = "black", linewidth = 0.25) +
  ggplot2::facet_grid(var_lbl ~ regime, scales = "free", space = "free_x") +
  ggplot2::scale_fill_manual(values = phase_colors, guide = "none") +
  ggplot2::labs(
    title = "Winter (DJF) Phase Composites Across Southeastern Turkiye",
    subtitle = "Peak-season thermal and precipitation responses to ENSO, NAO, and AO phases",
    x = NULL, y = "Winter Anomaly"
  ) +
  theme_journal(10.2) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 22, hjust = 1))

save_fig12(p_fig12_1, "Fig12_01_Regional_Phase_Composites", w = 14.5, h = 7.4)
save_fig12(p_fig12_2, "Fig12_02_T2M_Phase_Heatmap",        w = 14.5, h = 6.2)
save_fig12(p_fig12_3, "Fig12_03_Precip_Pct_Phase_Heatmap", w = 14.5, h = 6.2)
save_fig12(p_fig12_4, "Fig12_04_Phase_Contrast_CohensD",   w = 15.0, h = 6.2)
save_fig12(p_fig12_5, "Fig12_05_Winter_DJF_Composites",    w = 14.5, h = 7.0)

print(p_fig12_1)
print(p_fig12_2)
print(p_fig12_4)

# --- 8. Open output folder in a new window -----------------------------------
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(stage12_dir))
} else if (Sys.info()[["sysname"]] == "Darwin") {
  system2("open", shQuote(stage12_dir))
} else {
  system2("xdg-open", shQuote(stage12_dir))
}

message("Stage 12 completed! Workbook: ", xlsx_path)