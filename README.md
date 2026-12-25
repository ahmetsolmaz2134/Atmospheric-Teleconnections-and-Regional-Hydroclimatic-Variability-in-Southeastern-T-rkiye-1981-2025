# Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)

### Relationships Between NAO, ENSO, AO, Temperature and Precipitation

**Author:** Ahmet Solmaz  
**Research Period:** 1981–2025  
**Study Area:** Southeastern Türkiye  
**Spatial Coverage:** 9 Provinces  
**Temporal Resolution:** Monthly  
**Programming Environment:** R  
**Primary Climate Data Source:** NASA POWER  
**Atmospheric Circulation Indices:** NAO, ENSO (ONI), AO

---

## 1. Introduction

Atmospheric teleconnections represent large-scale patterns of atmospheric and oceanic variability that influence climate conditions across geographically distant regions. These circulation systems can affect regional temperature and precipitation through changes in atmospheric pressure, planetary wave patterns, storm tracks, moisture transport, and large-scale circulation.

The North Atlantic Oscillation (NAO), El Niño–Southern Oscillation (ENSO), and Arctic Oscillation (AO) are among the major climate variability modes investigated in regional climatological research.

Türkiye is located at a climatic transition zone between Mediterranean, continental, and subtropical circulation systems. Consequently, regional climate variability may be influenced by interactions between large-scale atmospheric circulation and regional geographical conditions.

Southeastern Türkiye represents an important study region because of its pronounced seasonal precipitation regime, high summer temperatures, and considerable spatial differences in hydroclimatic conditions.

Despite the importance of atmospheric teleconnections, their relationships with regional temperature and precipitation variability may differ considerably between individual provinces and seasons.

This research investigates the relationships between NAO, ENSO, and AO indices and monthly temperature and precipitation variability across nine provinces in Southeastern Türkiye during 1981–2025.

The study aims to identify the statistical relationships, seasonal differences, temporal changes, and potential delayed responses associated with large-scale atmospheric circulation patterns.

## 2. Research Objectives

The principal objective is to investigate the statistical relationships between large-scale atmospheric circulation indices and regional hydroclimatic variability in Southeastern Türkiye.

The specific objectives are:

1. To examine the relationships between NAO, ENSO, AO and regional temperature variability.
2. To investigate the influence of atmospheric circulation indices on monthly precipitation variability.
3. To identify seasonal differences in atmospheric teleconnection patterns.
4. To examine whether atmospheric circulation indices are associated with temperature and precipitation anomalies.
5. To investigate delayed relationships between circulation indices and regional climate variables.
6. To compare atmospheric teleconnection patterns among nine provinces.
7. To evaluate whether the strength and direction of teleconnection relationships have changed over time.
8. To investigate the combined statistical explanatory contribution of NAO, ENSO, and AO.

## 3. Study Area

The research covers nine provinces in Southeastern Türkiye:

- Adıyaman
- Batman
- Diyarbakır
- Gaziantep
- Kilis
- Mardin
- Siirt
- Şanlıurfa
- Şırnak

The geographical diversity of the study region provides an opportunity to investigate differences in the regional expression of large-scale atmospheric circulation patterns.

Each province will be represented by a geographical reference coordinate when extracting NASA POWER climate data.

**Spatial limitation:** Point-based extraction at provincial reference coordinates does not represent the spatial average of the entire province. This limitation will be considered when interpreting the results.

## 4. Research Questions

The research is structured around the following questions:

**RQ1.** Are NAO, ENSO, and AO significantly associated with monthly temperature variability in Southeastern Türkiye?

**RQ2.** Do these atmospheric circulation indices influence regional precipitation variability?

**RQ3.** Are teleconnection relationships stronger during winter and spring than during summer and autumn?

**RQ4.** Do the nine provinces exhibit different responses to atmospheric circulation variability?

**RQ5.** Are there delayed relationships between atmospheric circulation indices and regional temperature and precipitation?

**RQ6.** Have the statistical relationships between atmospheric circulation patterns and regional hydroclimatic variables changed between 1981 and 2025?

**RQ7.** Does the combined consideration of NAO, ENSO, and AO provide additional explanatory information compared with individual indices?

## 5. Data Sources and Variables

### 5.1. NASA POWER Climate Data

Monthly climate variables will be obtained from NASA POWER.

Source: https://power.larc.nasa.gov/

| Variable | Description | Unit |
|---|---|---|
| T2M | Monthly mean temperature at 2 metres | °C |
| T2M_MAX | Monthly maximum temperature | °C |
| T2M_MIN | Monthly minimum temperature | °C |
| PRECTOTCORR | Corrected total precipitation | mm/month |

The selected variables will be used to characterize regional temperature and precipitation variability.

