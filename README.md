
# Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)

**Author:** Ahmet Solmaz  
**Research Period:** 1981–2025  
**Study Area:** Southeastern Türkiye  
**Research Fields:** Climatology | Hydroclimatology | Climate Variability | Atmospheric Teleconnections | Statistical Analysis

---

## 1. Research Overview

This study investigates the relationships between large-scale atmospheric circulation patterns and regional hydroclimatic variability in Southeastern Türkiye during 1981–2025.

The analysis focuses on three major atmospheric circulation indicators:

- North Atlantic Oscillation (NAO)
- El Niño–Southern Oscillation (ENSO), represented by the Oceanic Niño Index (ONI)
- Arctic Oscillation (AO)

The atmospheric indices are evaluated in relation to temperature and precipitation anomalies obtained from NASA POWER.

The study covers nine provinces:

Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Şanlıurfa, Siirt and Şırnak.

The main objective is to determine whether large-scale atmospheric variability is statistically associated with regional temperature and precipitation anomalies, whether these relationships differ between two sub-periods, and how hydroclimatic conditions vary across atmospheric phases.

## 2. Study Area

The study area includes nine provinces representing different topographic, continentality and hydroclimatic conditions in Southeastern Türkiye.

| Province | Country |
|---|---|
| Adıyaman | Türkiye |
| Batman | Türkiye |
| Diyarbakır | Türkiye |
| Gaziantep | Türkiye |
| Kilis | Türkiye |
| Mardin | Türkiye |
| Şanlıurfa | Türkiye |
| Siirt | Türkiye |
| Şırnak | Türkiye |

## 3. Data Sources and Variables

### 3.1. NASA POWER

Monthly climate data are obtained from NASA POWER for the period 1981–2025.

| Variable | Description | Unit |
|---|---|---|
| T2M | Mean air temperature | °C |
| T2M_MAX | Maximum air temperature | °C |
| T2M_MIN | Minimum air temperature | °C |
| PRECTOTCORR | Corrected precipitation | mm/day |

Precipitation values are converted to monthly totals where required. Temperature and precipitation anomalies are calculated with respect to the corresponding calendar-month climatology.

### 3.2. Atmospheric Circulation Indices

| Index | Full Name | Climate Process |
|---|---|---|
| NAO | North Atlantic Oscillation | North Atlantic atmospheric pressure variability |
| ONI | Oceanic Niño Index | ENSO-related tropical Pacific variability |
| AO | Arctic Oscillation | Northern Hemisphere atmospheric circulation |

The ONI represents the three-month running mean of sea-surface temperature anomalies in the Niño 3.4 region.

## 4. Research Objectives

The study addresses the following research questions:

1. What are the long-term temperature and precipitation characteristics of the nine provinces?
2. Are temperature and precipitation anomalies statistically associated with NAO, ONI and AO?
3. Do these associations remain stable during the study period?
4. Are atmospheric teleconnection relationships different between 1981–2002 and 2003–2025?
5. Do El Niño, La Niña, positive and negative NAO, and positive and negative AO phases correspond to different regional hydroclimatic conditions?
6. Are the observed relationships spatially consistent across the nine provinces?

## 5. Methodological Framework

### Stage 1. Data Quality Control

The initial stage includes:

- Date and temporal consistency checks.
- Missing-value assessment.
- Variable consistency checks.
- Monthly aggregation.
- Verification of the 1981–2025 study period.
- Identification of potential anomalous observations.

### Stage 2. Descriptive Statistical Analysis

The following statistics are calculated:

- Mean
- Standard deviation
- Minimum
- Maximum
- Coefficient of variation
- Monthly and annual climatological characteristics

### Stage 3. Anomaly Calculation

Calendar-month anomalies are calculated to remove the influence of the annual seasonal cycle.

Temperature anomaly:

\[
T'_{m,y}=T_{m,y}-\overline{T}_{m}
\]

Precipitation anomaly:

\[
P'_{m,y}=P_{m,y}-\overline{P}_{m}
\]

### Stage 4. Long-Term Trend Analysis

The Mann–Kendall test and Sen's slope estimator are used to investigate long-term temperature trends.

The analysis includes:

- Mann–Kendall Z statistic
- Statistical significance
- Sen's slope
- Multiple-testing correction where applicable

### Stage 5. Correlation Analysis

