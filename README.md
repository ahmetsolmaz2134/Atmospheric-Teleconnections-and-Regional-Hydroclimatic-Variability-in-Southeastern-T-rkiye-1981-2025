# Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)

### Province-Level Partial Correlations, Temporal Stability and Atmospheric Phase Composites

**Prepared by Ahmet Solmaz**

---

## Abstract

This study examines the statistical relationships between three large-scale atmospheric circulation indicators—the North Atlantic Oscillation (NAO), the Oceanic Niño Index (ONI, representing ENSO), and the Arctic Oscillation (AO)—and temperature and precipitation variability across nine provinces in Southeastern Türkiye during 1981–2025.

The regional assessment covers Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Şanlıurfa, Siirt and Şırnak. Meteorological variables include mean temperature (T2M), maximum temperature (T2M_MAX), minimum temperature (T2M_MIN) and corrected precipitation (PRECTOTCORR). The statistical analyses combine descriptive statistics, Mann–Kendall trend testing, Sen's slope estimation, partial correlation analysis, period-wise correlation comparisons, regression-slope stability tests and atmospheric-phase composite analysis.

The supplied results show positive and FDR-significant annual trends in maximum and minimum temperature in all nine provinces. Maximum-temperature Sen slopes range from +0.351 to +0.463 °C per decade, while minimum-temperature slopes range from +0.328 to +0.418 °C per decade. Partial correlations indicate that the relationships with temperature anomalies are generally negative after controlling for the other two indices, while ONI has a positive partial association with precipitation anomalies in seven provinces. Temporal-stability tests reveal changes in selected temperature–ONI and precipitation–NAO/AO relationships, with clear province-level heterogeneity. Phase contrasts show temperature and precipitation differences between El Niño and La Niña phases and between positive and negative AO phases.

The findings are interpreted as statistical associations, not causal effects. All numerical results reported below are taken from the supplied Stage 3/5 result summaries and the Stage 10, Stage 11 and Stage 12 Excel workbooks. No missing province-level values have been imputed or invented.

**Keywords:** Atmospheric teleconnections; NAO; ENSO; ONI; Arctic Oscillation; NASA POWER; partial correlation; temporal stability; phase composites; Southeastern Türkiye.

---

## 1. Introduction

Atmospheric teleconnections describe large-scale patterns of atmospheric and oceanic variability that can be associated with climate anomalies far from their regions of origin. NAO, ENSO and AO are among the major circulation modes considered in regional climate research. Their statistical relationships with temperature and precipitation can vary according to season, geographical setting, background climate and analysis period.

Southeastern Türkiye is a relevant regional setting for examining these relationships because the nine provinces included in this study exhibit differences in temperature and precipitation characteristics. A regional assessment is therefore required rather than relying on a single representative station or province.

This research evaluates three complementary dimensions:

1. **Independent statistical association:** partial correlations estimate the association between one teleconnection index and a climate anomaly while controlling for the other two indices.
2. **Temporal stability:** correlation and regression-slope comparisons assess whether teleconnection relationships differ between P1 (1981–2002) and P2 (2003–2025).
3. **Atmospheric phase contrasts:** composite means and statistical tests compare climate anomalies under opposing phases of ENSO, NAO and AO.

The study does not assume that a statistically significant association demonstrates a physical causal mechanism. Interpretation is restricted to the statistical evidence available in the supplied datasets.

## 1.1. Research objectives

- Quantify regional temperature and precipitation characteristics across all nine provinces.
- Evaluate annual maximum- and minimum-temperature trends.
- Separate the statistical association of NAO, ONI and AO using partial correlations.
- Identify province-level differences in partial correlation magnitude and significance.
- Examine temporal changes in correlation coefficients between P1 and P2.
- Test changes in regression coefficients between the two periods.
- Compare temperature and precipitation anomalies under atmospheric circulation phases.
- Evaluate the spatial consistency of ENSO, NAO and AO phase contrasts.
- Identify which findings are regionally coherent and which are province-specific.

## 1.2. Research questions

1. Are maximum and minimum temperatures increasing in all nine provinces?
2. Which teleconnection index retains the strongest partial association with mean, maximum and minimum temperature anomalies?
3. Is precipitation variability more strongly associated with ONI, NAO or AO after controlling for the other indices?
4. Do correlation relationships remain stable between 1981–2002 and 2003–2025?
5. Are changes in correlation coefficients accompanied by changes in regression slopes?
6. Do El Niño and La Niña phases exhibit contrasting temperature and precipitation anomalies across the provinces?
7. Are AO and NAO phase contrasts spatially consistent?
8. Which province-level results remain statistically significant after false-discovery-rate adjustment?