The period 1981–2025 provides a common temporal framework for comparison with the atmospheric circulation indices.

### 5.2. North Atlantic Oscillation (NAO)

The NAO index represents atmospheric pressure variability between the subtropical Atlantic and the subpolar North Atlantic.

It will be used to investigate possible relationships between North Atlantic circulation variability and regional temperature and precipitation conditions.

### 5.3. El Niño–Southern Oscillation (ENSO)

ENSO will be represented using the Oceanic Niño Index (ONI).

ONI is based on sea-surface temperature anomalies in the Niño 3.4 region.

The index will be used to distinguish El Niño, La Niña, and neutral ENSO conditions.

### 5.4. Arctic Oscillation (AO)

The AO index represents atmospheric pressure variability between the Arctic and middle latitudes.

Its relationships with regional temperature and precipitation will be investigated at monthly and seasonal scales.

**Data consistency:** The three circulation indices will be obtained from authoritative NOAA archives. Their definitions, temporal resolution, standardization procedures, and reference periods will be documented before analysis. ONI's three-month running-average structure will be considered when aligning it with monthly climate observations.

## 6. Methodological Framework

The analysis will be conducted through a sequence of statistical procedures using the R programming environment.

### Stage 1. Data Acquisition and Preparation

Climate variables will be downloaded from NASA POWER using R.

Atmospheric circulation indices will be obtained from NOAA data archives.

The datasets will be standardized using a common date format and monthly time scale.

The following procedures will be implemented:

- Data retrieval and organization.
- Date standardization.
- Missing-value detection.
- Duplicate observation checks.
- Temporal consistency assessment.
- Identification of incomplete records.
- Construction of a unified monthly dataset.

The final dataset will contain monthly climate observations for nine provinces and the three atmospheric circulation indices.

### Stage 2. Descriptive Statistical Analysis

Descriptive statistics will be calculated for each province and climate variable.

The following statistical parameters will be examined:

- Mean
- Standard deviation
- Minimum
- Maximum
- Coefficient of variation
- Monthly climatological averages
- Seasonal averages

This stage will provide an overview of the spatial and temporal characteristics of regional climate variability.

### Stage 3. Climate Anomaly Analysis

Monthly temperature and precipitation anomalies will be calculated relative to a consistent climatological reference period.

Temperature anomalies will be expressed as differences from the monthly climatological mean.

Precipitation anomalies will be examined using both absolute and percentage deviations where appropriate.

Standardized anomalies will also be considered to facilitate comparisons among provinces and climate variables.

### Stage 4. Mann–Kendall Trend Analysis

The Mann–Kendall test will be applied to investigate monotonic trends in selected monthly and seasonal climate indicators.

The analysis will examine:

- Temperature trends.
- Maximum temperature trends.
- Minimum temperature trends.
- Precipitation trends.
- Seasonal climate variability.

The statistical significance of trends will be evaluated using an appropriate significance threshold.

### Stage 5. Sen's Slope Estimation

Sen's slope estimator will be used to quantify the magnitude and direction of detected trends.

Temperature trends will be expressed in °C/year or °C/decade.

Precipitation trends will be expressed in mm/year or mm/decade.

The combination of Mann–Kendall and Sen's slope will provide information about both trend significance and trend magnitude.

### Stage 6. Correlation Analysis

Pearson and Spearman correlation coefficients will be calculated to investigate relationships between atmospheric circulation indices and regional climate variables.

The following relationships will be examined:

- NAO–temperature.
- NAO–precipitation.
- ENSO–temperature.
- ENSO–precipitation.
- AO–temperature.
- AO–precipitation.

The analysis will be performed separately for each province.

Correlation coefficients, significance levels, and sample sizes will be reported.

Where appropriate, multiple-testing correction will be applied to avoid overinterpreting statistically significant results obtained from numerous comparisons.

### Stage 7. Seasonal Teleconnection Analysis

Seasonal analyses will be performed to identify differences in atmospheric teleconnection relationships.

The seasons will be classified as follows:

| Season | Months |
|---|---|
| Winter | December–January–February |
| Spring | March–April–May |
| Summer | June–July–August |
| Autumn | September–October–November |

The winter season will be assigned consistently across calendar years, ensuring that December is associated with the following January–February winter.

Seasonal correlation coefficients will be calculated for each atmospheric circulation index and climate variable.

This stage will help identify whether the relationships are season-dependent.

### Stage 8. Lagged Correlation Analysis

Lagged correlation analysis will investigate whether atmospheric circulation indices are statistically associated with regional climate variables after a time delay.

The following lag structures will be examined:

- Lag 0: Same-month relationship.
- Lag 1: One-month delay.
- Lag 2: Two-month delay.
- Lag 3: Three-month delay.

This analysis will help identify potential delayed statistical responses.