Pearson and Spearman correlation coefficients are used to evaluate associations between atmospheric indices and regional climate anomalies.

The analysis considers:

- NAO–temperature relationships
- NAO–precipitation relationships
- ONI–temperature relationships
- ONI–precipitation relationships
- AO–temperature relationships
- AO–precipitation relationships

Correlation results are interpreted as statistical associations, not evidence of causality.

### Stage 6. Partial Correlation Analysis

Partial correlations are used to examine the association between an atmospheric index and a regional climate variable while controlling for the other atmospheric indices.

This approach helps distinguish overlapping statistical associations among NAO, ONI and AO.

### Stage 7. Temporal Stability Analysis

Two sub-periods are compared:

| Period | Years |
|---|---|
| P1 | 1981–2002 |
| P2 | 2003–2025 |

The analysis evaluates whether atmospheric teleconnection–climate correlations differ between these periods.

Fisher's Z transformation is used for comparing independent correlation coefficients.

A statistically significant difference between periods does not necessarily mean that both individual period correlations are statistically significant.

### Stage 8. Atmospheric Phase Composite Analysis

Climate anomalies are compared across atmospheric phases.

ENSO phases:

- El Niño
- Neutral
- La Niña

NAO phases:

- Positive NAO
- Neutral NAO
- Negative NAO

AO phases:

- Positive AO
- Neutral AO
- Negative AO

The analysis uses phase composites and statistical contrast tests.

### Stage 9. Effect Size and Multiple Testing

Effect sizes are evaluated using Cohen's d.

The Benjamini–Hochberg false discovery rate procedure is applied where appropriate to reduce the risk of false-positive findings arising from multiple statistical tests.

---

# 6. Results

## 6.1. Overall Climatic Characteristics

The descriptive results indicate substantial differences in mean temperature and precipitation variability among the nine provinces.

| Province | Mean T2M (°C) | Mean PRECTOTCORR (mm/day) | Precipitation CV (%) |
|---|---:|---:|---:|
| Adıyaman | 10.78 | 1.10 | 97.09 |
| Batman | 15.88 | 1.34 | 96.62 |
| Diyarbakır | 15.23 | 1.29 | 95.87 |
| Gaziantep | 15.47 | 1.18 | 104.86 |
| Kilis | 16.98 | 1.33 | 95.19 |
| Mardin | 15.30 | 1.07 | 103.06 |
| Şanlıurfa | 17.52 | 0.94 | 114.73 |
| Siirt | 14.94 | 1.32 | 96.33 |
| Şırnak | 14.61 | 1.13 | 101.88 |

Şanlıurfa has the highest mean temperature and the highest precipitation coefficient of variation among the provinces listed. Kilis also exhibits a relatively high mean temperature, whereas Adıyaman has the lowest reported mean temperature.

The high precipitation coefficients of variation indicate substantial relative variability in precipitation. However, precipitation variability should be interpreted in relation to the mean precipitation amount and the seasonal distribution of rainfall.

### Figure 1. Overall Climatic Characteristics

![Figure 1. Overall Climatic Characteristics](results/figures/Figure_01_Overall_Means.png)

### Figure 2. Precipitation Variability

![Figure 2. Precipitation Variability](results/figures/Figure_02_Precipitation_CV.png)

## 6.2. Long-Term Temperature Trends

Positive Sen's slope estimates were obtained for both maximum and minimum temperature in all nine provinces.

### Maximum Temperature Trends

| Province | Sen's Slope (°C/decade) | 95% CI |
|---|---:|---|
| Adıyaman | +0.351 | 0.098 to 0.575 |
| Batman | +0.417 | 0.208 to 0.628 |
| Diyarbakır | +0.421 | 0.212 to 0.656 |
| Gaziantep | +0.446 | 0.263 to 0.660 |
| Kilis | +0.463 | 0.267 to 0.672 |
| Mardin | +0.451 | 0.241 to 0.638 |
| Şanlıurfa | +0.374 | 0.167 to 0.567 |
| Siirt | +0.382 | 0.192 to 0.605 |
| Şırnak | +0.461 | 0.259 to 0.662 |

### Minimum Temperature Trends