---

## 2. Study area

The study includes nine provinces in Southeastern Türkiye:

| Province | Province code used in source workbooks |
|---|---|
| Adıyaman | Adiyaman |
| Batman | Batman |
| Diyarbakır | Diyarbakir |
| Gaziantep | Gaziantep |
| Kilis | Kilis |
| Mardin | Mardin |
| Şanlıurfa | Sanliurfa |
| Siirt | Siirt |
| Şırnak | Sirnak |

The original English-language workbook labels are retained in the computational workflow, while Turkish province names are used in the narrative and figures.

---

## 3. Data and variables

### 3.1. Study period

The overall study period is 1981–2025, corresponding to 45 years. The monthly sample size reported for the descriptive and partial-correlation analyses is 540 observations per province.

The temporal-stability workbook divides the series into:

- **P1:** 1981–2002, 264 monthly observations.
- **P2:** 2003–2025, 276 monthly observations.

### 3.2. Meteorological variables

| Variable | Description | Unit |
|---|---|---|
| T2M | Mean air temperature | °C |
| T2M_MAX | Maximum air temperature | °C |
| T2M_MIN | Minimum air temperature | °C |
| PRECTOTCORR | Corrected precipitation | mm/day |
| T2M_anom | Mean temperature anomaly | °C |
| T2M_MAX_anom | Maximum temperature anomaly | °C |
| T2M_MIN_anom | Minimum temperature anomaly | °C |
| PRECTOTCORR_anom | Precipitation anomaly | mm/day |
| PRE_pct_anom | Precipitation percentage anomaly | % |
| PRE_std_anom | Standardized precipitation anomaly | Standardized units |

NASA POWER is the meteorological data source identified for this project. The supplied workbooks contain processed analysis outputs rather than the original daily or monthly source observations.

### 3.3. Atmospheric indices

| Index | Full name | Role in this study |
|---|---|---|
| NAO | North Atlantic Oscillation | North Atlantic circulation variability |
| ONI | Oceanic Niño Index | ENSO indicator |
| AO | Arctic Oscillation | Arctic atmospheric circulation variability |

ONI is a three-month running-mean index. Consecutive ONI observations are therefore temporally overlapping and should not be interpreted as fully independent observations.

---

## 4. Statistical methodology

### 4.1. Descriptive statistics

The descriptive assessment uses the mean, standard deviation, minimum, maximum and coefficient of variation.

\[
CV = \frac{SD}{Mean}\times 100
\]

The coefficient of variation is used to compare relative precipitation variability among provinces. Because precipitation is non-negative and can be strongly skewed, CV should not be interpreted as a complete description of its distribution.

### 4.2. Climate anomalies

Anomalies are evaluated relative to the corresponding climatological reference. Calendar-month anomaly calculation is important because it reduces the influence of the annual seasonal cycle in monthly teleconnection analyses.

### 4.3. Mann–Kendall trend test and Sen's slope

The Mann–Kendall test evaluates monotonic trend direction and statistical significance. Sen's slope estimates the median rate of change. Annual temperature trends are reported in °C per decade.

### 4.4. Partial correlation

For each climate anomaly, the partial correlation between one index and the climate variable is estimated while controlling for the other two indices.

The three models are:

- NAO controlling for ONI and AO.
- ONI controlling for NAO and AO.
- AO controlling for NAO and ONI.

The workbook reports zero-order correlations, partial correlations, confidence limits, p-values and FDR-adjusted p-values. The partial correlation is the principal quantity used to describe the index-specific association after statistical control.

### 4.5. Temporal correlation stability

Correlation coefficients from P1 and P2 are compared using Fisher's z transformation. The reported difference is:

\[
\Delta r = r_{P2}-r_{P1}
\]

The FDR-adjusted Fisher p-value is used to identify statistically significant changes between periods. A significant difference between two correlations does not necessarily imply that both individual period-specific correlations are significant.

### 4.6. Regression-slope stability

The Stage 11 workbook also reports period-specific regression coefficients, their standard errors, the coefficient difference and FDR-adjusted p-values. These tests evaluate whether the estimated statistical association expressed by the regression slope changes between P1 and P2.