Because monthly climate and circulation series may exhibit temporal autocorrelation, significance testing will account for serial dependence where appropriate.

The three-month running-average structure of ONI will also be considered when interpreting lagged relationships.

### Stage 9. Multiple Linear Regression

Multiple linear regression models will be developed to examine the combined statistical relationship between atmospheric circulation indices and regional climate variables.

A general model will be expressed as:

\[
Y_t = \beta_0+\beta_1 NAO_t+\beta_2 ENSO_t+\beta_3 AO_t+\varepsilon_t
\]

Where:

- \(Y_t\) represents a regional temperature or precipitation variable.
- \(NAO_t\) represents the North Atlantic Oscillation index.
- \(ENSO_t\) represents the Oceanic Niño Index.
- \(AO_t\) represents the Arctic Oscillation index.
- \(\beta_0\) is the intercept.
- \(\beta_1,\beta_2,\beta_3\) are regression coefficients.
- \(\varepsilon_t\) is the residual term.

Separate models will be developed for each province and selected climate variables.

The following model diagnostics will be considered:

- Adjusted R².
- Regression coefficients.
- Confidence intervals.
- Statistical significance.
- Multicollinearity assessment.
- Residual autocorrelation.
- Residual distribution.

Where necessary, seasonal models and anomaly-based models will be used to reduce the influence of the annual temperature cycle and long-term trends.

### Stage 10. Partial Correlation Analysis

Partial correlation analysis will be applied to investigate the relationship between one atmospheric circulation index and a climate variable while statistically controlling for the other circulation indices.

For example, the partial relationship between NAO and precipitation will be examined while controlling for ENSO and AO.

This procedure will help distinguish individual statistical associations from relationships potentially influenced by covariance among circulation indices.

### Stage 11. Teleconnection Stability Analysis

The temporal stability of atmospheric teleconnection relationships will be investigated.

The 1981–2025 period will be divided into two comparison periods:

- 1981–2002
- 2003–2025

Correlation coefficients will be calculated separately for these periods.

The differences between the periods will be evaluated using appropriate statistical tests, confidence intervals, and sample-size considerations.

This analysis will investigate whether the statistical relationships between atmospheric circulation and regional climate have strengthened, weakened, or changed direction.

The division is an analytical comparison rather than an assumed climatic breakpoint.

### Stage 12. ENSO and NAO/AO Phase-Based Composite Analysis

Composite analysis will be conducted to compare regional climate conditions under different atmospheric circulation phases.

For ENSO, the ONI classification will distinguish:

- El Niño conditions.
- La Niña conditions.
- Neutral conditions.

For NAO and AO, positive and negative phases will be identified using documented index thresholds.

Mean temperature and precipitation anomalies will be compared across the different phases.

The analysis will help characterize the regional hydroclimatic conditions associated with different circulation regimes.

## 7. Statistical Evaluation

The statistical significance of relationships will be evaluated using a consistent analytical framework.

The following statistical measures will be reported:

| Statistical measure | Purpose |
|---|---|
| Pearson's r | Linear association |
| Spearman's rho | Rank-based association |
| Partial correlation | Association controlling for other indices |
| Regression coefficients | Estimated statistical relationships |
| Adjusted R² | Model explanatory performance |
| Mann–Kendall Z | Trend significance |
| Sen's slope | Trend magnitude |
| Confidence intervals | Estimation uncertainty |
| VIF | Multicollinearity assessment |

Statistical significance will generally be assessed at the 0.05 level, with appropriate corrections for multiple comparisons where necessary.

Statistical significance will not be interpreted as evidence of causality.

## 8. Expected Scientific Contributions

This research is expected to contribute to regional climatology by examining the relationships between large-scale atmospheric circulation patterns and hydroclimatic variability in Southeastern Türkiye.

Its principal contributions include:

1. A multi-index assessment of NAO, ENSO, and AO relationships with regional temperature and precipitation.
2. A province-level comparison of atmospheric teleconnection patterns across nine locations.
3. Identification of seasonal differences in atmospheric circulation–climate relationships.
4. Examination of potential delayed relationships between atmospheric circulation and regional climate.
5. Assessment of changes in teleconnection strength between different periods.
6. Evaluation of the combined statistical explanatory contribution of major atmospheric circulation indices.
7. Improved understanding of regional hydroclimatic variability in a climatically sensitive part of Türkiye.

The study will provide a regional statistical perspective on the relationship between large-scale climate variability and local hydroclimatic conditions.

## 9. Reproducibility and Computational Environment

All data preparation, statistical analyses, and visualizations will be performed using R.

The project is designed to rely primarily on openly accessible datasets and reproducible statistical procedures.

The main R packages expected to be used include:

```r
packages <- c(
  "nasapower",
  "tidyverse",
  "lubridate",
  "trend",
  "Kendall",
  "zyp",
  "Hmisc",
  "ppcor",
  "broom",
  "car",
  "ggplot2",
  "patchwork",
  "openxlsx",
  "scales"
)

install.packages(packages)
```

Package selection may be adjusted according to the final implementation and data structure.

## 10. Planned Figures and Outputs

The research will include a comprehensive set of statistical figures and tables.

### Figure 1. Study Area and Provincial Coverage

Geographical overview of the nine provinces included in the analysis.

### Figure 2. Temporal Evolution of Atmospheric Circulation Indices

Monthly time series of NAO, ONI, and AO during 1981–2025.

### Figure 3. Regional Temperature Evolution

Monthly and annual temperature variability across the nine provinces.

### Figure 4. Regional Precipitation Evolution

Temporal changes in monthly and annual precipitation.

### Figure 5. Temperature Anomaly Analysis

Comparison of temperature anomalies among the nine provinces.

### Figure 6. Precipitation Anomaly Analysis

Temporal distribution of positive and negative precipitation anomalies.

### Figure 7. Atmospheric Teleconnection Correlation Matrix

Correlation matrix showing the relationships between NAO, ENSO, AO, temperature, and precipitation.

### Figure 8. Seasonal Teleconnection Relationships

Comparison of correlation coefficients across winter, spring, summer, and autumn.

### Figure 9. Lagged Correlation Analysis

Relationships between circulation indices and climate variables at lags of 0–3 months.

### Figure 10. Multiple Regression Results

Comparison of regression coefficients and explanatory performance across provinces.

### Figure 11. Partial Correlation Analysis

Independent statistical relationships between individual circulation indices and regional climate variables.

### Figure 12. Temporal Stability of Teleconnection Relationships

Comparison of atmospheric teleconnection relationships between 1981–2002 and 2003–2025.

### Figure 13. ENSO Phase-Based Composite Analysis

Temperature and precipitation anomalies during El Niño, La Niña, and neutral conditions.

### Figure 14. NAO and AO Phase-Based Composite Analysis

Comparison of regional climate anomalies under positive and negative circulation phases.

### Figure 15. Provincial Comparison of Atmospheric Teleconnections

Comparative assessment of the strength and direction of circulation–climate relationships across all nine provinces.

All figures will be generated using reproducible R scripts.

## 11. Planned Repository Structure

```text
Atmospheric-Teleconnections-Southeastern-Turkiye/
│
├── README.md
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── indices/
│
├── scripts/
│   ├── 01_data_acquisition.R
│   ├── 02_data_preparation.R
│   ├── 03_descriptive_statistics.R
│   ├── 04_climate_anomalies.R
│   ├── 05_trend_analysis.R
│   ├── 06_correlation_analysis.R
│   ├── 07_seasonal_analysis.R
│   ├── 08_lagged_correlation.R
│   ├── 09_multiple_regression.R
│   ├── 10_partial_correlation.R
│   ├── 11_temporal_stability.R
│   ├── 12_composite_analysis.R
│   └── 13_visualization.R
│
├── results/
│   ├── tables/
│   ├── figures/
│   └── statistical_outputs/
│
└── documentation/
    └── methodology.md
```

## 12. Limitations

Several methodological considerations will be addressed during the research:

- NASA POWER climate variables are gridded/reanalysis-based products and should not be interpreted as direct observations from provincial meteorological stations.
- Point-based extraction does not represent complete provincial spatial averages.
- Correlation and regression analyses identify statistical relationships rather than causal mechanisms.
- Atmospheric circulation indices may exhibit temporal autocorrelation and covariance.
- ENSO, NAO, and AO relationships may vary seasonally and temporally.
- The relatively limited sample size of seasonal and subperiod analyses will be considered when interpreting statistical significance.
- The use of ONI as a three-month running mean requires careful temporal alignment with monthly climate observations.

These limitations will be explicitly considered in the interpretation of the findings.

## 13. Conclusion

This research provides a comprehensive statistical framework for examining atmospheric teleconnections and regional hydroclimatic variability in Southeastern Türkiye.

By integrating NAO, ENSO, and AO indices with monthly temperature and precipitation data, the study will investigate how large-scale atmospheric circulation patterns are associated with regional climate variability.

The comparison of nine provinces, four seasons, different time lags, and multiple statistical approaches will provide a detailed assessment of regional teleconnection characteristics.

The research is designed to contribute to the understanding of atmospheric circulation–climate relationships and their spatial and temporal variability in Southeastern Türkiye.

---

**Prepared by Ahmet Solmaz**  
*Geography | Climatology | Hydroclimatic Research*  
*R-based Climate Research and Statistical Analysis*