| Province | Sen's Slope (°C/decade) | 95% CI |
|---|---:|---|
| Adıyaman | +0.328 | 0.046 to 0.591 |
| Batman | +0.331 | 0.070 to 0.564 |
| Diyarbakır | +0.367 | 0.125 to 0.616 |
| Gaziantep | +0.350 | 0.186 to 0.520 |
| Kilis | +0.418 | 0.264 to 0.533 |
| Mardin | +0.343 | 0.119 to 0.552 |
| Şanlıurfa | +0.396 | 0.216 to 0.579 |
| Siirt | +0.401 | 0.140 to 0.639 |
| Şırnak | +0.356 | 0.148 to 0.544 |

All listed trends are positive and statistically significant after the reported FDR correction.

The maximum-temperature trend is stronger than the minimum-temperature trend in Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin and Şırnak. The reverse pattern is observed in Şanlıurfa and Siirt.

These results indicate widespread warming across the study area, while the relative contribution of daytime and nighttime warming differs among provinces.

### Figure 3. Maximum and Minimum Temperature Trends

![Figure 3. Temperature Trends](results/figures/Figure_03_Temperature_Trends_CI.png)

### Figure 4. Daytime and Nighttime Warming Asymmetry

![Figure 4. Warming Asymmetry](results/figures/Figure_04_Warming_Asymmetry.png)

## 6.3. Partial Correlation Analysis

Partial correlation analysis evaluates the association between each atmospheric circulation index and regional climate anomalies while controlling for the other indices.

The results should be interpreted as conditional statistical associations. They do not establish direct physical causation.

The province-level partial correlation results are provided in the Stage 10 Excel output:

`Stage10_Partial_Correlations_1981_2025.xlsx`

### Figure 5. Partial Correlation Analysis

![Figure 5. Partial Correlation Analysis](results/figures/Figure_05_Partial_Correlations.png)

## 6.4. Temporal Stability of Atmospheric Teleconnections

The temporal stability analysis compares the correlation structures of 1981–2002 and 2003–2025.

The available Diyarbakır results identify two statistically significant changes after FDR correction.

| Climate Variable | Atmospheric Index | P1 Correlation | P2 Correlation | Change in r | FDR p-value | Interpretation |
|---|---|---:|---:|---:|---:|---|
| T2M anomaly | ONI | -0.261 | +0.017 | +0.278 | 0.0065 | Significant change |
| Precipitation anomaly | NAO | -0.148 | +0.100 | +0.248 | 0.0178 | Significant change |

The ONI–mean temperature association changes from a negative correlation in the first period to a near-zero correlation in the second period.

The NAO–precipitation association also changes from a negative correlation to a positive correlation.

Importantly, the second-period ONI–temperature correlation is not statistically significant on its own. The significant result refers to the difference between the two periods.

These findings suggest that the statistical relationships between large-scale atmospheric variability and regional climate anomalies may not remain constant over time.

The results should be interpreted cautiously because the two periods have different lengths and monthly climate observations may exhibit temporal autocorrelation.

### Figure 6. Temporal Stability of Atmospheric Teleconnections

![Figure 6. Temporal Stability](results/figures/Figure_06_Temporal_Stability.png)

## 6.5. Winter Atmospheric Phase Composites

Winter (DJF) composites are used to examine differences in temperature and precipitation anomalies across atmospheric phases.

### ENSO

| Phase | Sample Size | Mean T2M Anomaly (°C) | Precipitation Anomaly (mm/day) | Precipitation Anomaly (%) |
|---|---:|---:|---:|---:|
| El Niño | 387 | -0.304 | +0.298 | +14.96 |
| Neutral | 396 | -0.143 | -0.050 | -2.38 |
| La Niña | 432 | +0.403 | -0.220 | -11.22 |

The pooled winter composites indicate cooler and wetter conditions during El Niño compared with La Niña. La Niña is associated with warmer and relatively drier conditions in the pooled results.

### NAO

| Phase | Sample Size | Mean T2M Anomaly (°C) | Precipitation Anomaly (mm/day) | Precipitation Anomaly (%) |
|---|---:|---:|---:|---:|
| Positive | 603 | -0.184 | -0.113 | -5.24 |
| Neutral | 414 | -0.119 | +0.039 | +1.53 |
| Negative | 198 | +0.809 | +0.261 | +12.76 |

The pooled results indicate warmer and wetter winter anomalies during negative NAO conditions compared with positive NAO conditions.

### AO