### 4.7. Atmospheric phase composites

Stage 12 compares phase-specific means for ENSO, NAO and AO. The opposing-phase contrasts are:

- El Niño minus La Niña.
- NAO Positive minus NAO Negative.
- AO Positive minus AO Negative.

The workbook reports Welch's t-test, Wilcoxon p-values, Cohen's d and FDR-adjusted Welch p-values. The sign of the mean difference follows the contrast order shown above.

### 4.8. Multiple-testing correction

The Benjamini–Hochberg false discovery rate (FDR) procedure is used in the supplied results. Unless otherwise stated, statistical significance is evaluated at:

\[
p_{FDR}<0.05
\]

---

# 5. Results
## 5.1. Regional descriptive statistics

The following values are from the supplied Stage 3 overall-statistics results. Each province has 540 monthly observations.

| Province | T2M mean (°C) | T2M SD | T2M min | T2M max | PRE mean (mm/day) | PRE SD | PRE max | PRE CV (%) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Adıyaman | 10.78 | 9.57 | -7.56 | 27.30 | 1.10 | 1.07 | 6.99 | 97.09 |
| Batman | 15.88 | 10.47 | -2.65 | 33.08 | 1.34 | 1.29 | 7.00 | 96.62 |
| Diyarbakır | 15.23 | 10.52 | -3.69 | 32.67 | 1.29 | 1.23 | 6.69 | 95.87 |
| Gaziantep | 15.47 | 9.44 | -0.96 | 31.29 | 1.18 | 1.23 | 6.90 | 104.86 |
| Kilis | 16.98 | 8.59 | 1.52 | 31.20 | 1.33 | 1.27 | 7.17 | 95.19 |
| Mardin | 15.30 | 10.27 | -2.93 | 32.23 | 1.07 | 1.10 | 5.63 | 103.06 |
| Şanlıurfa | 17.52 | 9.97 | 0.32 | 34.18 | 0.94 | 1.08 | 7.61 | 114.73 |
| Siirt | 14.94 | 10.37 | -3.54 | 32.13 | 1.32 | 1.27 | 6.88 | 96.33 |
| Şırnak | 14.61 | 10.22 | -2.79 | 31.76 | 1.13 | 1.15 | 5.80 | 101.88 |

### Interpretation

Şanlıurfa has the highest reported mean temperature (17.52 °C), while Adıyaman has the lowest (10.78 °C). The highest mean precipitation rate is found in Batman (1.34 mm/day), followed by Kilis (1.33 mm/day) and Siirt (1.32 mm/day). Şanlıurfa has the lowest mean precipitation rate (0.94 mm/day).

Precipitation CV ranges from 95.19% in Kilis to 114.73% in Şanlıurfa. This indicates substantial relative variability in monthly precipitation across the region. Şanlıurfa has the highest relative variability, whereas Kilis has the lowest. CV alone, however, does not describe drought duration or precipitation persistence.

![Figure 1. Regional temperature and precipitation characteristics](results/figures/Figure_01_Overall_Means.png)

**Figure 1.** Mean temperature and mean precipitation across the nine provinces. Separate axes are used because temperature and precipitation have different physical units. The figure identifies Şanlıurfa as the warmest province in the supplied summary and Batman as the province with the highest mean precipitation rate.

![Figure 2. Precipitation coefficient of variation](results/figures/Figure_02_Precipitation_CV.png)

**Figure 2.** Precipitation coefficient of variation. The highest CV occurs in Şanlıurfa (114.73%), while the lowest occurs in Kilis (95.19%). These differences indicate that relative precipitation variability differs among provinces.

---

## 5.2. Annual temperature trends across all provinces

### 5.2.1. Maximum temperature

| Province | Sen slope (°C/decade) | 95% CI lower | 95% CI upper | FDR p |
|---|---:|---:|---:|---:|
| Adıyaman | +0.351 | +0.098 | +0.575 | 0.0111 |
| Batman | +0.417 | +0.208 | +0.628 | 0.000069 |
| Diyarbakır | +0.421 | +0.212 | +0.656 | 0.000581 |
| Gaziantep | +0.446 | +0.263 | +0.660 | 0.000070 |
| Kilis | +0.463 | +0.267 | +0.672 | 0.000108 |
| Mardin | +0.451 | +0.241 | +0.638 | 0.000037 |
| Şanlıurfa | +0.374 | +0.167 | +0.567 | 0.0011 |
| Siirt | +0.382 | +0.192 | +0.605 | 0.000131 |
| Şırnak | +0.461 | +0.259 | +0.662 | 0.000034 |

