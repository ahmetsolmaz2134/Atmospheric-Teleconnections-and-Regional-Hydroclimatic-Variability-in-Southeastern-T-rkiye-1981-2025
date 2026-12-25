options(timeout = 20)

pkgs <- c("nasapower", "tidyverse", "lubridate", "trend", "Kendall", "broom", "car", "openxlsx", "scales", "patchwork")
miss <- pkgs[!pkgs %in% rownames(installed.packages())]
if (length(miss) > 0) install.packages(miss, dependencies = TRUE)

suppressPackageStartupMessages({
  library(nasapower); library(tidyverse); library(lubridate)
  library(trend); library(Kendall); library(broom); library(car)
  library(openxlsx); library(scales); library(patchwork)
})

out_dir   <- "outputs_teleconnections_1981_2025"
cache_dir <- file.path(out_dir, "cache")
dir.create(file.path(out_dir, "tables"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out_dir, "figures_png"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out_dir, "figures_tiff"), recursive = TRUE, showWarnings = FALSE)
dir.create(cache_dir, recursive = TRUE, showWarnings = FALSE)

provinces <- tribble(
  ~province,    ~lat,    ~lon,
  "Adiyaman",   37.7648, 38.2786,
  "Batman",     37.8812, 41.1351,
  "Diyarbakir", 37.9144, 40.2306,
  "Gaziantep",  37.0662, 37.3833,
  "Kilis",      36.7184, 37.1212,
  "Mardin",     37.3212, 40.7245,
  "Siirt",      37.9333, 41.9500,
  "Sanliurfa",  37.1591, 38.7969,
  "Sirnak",     37.4187, 42.4918
)

# 1) NASA POWER (??nbellekli)
nasa_rds <- file.path(cache_dir, "nasa_power_9prov_1981_2025.rds")
if (file.exists(nasa_rds)) {
  climate_df <- readRDS(nasa_rds)
} else {
  mons <- c("JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC")
  climate_df <- purrr::map_dfr(seq_len(nrow(provinces)), function(i) {
    p <- provinces[i, ]
    message("NASA POWER indiriliyor: ", p$province)
    df <- nasapower::get_power(
      community = "ag", lonlat = c(p$lon, p$lat),
      pars = c("T2M", "T2M_MAX", "T2M_MIN", "PRECTOTCORR"),
      dates = c("1981-01-01", "2025-12-31"), temporal_api = "monthly"
    )
    names(df) <- toupper(names(df))
    df %>%
      tidyr::pivot_longer(cols = dplyr::all_of(intersect(mons, names(df))), names_to = "m_str", values_to = "val") %>%
      dplyr::mutate(
        month = match(m_str, mons), year = as.integer(.data[["YEAR"]]),
        date = lubridate::make_date(year, month, 1), province = p$province,
        param = as.character(.data[["PARAMETER"]]), val = suppressWarnings(as.numeric(val))
      ) %>%
      dplyr::filter(!is.na(month), !is.na(year), year >= 1981, year <= 2025) %>%
      dplyr::select(province, year, month, date, param, val) %>%
      tidyr::pivot_wider(names_from = param, values_from = val, values_fn = ~ mean(.x, na.rm = TRUE))
  }) %>% dplyr::distinct(province, date, .keep_all = TRUE) %>% dplyr::arrange(province, date)
  saveRDS(climate_df, nasa_rds)
}

# 2) NOAA indeksleri (file.choose YOK; a?? engeli varsa CSV veya NA ile devam)
load_idx <- function(urls, csv_file, col_name) {
  if (file.exists(csv_file)) {
    d <- readr::read_csv(csv_file, show_col_types = FALSE)
    names(d) <- tolower(trimws(names(d)))
    vcol <- setdiff(names(d), "date")[1]
    return(d %>% dplyr::mutate(date = lubridate::floor_date(as.Date(date), "month"),
                               !!col_name := suppressWarnings(as.numeric(.data[[vcol]]))) %>%
             dplyr::filter(lubridate::year(date) >= 1981, lubridate::year(date) <= 2025) %>%
             dplyr::select(date, dplyr::all_of(col_name)))
  }
  for (u in urls) {
    lines <- tryCatch(readr::read_lines(u, progress = FALSE), error = function(e) NULL)
    if (!is.null(lines) && length(lines) > 20) {
      out <- tryCatch({
        tibble::tibble(line = stringr::str_squish(lines)) %>%
          dplyr::filter(stringr::str_detect(line, "^(19|20)\\d{2}\\s+")) %>%
          tidyr::separate(line, into = c("year", paste0("m", 1:12)), sep = "\\s+", extra = "drop", fill = "right") %>%
          dplyr::mutate(dplyr::across(dplyr::everything(), ~ suppressWarnings(as.numeric(.x)))) %>%
          dplyr::filter(year >= 1981, year <= 2025) %>%
          tidyr::pivot_longer(dplyr::starts_with("m"), names_to = "m", values_to = col_name) %>%
          dplyr::mutate(month = as.integer(stringr::str_remove(m, "m")),
                        date = lubridate::make_date(year, month, 1),
                        !!col_name := dplyr::if_else(.data[[col_name]] <= -99, NA_real_, .data[[col_name]])) %>%
          dplyr::select(date, dplyr::all_of(col_name))
      }, error = function(e) NULL)
      if (!is.null(out) && nrow(out) >= 400) return(out)
    }
  }
  message("Uyari: ", col_name, " alinamadi (", csv_file, " bulunamadi). NA seri ile devam.")
  tibble::tibble(date = seq.Date(as.Date("1981-01-01"), as.Date("2025-12-01"), by = "month"), !!col_name := NA_real_)
}

nao_df <- load_idx(c("https://www.cpc.ncep.noaa.gov/products/precip/CWlink/pna/norm.nao.monthly.b5001.current.ascii.table",
                     "https://psl.noaa.gov/data/correlation/nao.data"), file.path(cache_dir, "nao_1981_2025.csv"), "NAO")
ao_df  <- load_idx(c("https://www.cpc.ncep.noaa.gov/products/precip/CWlink/daily_ao_index/monthly.ao.index.b50.current.ascii.table",
                     "https://psl.noaa.gov/data/correlation/ao.data"),  file.path(cache_dir, "ao_1981_2025.csv"),  "AO")
oni_df <- load_idx(character(0), file.path(cache_dir, "oni_1981_2025.csv"), "ONI")

panel_df <- climate_df %>%
  dplyr::left_join(nao_df, by = "date") %>%
  dplyr::left_join(ao_df,  by = "date") %>%
  dplyr::left_join(oni_df, by = "date") %>%
  dplyr::mutate(
    season_year = dplyr::if_else(month == 12, year + 1L, year),
    season = dplyr::case_when(month %in% c(12,1,2) ~ "Winter", month %in% c(3,4,5) ~ "Spring",
                              month %in% c(6,7,8) ~ "Summer", TRUE ~ "Autumn")
  )

print(dplyr::count(panel_df, province))