| Phase | Sample Size | Mean T2M Anomaly (°C) | Precipitation Anomaly (mm/day) | Precipitation Anomaly (%) |
|---|---:|---:|---:|---:|
| Positive | 432 | -1.023 | -0.318 | -15.50 |
| Neutral | 360 | +0.658 | +0.127 | +6.30 |
| Negative | 423 | +0.485 | +0.217 | +10.46 |

The pooled composites show colder and drier winter anomalies during positive AO conditions compared with negative AO conditions.

These pooled values summarize the observations included in the composite analysis. They should not be interpreted as uniform responses in every province.

### Figure 7. Winter Atmospheric Phase Composites

![Figure 7. Winter Phase Composites](results/figures/Figure_07_Winter_Phase_Composites.png)

## 6.6. Phase Contrast Analysis

Phase contrast tests quantify the differences between selected atmospheric phases.

### AO: Positive minus Negative

| Variable | Mean Difference | Cohen's d | Provinces with FDR-significant contrasts |
|---|---:|---:|---:|
| T2M anomaly | -0.722 | -0.442 | 9/9 |
| T2M_MAX anomaly | -0.611 | -0.271 | 8/9 |
| T2M_MIN anomaly | -0.915 | -0.324 | 9/9 |
| PRECTOTCORR anomaly | -0.226 | -0.253 | 2/9 |
| Precipitation percentage anomaly | -24.453 | -0.323 | 9/9 |

### ENSO: El Niño minus La Niña

| Variable | Mean Difference | Cohen's d | Provinces with FDR-significant contrasts |
|---|---:|---:|---:|
| T2M anomaly | -0.701 | -0.407 | 9/9 |
| T2M_MAX anomaly | -0.976 | -0.439 | 9/9 |
| T2M_MIN anomaly | -0.529 | -0.184 | 0/9 |
| PRECTOTCORR anomaly | +0.406 | +0.426 | 9/9 |
| Precipitation percentage anomaly | +29.117 | +0.344 | 7/9 |

### NAO: Positive minus Negative

| Variable | Mean Difference | Cohen's d | Provinces with FDR-significant contrasts |
|---|---:|---:|---:|
| T2M anomaly | -0.940 | -0.585 | 9/9 |
| T2M_MAX anomaly | -0.813 | -0.386 | 9/9 |
| T2M_MIN anomaly | -0.986 | -0.374 | 9/9 |
| PRECTOTCORR anomaly | -0.015 | -0.015 | 0/9 |
| Precipitation percentage anomaly | +5.924 | +0.062 | 0/9 |

The contrast results show that temperature differences are more spatially consistent than precipitation differences for several atmospheric phase comparisons.

For ENSO, El Niño minus La Niña contrasts indicate cooler mean and maximum temperature anomalies and higher precipitation anomalies.

For NAO, temperature contrasts are statistically significant across all nine provinces, while the precipitation contrasts are not significant in any province after FDR correction.

For AO, temperature and relative precipitation contrasts are significant in most or all provinces, whereas absolute precipitation anomaly differences are significant in only two provinces.

### Figure 8. Mean Differences Between Atmospheric Phases

![Figure 8. Phase Contrast Mean Differences](results/figures/Figure_08_Phase_Contrast_Mean_Differences.png)

### Figure 9. Effect Sizes of Atmospheric Phase Contrasts