All nine maximum-temperature trends are positive and FDR-significant. The highest estimated trend is in Kilis (+0.463 °C/decade), closely followed by Şırnak (+0.461 °C/decade). Adıyaman has the lowest estimated rate (+0.351 °C/decade). All reported confidence intervals are above zero.

### 5.2.2. Minimum temperature

| Province | Sen slope (°C/decade) | 95% CI lower | 95% CI upper | FDR p |
|---|---:|---:|---:|---:|
| Adıyaman | +0.328 | +0.046 | +0.591 | 0.0327 |
| Batman | +0.331 | +0.070 | +0.564 | 0.0120 |
| Diyarbakır | +0.367 | +0.125 | +0.616 | 0.0042 |
| Gaziantep | +0.350 | +0.186 | +0.520 | 0.000325 |
| Kilis | +0.418 | +0.264 | +0.533 | 0.000034 |
| Mardin | +0.343 | +0.119 | +0.552 | 0.0075 |
| Şanlıurfa | +0.396 | +0.216 | +0.579 | 0.000332 |
| Siirt | +0.401 | +0.140 | +0.639 | 0.0035 |
| Şırnak | +0.356 | +0.148 | +0.544 | 0.0014 |

Minimum-temperature trends are positive and FDR-significant in all nine provinces. Kilis has the highest estimated rate (+0.418 °C/decade), while Adıyaman has the lowest (+0.328 °C/decade).

### 5.2.3. Daytime–nighttime trend contrast

| Province | Tmax slope | Tmin slope | Tmax − Tmin | Larger estimated trend |
|---|---:|---:|---:|---|
| Adıyaman | 0.351 | 0.328 | +0.023 | Tmax |
| Batman | 0.417 | 0.331 | +0.086 | Tmax |
| Diyarbakır | 0.421 | 0.367 | +0.054 | Tmax |
| Gaziantep | 0.446 | 0.350 | +0.096 | Tmax |
| Kilis | 0.463 | 0.418 | +0.045 | Tmax |
| Mardin | 0.451 | 0.343 | +0.108 | Tmax |
| Şanlıurfa | 0.374 | 0.396 | -0.022 | Tmin |
| Siirt | 0.382 | 0.401 | -0.019 | Tmin |
| Şırnak | 0.461 | 0.356 | +0.105 | Tmax |

The estimated maximum-temperature trend exceeds the minimum-temperature trend in seven provinces. The largest difference is in Mardin (+0.108 °C/decade), followed by Şırnak (+0.105) and Gaziantep (+0.096). Minimum-temperature trends are slightly larger in Şanlıurfa and Siirt. These are descriptive differences between Sen slopes; no formal test of the difference between paired maximum- and minimum-temperature trends was supplied.

![Figure 3. Maximum and minimum temperature trends](results/figures/Figure_03_Temperature_Trends_CI.png)

**Figure 3.** Sen's slope estimates and 95% confidence intervals for maximum and minimum temperature. The positive estimates and confidence intervals across all provinces indicate a regionally consistent warming signal in both temperature metrics.

![Figure 4. Daytime and nighttime warming asymmetry](results/figures/Figure_04_Warming_Asymmetry.png)

**Figure 4.** Difference between maximum- and minimum-temperature Sen slopes. Positive values indicate a larger estimated daytime (maximum-temperature) trend; negative values indicate a larger estimated nighttime (minimum-temperature) trend. The largest positive difference occurs in Mardin, while Şanlıurfa and Siirt show slightly larger minimum-temperature trends.

---

## 5.3. Stage 10: province-level partial correlations

The Stage 10 workbook contains 108 partial-correlation estimates: nine provinces × four climate variables × three teleconnection indices. Each estimate is based on 540 observations. The partial correlation controls for the other two indices.

### 5.3.1. Regional summary

| Climate variable | Index | Mean zero-order r | Mean partial r | Provinces significant after FDR |
|---|---|---:|---:|---:|
| Mean temperature anomaly | NAO | -0.2198 | -0.1203 | 9/9 |
| Mean temperature anomaly | ONI | -0.1273 | -0.1317 | 9/9 |
| Mean temperature anomaly | AO | -0.2041 | -0.1059 | 9/9 |
| Maximum temperature anomaly | NAO | -0.1665 | -0.1028 | 7/9 |
| Maximum temperature anomaly | ONI | -0.1612 | -0.1624 | 9/9 |
| Maximum temperature anomaly | AO | -0.1322 | -0.0559 | 1/9 |
| Minimum temperature anomaly | NAO | -0.1318 | -0.0417 | 0/9 |
| Minimum temperature anomaly | ONI | -0.0580 | -0.0626 | 0/9 |
| Minimum temperature anomaly | AO | -0.1643 | -0.1130 | 6/9 |
| Precipitation anomaly | NAO | -0.0131 | +0.0367 | 0/9 |
| Precipitation anomaly | ONI | +0.1516 | +0.1466 | 7/9 |
| Precipitation anomaly | AO | -0.0860 | -0.0873 | 2/9 |

### Regional interpretation

The mean-temperature anomaly results are the most spatially consistent: all nine provinces show FDR-significant partial correlations with NAO, ONI and AO. The mean partial correlation is negative for all three indices, with the largest absolute regional mean for ONI (-0.1317), followed by NAO (-0.1203) and AO (-0.1059).

For maximum-temperature anomalies, ONI is significant in all nine provinces and has a mean partial correlation of -0.1624. NAO is significant in seven provinces, while AO is significant in only one. Within the supplied partial-correlation framework, ONI therefore has the most spatially consistent association with maximum-temperature anomalies.

Minimum-temperature anomalies show a different pattern. No province has an FDR-significant partial correlation with NAO or ONI, whereas AO is significant in six provinces. This indicates that the index-specific statistical relationships differ between maximum and minimum temperature.

For precipitation anomalies, ONI is the most spatially consistent index: seven of nine provinces have significant partial correlations, and the regional mean partial correlation is +0.1466. NAO is not FDR-significant in any province. AO is significant in two provinces. Thus, the supplied results identify ONI as the strongest regionally consistent partial correlate of precipitation anomalies.

### 5.3.2. Mean temperature anomaly: province-level partial correlations

| Province | NAO partial r (FDR p) | ONI partial r (FDR p) | AO partial r (FDR p) |
|---|---:|---:|---:|
| Adıyaman | -0.092* (0.0371) | -0.104* (0.0192) | -0.149** (0.0044) |
| Batman | -0.116* (0.0151) | -0.144** (0.0044) | -0.111* (0.0165) |
| Diyarbakır | -0.108* (0.0171) | -0.135** (0.0059) | -0.110* (0.0165) |
| Gaziantep | -0.128** (0.0073) | -0.111* (0.0165) | -0.090* (0.0378) |
| Kilis | -0.126** (0.0076) | -0.107* (0.0179) | -0.090* (0.0379) |
| Mardin | -0.129** (0.0073) | -0.142** (0.0044) | -0.106* (0.0179) |
| Şanlıurfa | -0.128** (0.0073) | -0.140** (0.0045) | -0.098* (0.0268) |
| Siirt | -0.114* (0.0157) | -0.143** (0.0044) | -0.110* (0.0165) |
| Şırnak | -0.142** (0.0044) | -0.161** (0.0044) | -0.090* (0.0378) |

### Maximum temperature anomaly: province-level partial correlations

| Province | NAO partial r (FDR p) | ONI partial r (FDR p) | AO partial r (FDR p) |
|---|---:|---:|---:|
| Adıyaman | -0.086 (0.0663) | -0.134** (0.0062) | -0.108* (0.0254) |
| Batman | -0.099* (0.0415) | -0.176*** (0.0002) | -0.068 (0.1401) |
| Diyarbakır | -0.093* (0.0498) | -0.197*** (5.45e-05) | -0.055 (0.2283) |
| Gaziantep | -0.113* (0.0230) | -0.111* (0.0230) | -0.032 (0.4760) |
| Kilis | -0.147** (0.0025) | -0.112* (0.0230) | -0.005 (0.9084) |
| Mardin | -0.095* (0.0477) | -0.192*** (5.45e-05) | -0.068 (0.1401) |
| Şanlıurfa | -0.112* (0.0230) | -0.153** (0.0016) | -0.037 (0.4285) |
| Siirt | -0.086 (0.0663) | -0.196*** (5.45e-05) | -0.074 (0.1149) |
| Şırnak | -0.095* (0.0477) | -0.191*** (5.45e-05) | -0.056 (0.2283) |