![Figure 9. Cohen's d](results/figures/Figure_09_Cohens_d_Contrasts.png)

### Figure 10. Spatial Consistency of FDR-Significant Results

![Figure 10. FDR Significant Provinces](results/figures/Figure_10_FDR_Significant_Provinces.png)

---

# 7. Discussion

The findings indicate that regional hydroclimatic variability in Southeastern Türkiye is associated with large-scale atmospheric circulation variability. However, the strength and direction of these associations differ according to the climate variable, atmospheric index, province and analysis period.

The temperature trend analysis indicates positive maximum- and minimum-temperature trends across all nine provinces. This provides an important background for interpreting atmospheric teleconnection results because long-term warming and interannual atmospheric variability represent different temporal components of climate variability.

The partial correlation analysis provides a more conditional assessment of atmospheric associations by accounting for the other circulation indices. Nevertheless, partial correlations cannot fully isolate the physical mechanisms underlying regional climate variability.

The temporal stability results for Diyarbakır indicate that selected atmospheric relationships changed between the two sub-periods. This highlights the importance of considering non-stationarity when interpreting long-term teleconnection relationships.

The winter phase composites suggest that ENSO, NAO and AO phases correspond to different regional temperature and precipitation anomaly patterns. The phase contrast results further indicate that temperature responses are generally more spatially consistent than absolute precipitation responses.

Precipitation responses may be influenced by regional topography, Mediterranean circulation, continentality and the complex interaction of multiple atmospheric systems. Therefore, province-level differences should not be overlooked.

# 8. Scientific Contributions

The study provides the following contributions:

1. A multi-province assessment of atmospheric teleconnections across nine provinces in Southeastern Türkiye.
2. A combined evaluation of temperature and precipitation anomalies.
3. A comparative analysis of NAO, ENSO and AO associations.
4. An assessment of temporal stability between two multi-decadal periods.
5. A phase-composite approach to investigate hydroclimatic differences.
6. A province-level comparison of statistical significance and effect sizes.
7. An integrated framework for investigating regional hydroclimatic variability using publicly accessible climate datasets.

# 9. Limitations

Several limitations should be considered when interpreting the findings.

- NASA POWER is a gridded climate data product and does not represent direct station observations.
- Correlation and partial correlation analyses do not demonstrate causality.
- Atmospheric indices may exhibit temporal autocorrelation.
- ONI is based on overlapping three-month running means.
- Differences in sample size between atmospheric phases may affect statistical comparisons.
- The two temporal sub-periods have unequal lengths.
- Statistical significance does not necessarily imply a large or practically important effect.
- Regional topography and local circulation processes may influence the observed relationships.

Future research may incorporate station-based validation, lagged teleconnection analysis, robust autocorrelation-adjusted inference and additional atmospheric circulation indicators.

# 10. Conclusion

This study examines atmospheric teleconnections and regional hydroclimatic variability in Southeastern Türkiye during 1981–2025.

The results reveal positive maximum- and minimum-temperature trends across all nine provinces. The magnitude of daytime and nighttime warming differs spatially.

The partial correlation and temporal stability analyses indicate that atmospheric relationships are not necessarily constant over time. In the Diyarbakır results, significant temporal changes are identified for the ONI–mean temperature and NAO–precipitation relationships.

Winter phase composites indicate contrasting hydroclimatic conditions among ENSO, NAO and AO phases. The phase contrast analysis further demonstrates that temperature responses are generally more spatially consistent than absolute precipitation responses.

Overall, the findings emphasize the importance of integrating large-scale atmospheric circulation indices into regional hydroclimatic assessments. The study provides a reproducible statistical framework for investigating atmospheric variability and regional climate anomalies in Southeastern Türkiye.

# 11. Repository Structure

```text
Atmospheric-Teleconnections/
│
├── README.md
│
├── data/
│   ├── raw/
│   └── processed/
│
├── scripts/
│
├── results/
│   ├── tables/
│   └── figures/
│       ├── Figure_01_Overall_Means.png
│       ├── Figure_02_Precipitation_CV.png
│       ├── Figure_03_Temperature_Trends_CI.png
│       ├── Figure_04_Warming_Asymmetry.png
│       ├── Figure_05_Partial_Correlations.png
│       ├── Figure_06_Temporal_Stability.png
│       ├── Figure_07_Winter_Phase_Composites.png
│       ├── Figure_08_Phase_Contrast_Mean_Differences.png
│       ├── Figure_09_Cohens_d_Contrasts.png
│       └── Figure_10_FDR_Significant_Provinces.png
│
└── supplementary/
    ├── Stage10_Partial_Correlations_1981_2025.xlsx
    ├── Stage11_Temporal_Stability_1981_2025.xlsx
    └── Stage12_Phase_Composites_1981_2025.xlsx
```

# 12. Author

**Ahmet Solmaz**

Geography | Climatology | Hydroclimatological Research

Research interests include climate variability, atmospheric teleconnections, temperature trends, precipitation variability, hydroclimatology and statistical climate analysis.

---

**Keywords:** Atmospheric Teleconnections; NAO; ENSO; ONI; Arctic Oscillation; AO; NASA POWER; Climate Variability; Hydroclimatology; Temperature Anomalies; Precipitation Anomalies; Southeastern Türkiye; 1981–2025.