### Minimum temperature anomaly: province-level partial correlations

| Province | NAO partial r (FDR p) | ONI partial r (FDR p) | AO partial r (FDR p) |
|---|---:|---:|---:|
| Adıyaman | -0.011 (0.8024) | -0.086 (0.1400) | -0.142* (0.0262) |
| Batman | -0.043 (0.4180) | -0.070 (0.1842) | -0.120* (0.0282) |
| Diyarbakır | -0.021 (0.6829) | -0.069 (0.1842) | -0.128* (0.0282) |
| Gaziantep | -0.051 (0.3228) | -0.031 (0.5502) | -0.115* (0.0335) |
| Kilis | -0.067 (0.1948) | -0.016 (0.7358) | -0.091 (0.1183) |
| Mardin | -0.031 (0.5502) | -0.082 (0.1422) | -0.124* (0.0282) |
| Şanlıurfa | -0.053 (0.3228) | -0.052 (0.3228) | -0.084 (0.1400) |
| Siirt | -0.027 (0.5950) | -0.078 (0.1441) | -0.122* (0.0282) |
| Şırnak | -0.072 (0.1819) | -0.080 (0.1441) | -0.091 (0.1183) |

### Precipitation anomaly: province-level partial correlations

| Province | NAO partial r (FDR p) | ONI partial r (FDR p) | AO partial r (FDR p) |
|---|---:|---:|---:|
| Adıyaman | +0.034 (0.4918) | +0.136** (0.0053) | -0.056 (0.2882) |
| Batman | +0.025 (0.5869) | +0.164** (0.0012) | -0.080 (0.1451) |
| Diyarbakır | +0.022 (0.6163) | +0.184*** (0.0002) | -0.063 (0.2249) |
| Gaziantep | +0.033 (0.4918) | +0.093 (0.0849) | -0.123* (0.0128) |
| Kilis | +0.050 (0.3557) | +0.077 (0.1451) | -0.159** (0.0012) |
| Mardin | +0.043 (0.3963) | +0.200*** (8.35e-05) | -0.074 (0.1547) |
| Şanlıurfa | +0.045 (0.3861) | +0.151** (0.0017) | -0.078 (0.1451) |
| Siirt | +0.032 (0.4918) | +0.160** (0.0012) | -0.073 (0.1547) |
| Şırnak | +0.047 (0.3682) | +0.156** (0.0013) | -0.079 (0.1451) |

Asterisks denote FDR-adjusted significance: * p < 0.05, ** p < 0.01, *** p < 0.001. Values are partial correlations, not zero-order correlations.

### 5.3.3. Province-specific interpretation of partial-correlation significance

| Province | Mean temperature | Maximum temperature | Minimum temperature | Precipitation |
|---|---|---|---|---|
| Adıyaman | NAO, ONI, AO | ONI, AO | AO | ONI |
| Batman | NAO, ONI, AO | NAO, ONI | AO | ONI |
| Diyarbakır | NAO, ONI, AO | NAO, ONI | AO | ONI |
| Gaziantep | NAO, ONI, AO | NAO, ONI | AO | AO |
| Kilis | NAO, ONI, AO | NAO, ONI | None | AO |
| Mardin | NAO, ONI, AO | NAO, ONI | AO | ONI |
| Şanlıurfa | NAO, ONI, AO | NAO, ONI | None | ONI |
| Siirt | NAO, ONI, AO | ONI | AO | ONI |
| Şırnak | NAO, ONI, AO | NAO, ONI | None | ONI |

ONI is significant for precipitation in seven provinces. Gaziantep and Kilis are the exceptions; both instead show significant AO partial correlations for precipitation. For maximum temperature, ONI is significant in all nine provinces, while NAO is significant in seven and AO in one. For minimum temperature, AO is significant in six provinces; NAO and ONI are not significant in any province after FDR adjustment.

![Figure 5. Province-level partial correlation heatmaps](results/figures/Figure_05_Partial_Correlation_Heatmaps.png)

**Figure 5.** Partial correlations between NAO, ONI and AO and four climate anomalies. The other two indices are controlled in each partial-correlation estimate. The figure highlights the regional consistency of mean-temperature relationships and ONI–precipitation associations.
