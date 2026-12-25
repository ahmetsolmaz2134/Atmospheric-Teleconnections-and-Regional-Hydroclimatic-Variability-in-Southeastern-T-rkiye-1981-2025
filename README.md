# Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)

### Province-Level Partial Correlations, Temporal Stability, Atmospheric Phase Composites and Regional Comparisons

**Prepared by Ahmet Solmaz**

---

## Abstract

This study investigates the statistical relationships between large-scale atmospheric circulation patterns and regional hydroclimatic variability across nine provinces in Southeastern Türkiye during 1981–2025.

The research examines three major atmospheric teleconnection indicators:

- North Atlantic Oscillation (NAO)
- Oceanic Niño Index (ONI), representing ENSO variability
- Arctic Oscillation (AO)

The study area includes Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Şanlıurfa, Siirt and Şırnak.

The meteorological variables include mean temperature (T2M), maximum temperature (T2M_MAX), minimum temperature (T2M_MIN) and corrected precipitation (PRECTOTCORR).

The analytical framework combines descriptive statistics, Mann–Kendall trend analysis, Sen's slope estimation, partial correlations, temporal correlation stability tests, regression-slope comparisons and atmospheric phase composite analysis.

The supplied trend results identify statistically significant positive trends in maximum and minimum temperatures across all nine provinces. Maximum-temperature Sen slopes range from +0.351 to +0.463 °C per decade, while minimum-temperature slopes range from +0.328 to +0.418 °C per decade.

The Stage 10 partial-correlation results demonstrate that the statistical relationships between atmospheric indices and climate anomalies vary according to the meteorological variable. Mean-temperature anomalies exhibit significant partial associations with all three indices in all nine provinces. ONI has the most spatially consistent partial association with maximum-temperature anomalies and precipitation anomalies.

The Stage 11 temporal-stability results reveal widespread changes in the relationships between mean-temperature anomalies and ONI, and between precipitation anomalies and NAO. The magnitude and statistical significance of these changes vary among provinces.

The Stage 12 phase-composite analysis identifies contrasting temperature and precipitation anomaly patterns between El Niño and La Niña phases and between positive and negative AO phases.

Overall, the results indicate that atmospheric teleconnection relationships across Southeastern Türkiye are variable-specific, spatially heterogeneous and temporally non-stationary.

The findings represent statistical associations and do not independently establish causal atmospheric mechanisms.

**Keywords:** Atmospheric Teleconnections; NAO; ENSO; ONI; Arctic Oscillation; NASA POWER; Partial Correlation; Climate Variability; Temperature Anomalies; Precipitation Anomalies; Southeastern Türkiye.

---

# 1. Introduction

Atmospheric teleconnections describe large-scale patterns of atmospheric and oceanic variability that may influence climatic conditions across geographically distant regions.

The North Atlantic Oscillation, El Niño–Southern Oscillation and Arctic Oscillation are among the major circulation patterns investigated in regional climate research.

Their potential relationships with regional temperature and precipitation are important because atmospheric circulation can influence pressure gradients, storm tracks, moisture transport and the distribution of regional climate anomalies.

Southeastern Türkiye represents an important geographical setting for examining these relationships.

The nine provinces included in this study exhibit different temperature and precipitation characteristics. Therefore, a province-level assessment is necessary to determine whether atmospheric teleconnection relationships are spatially consistent or heterogeneous.

This research evaluates three complementary dimensions:

1. The independent statistical associations between atmospheric indices and regional climate anomalies.
2. Changes in teleconnection relationships between two different periods.
3. Differences in temperature and precipitation anomalies under contrasting atmospheric circulation phases.

The study also investigates whether the statistical relationships identified for one province are representative of the wider region.

## 1.1. Research Objectives

The principal objectives are:

1. To characterize regional temperature and precipitation conditions during 1981–2025.
2. To identify long-term changes in maximum and minimum temperature.
3. To evaluate the partial relationships between NAO, ONI, AO and temperature anomalies.
4. To investigate the associations between atmospheric indices and precipitation anomalies.
5. To compare the partial correlation structures of the nine provinces.
6. To examine temporal changes in correlation coefficients between 1981–2002 and 2003–2025.
7. To evaluate changes in regression coefficients between the two periods.
8. To compare ENSO, NAO and AO phase-related temperature and precipitation anomalies.
9. To identify spatially consistent and province-specific atmospheric phase responses.

## 1.2. Research Questions

- Are maximum and minimum temperatures increasing across all nine provinces?
- Which atmospheric index exhibits the strongest partial association with mean-temperature anomalies?
- Does ONI exhibit a more consistent relationship with precipitation anomalies than NAO and AO?
- Are the relationships between atmospheric circulation indices and climate anomalies temporally stable?
- Do the nine provinces respond similarly to El Niño and La Niña phases?
- Are positive and negative AO phases associated with contrasting temperature and precipitation anomalies?
- Which atmospheric phase contrasts remain significant after FDR correction?

---

# 2. Study Area

The research covers nine provinces in Southeastern Türkiye.

| Province | Study Region |
|---|---|
| Adıyaman | Southeastern Türkiye |
| Batman | Southeastern Türkiye |
| Diyarbakır | Southeastern Türkiye |
| Gaziantep | Southeastern Türkiye |
| Kilis | Southeastern Türkiye |
| Mardin | Southeastern Türkiye |
| Şanlıurfa | Southeastern Türkiye |
| Siirt | Southeastern Türkiye |
| Şırnak | Southeastern Türkiye |

The province-level design makes it possible to investigate spatial differences in the relationships between atmospheric circulation and regional hydroclimatic variability.

---

# 3. Data and Variables

## 3.1. Study Period

The research period covers 1981–2025.

The monthly dataset contains 540 observations per province.

The temporal stability analysis uses two periods:

| Period | Years | Monthly observations |
|---|---|---:|
| P1 | 1981–2002 | 264 |
| P2 | 2003–2025 | 276 |

## 3.2. Meteorological Variables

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

NASA POWER is used as the meteorological data source.

## 3.3. Atmospheric Teleconnection Indices

| Index | Full Name | Description |
|---|---|---|
| NAO | North Atlantic Oscillation | North Atlantic atmospheric circulation |
| ONI | Oceanic Niño Index | ENSO indicator |
| AO | Arctic Oscillation | Arctic atmospheric circulation |

ONI is based on a three-month running mean. Its overlapping temporal structure should be considered when interpreting monthly statistical relationships.

---

# 4. Methodology

## 4.1. Descriptive Statistics

Descriptive statistics are used to characterize the distribution of temperature and precipitation.

The statistical indicators include:

- Mean
- Standard deviation
- Minimum
- Maximum
- Coefficient of variation

The coefficient of variation is calculated as:

\[
CV=\frac{SD}{Mean}\times100
\]

## 4.2. Climate Anomalies

Climate anomalies are calculated relative to corresponding climatological reference values.

Temperature anomaly:

\[
T'_{i,t}=T_{i,t}-\overline{T}_{i,m}
\]

Precipitation anomaly:

\[
P'_{i,t}=P_{i,t}-\overline{P}_{i,m}
\]

Calendar-month anomaly calculation helps reduce the influence of the annual seasonal cycle.

## 4.3. Mann–Kendall Trend Test

The Mann–Kendall test is used to evaluate monotonic trends.

\[
S=\sum_{i=1}^{n-1}\sum_{j=i+1}^{n}sgn(x_j-x_i)
\]

Positive values indicate increasing tendencies, whereas negative values indicate decreasing tendencies.

## 4.4. Sen's Slope

Sen's slope estimates the magnitude of a monotonic trend.

\[
Q_i=\frac{x_j-x_k}{j-k}
\]

The median of the pairwise slopes is used as the final estimate.

Annual temperature trends are reported in °C per decade.

## 4.5. Partial Correlation Analysis

Partial correlation is used to investigate the statistical relationship between an atmospheric index and a climate variable while controlling for the other two atmospheric indices.

Three partial-correlation models are evaluated:

- NAO controlling for ONI and AO.
- ONI controlling for NAO and AO.
- AO controlling for NAO and ONI.

The analysis includes:

- Zero-order correlation.
- Partial correlation.
- Confidence intervals.
- Partial-correlation p-values.
- FDR-adjusted p-values.

Partial correlation helps distinguish the statistical association of an individual index from the shared association among multiple atmospheric indices.

## 4.6. Temporal Correlation Stability

The study compares correlation coefficients between P1 and P2.

The difference is calculated as:

\[
\Delta r=r_{P2}-r_{P1}
\]

Fisher's z transformation is used to evaluate differences between correlation coefficients.

The FDR-adjusted Fisher p-value is used to identify statistically significant changes.

## 4.7. Regression-Slope Stability

Regression coefficients are estimated separately for P1 and P2.

The difference between the two coefficients is:

\[
\Delta\beta=\beta_{P2}-\beta_{P1}
\]

The analysis evaluates whether the statistical association between atmospheric indices and climate anomalies changed between the two periods.

## 4.8. Atmospheric Phase Composite Analysis

Atmospheric phase composites are evaluated for:

### ENSO
- El Niño
- Neutral
- La Niña

### NAO
- Positive
- Neutral
- Negative

### AO
- Positive
- Neutral
- Negative

The phase analysis includes:

- Mean temperature anomalies.
- Maximum temperature anomalies.
- Minimum temperature anomalies.
- Precipitation anomalies.
- Precipitation percentage anomalies.

## 4.9. Statistical Contrast Tests

The opposing-phase comparisons are:

- El Niño minus La Niña.
- NAO Positive minus NAO Negative.
- AO Positive minus AO Negative.

The statistical tests include:

- Welch's t-test.
- Wilcoxon test.
- Cohen's d.
- Benjamini–Hochberg FDR correction.

The significance threshold is:

\[
p_{FDR}<0.05
\]

The sign of each difference follows the contrast order.

A negative difference means that the first phase has a lower mean than the second phase.

---

# 5. Results

# 5.1. Regional Descriptive Statistics

The descriptive statistics are based on 540 monthly observations per province.

| Province | T2M Mean | T2M SD | T2M Min | T2M Max | PRE Mean | PRE SD | PRE Max | PRE CV |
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

*Temperature is expressed in °C and precipitation in mm/day. PRE CV is expressed in percent.*

### Interpretation

Şanlıurfa has the highest reported mean temperature (17.52 °C), while Adıyaman has the lowest (10.78 °C).

The highest mean precipitation rate is observed in Batman (1.34 mm/day), followed by Kilis (1.33 mm/day) and Siirt (1.32 mm/day).

Şanlıurfa has the lowest mean precipitation rate (0.94 mm/day).

The precipitation coefficient of variation ranges from 95.19% in Kilis to 114.73% in Şanlıurfa.

The 19.54-percentage-point difference between these two provinces indicates substantial spatial variability in relative precipitation variability.

![Figure 1. Regional descriptive statistics](results/figures/Figure_01_Overall_Means.png)

**Figure 1.** Regional comparison of temperature and precipitation characteristics. The figure provides a comparative overview of the nine provinces using separate scales for temperature and precipitation.

![Figure 2. Precipitation coefficient of variation](results/figures/Figure_02_Precipitation_CV.png)

**Figure 2.** Precipitation coefficient of variation across the nine provinces. Şanlıurfa exhibits the highest relative variability, whereas Kilis exhibits the lowest.

---

# 5.2. Annual Temperature Trends

## 5.2.1. Maximum Temperature Trends

| Province | Sen Slope (°C/decade) | 95% CI Lower | 95% CI Upper | FDR p |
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

All nine provinces exhibit positive and FDR-significant maximum-temperature trends.

Kilis has the highest estimated warming rate (+0.463 °C/decade), followed closely by Şırnak (+0.461 °C/decade).

Adıyaman has the lowest estimated rate (+0.351 °C/decade).

All reported confidence intervals remain above zero.

## 5.2.2. Minimum Temperature Trends

| Province | Sen Slope (°C/decade) | 95% CI Lower | 95% CI Upper | FDR p |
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

Minimum-temperature trends are also positive and FDR-significant across all nine provinces.

Kilis exhibits the highest minimum-temperature trend (+0.418 °C/decade), while Adıyaman exhibits the lowest (+0.328 °C/decade).

![Figure 3. Temperature trends and confidence intervals](results/figures/Figure_03_Temperature_Trends_CI.png)

**Figure 3.** Sen's slope estimates and 95% confidence intervals for maximum and minimum temperature trends. All reported confidence intervals are positive.

## 5.2.3. Daytime–Nighttime Warming Comparison

| Province | Tmax Trend | Tmin Trend | Tmax - Tmin | Stronger Estimated Trend |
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

Maximum-temperature trends exceed minimum-temperature trends in seven provinces.

The largest difference is observed in Mardin (+0.108 °C/decade), followed by Şırnak (+0.105 °C/decade).

In Şanlıurfa and Siirt, minimum-temperature trends are slightly larger.

These values describe differences between estimated Sen slopes; they do not constitute a separate significance test of daytime–nighttime warming asymmetry.

![Figure 4. Daytime and nighttime warming asymmetry](results/figures/Figure_04_Warming_Asymmetry.png)

**Figure 4.** Comparison of maximum- and minimum-temperature Sen slopes across the nine provinces.

---

# 5.3. Stage 10: Province-Level Partial Correlation Analysis

The Stage 10 workbook contains 108 partial-correlation estimates.

The analysis includes:

- 9 provinces.
- 4 meteorological variables.
- 3 atmospheric indices.

Each partial correlation controls for the other two atmospheric indices.

## 5.3.1. Regional Summary

| Climate Variable | Index | Mean Partial r | FDR-Significant Provinces |
|---|---|---:|---:|
| T2M anomaly | NAO | -0.1203 | 9/9 |
| T2M anomaly | ONI | -0.1317 | 9/9 |
| T2M anomaly | AO | -0.1059 | 9/9 |
| T2M_MAX anomaly | NAO | -0.1028 | 7/9 |
| T2M_MAX anomaly | ONI | -0.1624 | 9/9 |
| T2M_MAX anomaly | AO | -0.0559 | 1/9 |
| T2M_MIN anomaly | NAO | -0.0417 | 0/9 |
| T2M_MIN anomaly | ONI | -0.0626 | 0/9 |
| T2M_MIN anomaly | AO | -0.1130 | 6/9 |
| Precipitation anomaly | NAO | +0.0367 | 0/9 |
| Precipitation anomaly | ONI | +0.1466 | 7/9 |
| Precipitation anomaly | AO | -0.0873 | 2/9 |

### Interpretation

Mean-temperature anomalies exhibit significant partial correlations with NAO, ONI and AO in all nine provinces.

ONI has the largest absolute regional mean partial correlation for mean temperature (-0.1317).

For maximum-temperature anomalies, ONI is significant in all nine provinces, whereas NAO is significant in seven provinces and AO in only one.

For minimum-temperature anomalies, AO is significant in six provinces. NAO and ONI do not exhibit FDR-significant partial correlations in any province.

For precipitation anomalies, ONI is the most spatially consistent index, with significant partial correlations in seven provinces.

These findings demonstrate that the statistical association of atmospheric circulation indices differs between temperature and precipitation variables.

## 5.3.2. Mean Temperature Anomaly: All Provinces

| Province | NAO Partial r | ONI Partial r | AO Partial r |
|---|---:|---:|---:|
| Adıyaman | -0.092 | -0.104 | -0.149 |
| Batman | -0.116 | -0.144 | -0.111 |
| Diyarbakır | -0.108 | -0.135 | -0.110 |
| Gaziantep | -0.128 | -0.111 | -0.090 |
| Kilis | -0.126 | -0.107 | -0.090 |
| Mardin | -0.129 | -0.142 | -0.106 |
| Şanlıurfa | -0.128 | -0.140 | -0.098 |
| Siirt | -0.114 | -0.143 | -0.110 |
| Şırnak | -0.142 | -0.161 | -0.090 |

All 27 partial correlations are FDR-significant.

Şırnak exhibits the strongest negative partial association with ONI (-0.161), while Adıyaman exhibits the strongest negative partial association with AO (-0.149).

## 5.3.3. Maximum Temperature Anomaly: All Provinces

| Province | NAO Partial r | ONI Partial r | AO Partial r |
|---|---:|---:|---:|
| Adıyaman | -0.086 | -0.134 | -0.108 |
| Batman | -0.099 | -0.176 | -0.068 |
| Diyarbakır | -0.093 | -0.197 | -0.055 |
| Gaziantep | -0.113 | -0.111 | -0.032 |
| Kilis | -0.147 | -0.112 | -0.005 |
| Mardin | -0.095 | -0.192 | -0.068 |
| Şanlıurfa | -0.112 | -0.153 | -0.037 |
| Siirt | -0.086 | -0.196 | -0.074 |
| Şırnak | -0.095 | -0.191 | -0.056 |

ONI exhibits the strongest negative partial correlation with maximum-temperature anomalies in several provinces.

The largest absolute coefficient is observed in Diyarbakır (-0.197), followed by Siirt (-0.196), Mardin (-0.192) and Şırnak (-0.191).

## 5.3.4. Minimum Temperature Anomaly: All Provinces

| Province | NAO Partial r | ONI Partial r | AO Partial r |
|---|---:|---:|---:|
| Adıyaman | -0.011 | -0.086 | -0.142 |
| Batman | -0.043 | -0.070 | -0.120 |
| Diyarbakır | -0.021 | -0.069 | -0.128 |
| Gaziantep | -0.051 | -0.031 | -0.115 |
| Kilis | -0.067 | -0.016 | -0.091 |
| Mardin | -0.031 | -0.082 | -0.124 |
| Şanlıurfa | -0.053 | -0.052 | -0.084 |
| Siirt | -0.027 | -0.078 | -0.122 |
| Şırnak | -0.072 | -0.080 | -0.091 |

AO exhibits the most spatially consistent partial relationship with minimum-temperature anomalies.

Six provinces have FDR-significant AO partial correlations.

NAO and ONI do not exhibit FDR-significant partial correlations for this variable.

## 5.3.5. Precipitation Anomaly: All Provinces

| Province | NAO Partial r | ONI Partial r | AO Partial r |
|---|---:|---:|---:|
| Adıyaman | +0.034 | +0.136 | -0.056 |
| Batman | +0.025 | +0.164 | -0.080 |
| Diyarbakır | +0.022 | +0.184 | -0.063 |
| Gaziantep | +0.033 | +0.093 | -0.123 |
| Kilis | +0.050 | +0.077 | -0.159 |
| Mardin | +0.043 | +0.200 | -0.074 |
| Şanlıurfa | +0.045 | +0.151 | -0.078 |
| Siirt | +0.032 | +0.160 | -0.073 |
| Şırnak | +0.047 | +0.156 | -0.079 |

ONI exhibits positive partial correlations with precipitation anomalies in all nine provinces.

Seven of these correlations are FDR-significant.

Mardin has the strongest positive ONI partial correlation (+0.200), followed by Diyarbakır (+0.184) and Batman (+0.164).

NAO does not exhibit FDR-significant precipitation partial correlations in any province.

AO is significant in two provinces.

![Figure 5. Partial correlation heatmaps](results/figures/Figure_01_Partial_Correlation_Heatmaps.png)

**Figure 5.** Province-level partial correlation structure between NAO, ONI and AO and the four meteorological anomaly variables. The heatmap illustrates the differences between temperature and precipitation relationships.

---

# 5.4. Stage 11: Temporal Stability of Teleconnection Relationships

The temporal stability analysis compares P1 (1981–2002) and P2 (2003–2025).

The analysis contains 108 correlation comparisons and 108 regression-slope comparisons.

## 5.4.1. Mean Temperature Anomaly–ONI Relationship

| Province | r P1 | r P2 | Δr | FDR p | Result |
|---|---:|---:|---:|---:|---|
| Adıyaman | -0.212 | +0.034 | +0.246 | 0.0136 | Sign reversal |
| Batman | -0.268 | +0.000 | +0.269 | 0.0065 | Sign reversal |
| Diyarbakır | -0.261 | +0.017 | +0.278 | 0.0065 | Sign reversal |
| Gaziantep | -0.251 | +0.045 | +0.295 | 0.0065 | Sign reversal |
| Kilis | -0.255 | +0.060 | +0.315 | 0.0057 | Sign reversal |
| Mardin | -0.266 | +0.004 | +0.270 | 0.0065 | Sign reversal |
| Şanlıurfa | -0.269 | +0.009 | +0.278 | 0.0065 | Sign reversal |
| Siirt | -0.256 | -0.012 | +0.244 | 0.0136 | Weakened |
| Şırnak | -0.265 | -0.045 | +0.221 | 0.0261 | Weakened |

### Interpretation

All nine provinces exhibit FDR-significant changes in the mean-temperature anomaly–ONI correlation.

The relationship is negative during P1 across all nine provinces.

During P2, the relationship becomes close to zero or slightly positive in seven provinces.

The correlation remains weakly negative in Siirt and Şırnak.

The largest correlation change is observed in Kilis (+0.315), followed by Gaziantep (+0.295).

This represents one of the clearest temporal stability findings in the research.

Importantly, the change in correlation does not establish a causal change in the physical ENSO mechanism.

## 5.4.2. Precipitation Anomaly–NAO Relationship

| Province | r P1 | r P2 | Δr | FDR p | Result |
|---|---:|---:|---:|---:|---|
| Adıyaman | -0.195 | +0.139 | +0.334 | 0.0013 | Sign reversal |
| Batman | -0.131 | +0.078 | +0.209 | 0.0275 | Sign reversal |
| Diyarbakır | -0.148 | +0.100 | +0.248 | 0.0178 | Sign reversal |
| Gaziantep | -0.219 | +0.086 | +0.304 | 0.0034 | Sign reversal |
| Kilis | -0.202 | +0.071 | +0.273 | 0.0098 | Sign reversal |
| Mardin | -0.126 | +0.112 | +0.237 | 0.0194 | Sign reversal |
| Şanlıurfa | -0.210 | +0.135 | +0.345 | 0.0013 | Sign reversal |
| Siirt | -0.099 | +0.078 | +0.177 | 0.0580 | Not FDR-significant |
| Şırnak | -0.089 | +0.096 | +0.185 | 0.0482 | Sign reversal |

### Interpretation

The NAO–precipitation correlation changes from negative during P1 to positive during P2 in all nine provinces.

Eight provinces exhibit FDR-significant between-period changes.

Siirt has a positive correlation shift, but its adjusted p-value (0.0580) does not meet the 0.05 threshold.

The largest correlation change is observed in Şanlıurfa (+0.345), followed by Adıyaman (+0.334) and Gaziantep (+0.304).

These findings demonstrate a widespread temporal change in the statistical relationship between NAO and precipitation anomalies.

## 5.4.3. Precipitation Anomaly–AO Relationship

| Province | r P1 | r P2 | Δr | FDR p |
|---|---:|---:|---:|---:|
| Adıyaman | -0.176 | +0.032 | +0.209 | 0.0275 |
| Batman | -0.179 | -0.011 | +0.168 | 0.0631 |
| Diyarbakır | -0.158 | +0.008 | +0.166 | 0.0650 |
| Gaziantep | -0.275 | -0.017 | +0.257 | 0.0121 |
| Kilis | -0.279 | -0.069 | +0.210 | 0.0275 |
| Mardin | -0.193 | +0.040 | +0.233 | 0.0194 |
| Şanlıurfa | -0.221 | +0.017 | +0.238 | 0.0194 |
| Siirt | -0.166 | -0.002 | +0.164 | 0.0651 |
| Şırnak | -0.188 | +0.024 | +0.212 | 0.0275 |

Six provinces exhibit FDR-significant changes.

The largest change is observed in Gaziantep (+0.257).

Batman, Diyarbakır and Siirt do not meet the FDR significance threshold.

## 5.4.4. Regional Temporal Stability Summary

| Variable | Index | Mean r P1 | Mean r P2 | Mean Δr | Provinces with significant changes |
|---|---|---:|---:|---:|---:|
| T2M anomaly | NAO | -0.215 | -0.200 | +0.015 | 0/9 |
| T2M anomaly | ONI | -0.256 | +0.013 | +0.268 | 9/9 |
| T2M anomaly | AO | -0.197 | -0.230 | -0.033 | 0/9 |
| T2M_MAX anomaly | NAO | -0.163 | -0.146 | +0.017 | 0/9 |
| T2M_MAX anomaly | ONI | -0.204 | -0.118 | +0.086 | 0/9 |
| T2M_MAX anomaly | AO | -0.078 | -0.187 | -0.110 | 0/9 |
| T2M_MIN anomaly | NAO | -0.104 | -0.139 | -0.035 | 0/9 |
| T2M_MIN anomaly | ONI | -0.121 | +0.019 | +0.140 | 0/9 |
| T2M_MIN anomaly | AO | -0.189 | -0.145 | +0.044 | 0/9 |
| Precipitation anomaly | NAO | -0.158 | +0.099 | +0.257 | 8/9 |
| Precipitation anomaly | ONI | +0.069 | +0.229 | +0.160 | 4/9 |
| Precipitation anomaly | AO | -0.204 | +0.002 | +0.206 | 6/9 |

The most spatially consistent temporal changes occur in mean-temperature anomaly–ONI and precipitation anomaly–NAO relationships.

Maximum- and minimum-temperature correlation comparisons do not exhibit FDR-significant changes in the supplied results.

![Figure 6. Significant correlation shifts](results/figures/Figure_02_Significant_Correlation_Shifts.png)

**Figure 6.** Spatial distribution of statistically significant correlation changes between P1 and P2.

![Figure 7. Province-level shift counts](results/figures/Figure_03_Shift_Counts_by_Province.png)

**Figure 7.** Number of significant temporal correlation shifts across the nine provinces.

---

# 5.5. Regression-Slope Stability

The Stage 11 regression-slope analysis contains 108 province-level comparisons.

The principal regional results are:

| Climate Variable | Index | Provinces with FDR-Significant Slope Changes |
|---|---|---:|
| T2M anomaly | NAO | 0/9 |
| T2M anomaly | ONI | 9/9 |
| T2M anomaly | AO | 0/9 |
| T2M_MAX anomaly | NAO | 0/9 |
| T2M_MAX anomaly | ONI | 0/9 |
| T2M_MAX anomaly | AO | 0/9 |
| T2M_MIN anomaly | NAO | 0/9 |
| T2M_MIN anomaly | ONI | 0/9 |
| T2M_MIN anomaly | AO | 0/9 |
| Precipitation anomaly | NAO | 2/9 |
| Precipitation anomaly | ONI | 5/9 |
| Precipitation anomaly | AO | 0/9 |

### Interpretation

The most consistent regression-slope changes occur for mean-temperature anomalies and ONI.

All nine provinces exhibit FDR-significant changes in the corresponding regression coefficients.

For precipitation anomalies, ONI exhibits significant slope changes in five provinces, whereas NAO exhibits significant changes in two provinces.

No FDR-significant slope changes are identified for maximum- or minimum-temperature anomalies.

These findings reinforce the importance of distinguishing changes in correlation coefficients from changes in regression slopes.

![Figure 8. Significant regression slope shifts](results/figures/Figure_10_Significant_Slope_Shifts.png)

**Figure 8.** Number and distribution of FDR-significant regression-slope changes across the nine provinces.

---

# 5.6. Stage 12: Atmospheric Phase Composite Analysis

The Stage 12 workbook contains:

- 486 province-level composite records.
- 54 regional composite records.
- 135 province-level contrast tests.
- 27 pooled winter DJF composite records.

The phase comparisons include five principal climate variables.

## 5.6.1. ENSO Regional Phase Composites

| Phase | T2M anomaly (°C) | Tmax anomaly (°C) | Tmin anomaly (°C) | Precipitation anomaly (mm/day) | Precipitation percentage anomaly |
|---|---:|---:|---:|---:|---:|
| El Niño | -0.310 | -0.462 | -0.185 | +0.217 | +15.451% |
| Neutral | -0.042 | -0.027 | -0.085 | -0.016 | -1.025% |
| La Niña | +0.391 | +0.515 | +0.344 | -0.189 | -13.666% |

### Interpretation

The regional ENSO composites show contrasting temperature and precipitation anomaly patterns.

El Niño is associated with a mean temperature anomaly of -0.310 °C and a precipitation anomaly of +0.217 mm/day.

La Niña is associated with a positive mean temperature anomaly of +0.391 °C and a negative precipitation anomaly of -0.189 mm/day.

The difference between El Niño and La Niña mean-temperature anomalies is approximately -0.701 °C.

The corresponding precipitation anomaly difference is approximately +0.406 mm/day.

These results indicate a clear contrast between the two ENSO phases in the supplied regional composites.

## 5.6.2. NAO Regional Phase Composites

| Phase | T2M anomaly (°C) | Tmax anomaly (°C) | Tmin anomaly (°C) | Precipitation anomaly (mm/day) |
|---|---:|---:|---:|---:|
| NAO Positive | -0.335 | -0.256 | -0.320 | -0.023 |
| NAO Neutral | -0.158 | -0.197 | -0.222 | +0.029 |
| NAO Negative | +0.605 | +0.557 | +0.666 | -0.008 |

### Interpretation

The NAO composites indicate that negative NAO conditions are associated with positive regional temperature anomalies.

The regional mean-temperature anomaly during the negative NAO phase is +0.605 °C.

During the positive NAO phase, the corresponding value is -0.335 °C.

The phase difference is approximately -0.940 °C for the positive-minus-negative contrast.

The regional precipitation anomaly differences are comparatively small.

Therefore, the supplied NAO composites show a more pronounced temperature contrast than absolute precipitation anomaly contrast.

## 5.6.3. AO Regional Phase Composites

| Phase | T2M anomaly (°C) | Tmax anomaly (°C) | Tmin anomaly (°C) | Precipitation anomaly (mm/day) |
|---|---:|---:|---:|---:|
| AO Positive | -0.424 | -0.318 | -0.622 | -0.115 |
| AO Neutral | +0.113 | +0.046 | +0.244 | +0.014 |
| AO Negative | +0.298 | +0.293 | +0.293 | +0.111 |

### Interpretation

Positive AO conditions exhibit negative temperature and precipitation anomalies in the regional composites.

The mean temperature anomaly is -0.424 °C during positive AO conditions and +0.298 °C during negative AO conditions.

The positive-minus-negative mean-temperature contrast is approximately -0.722 °C.

The minimum-temperature contrast is particularly pronounced, with a difference of approximately -0.915 °C.

The precipitation percentage anomaly contrast is also substantial.

These results suggest that AO phase contrasts are especially relevant for regional temperature anomalies and relative precipitation variability.

---

# 5.7. Province-Level ENSO Comparison: El Niño minus La Niña

The following table reports the province-level mean differences from the Stage 12 contrast tests.

| Province | T2M difference (°C) | Tmax difference (°C) | Tmin difference (°C) | Precipitation difference (mm/day) | Precipitation percentage difference |
|---|---:|---:|---:|---:|---:|
| Adıyaman | -0.640 | -0.933 | -0.660 | +0.407 | +39.407 |
| Batman | -0.758 | -0.991 | -0.623 | +0.439 | +26.824 |
| Diyarbakır | -0.754 | -1.213 | -0.660 | +0.516 | +34.301 |
| Gaziantep | -0.613 | -0.696 | -0.246 | +0.337 | +33.277 |
| Kilis | -0.556 | -0.744 | -0.196 | +0.295 | +23.061 |
| Mardin | -0.758 | -1.152 | -0.636 | +0.480 | +35.625 |
| Şanlıurfa | -0.754 | -0.918 | -0.468 | +0.415 | +35.865 |
| Siirt | -0.715 | -1.071 | -0.660 | +0.403 | +18.917 |
| Şırnak | -0.763 | -1.070 | -0.611 | +0.361 | +14.776 |

### Interpretation

All nine provinces exhibit negative mean-temperature differences in the El Niño-minus-La Niña contrast.

The largest negative mean-temperature difference is observed in Şırnak (-0.763 °C), followed by Batman and Mardin (-0.758 °C).

The maximum-temperature contrast is particularly pronounced in Diyarbakır (-1.213 °C), Mardin (-1.152 °C), Siirt (-1.071 °C) and Şırnak (-1.070 °C).

All nine provinces exhibit positive precipitation anomaly differences.

Diyarbakır has the largest precipitation anomaly contrast (+0.516 mm/day), followed by Mardin (+0.480 mm/day) and Batman (+0.439 mm/day).

These values indicate that the ENSO phase contrast is not identical among provinces, even though the direction of the regional response is broadly consistent.

![Figure 9. ENSO phase composites by province](results/figures/Figure_04_ENSO_Province_Phase_Composites.png)

**Figure 9.** Province-level temperature and precipitation anomaly composites under El Niño, neutral and La Niña conditions.

---

# 5.8. Province-Level NAO Comparison: Positive minus Negative

| Province | T2M difference (°C) | Tmax difference (°C) | Tmin difference (°C) | Precipitation difference (mm/day) | Precipitation percentage difference |
|---|---:|---:|---:|---:|---:|
| Adıyaman | -1.054 | -0.941 | -0.992 | +0.002 | +1.998 |
| Batman | -0.940 | -0.795 | -1.122 | -0.031 | +5.402 |
| Diyarbakır | -0.928 | -0.740 | -1.039 | -0.045 | +4.417 |
| Gaziantep | -0.934 | -0.810 | -0.960 | -0.064 | +7.704 |
| Kilis | -0.862 | -0.976 | -0.867 | -0.070 | +7.871 |
| Mardin | -0.959 | -0.776 | -0.985 | +0.011 | +6.010 |
| Şanlıurfa | -0.930 | -0.777 | -0.783 | +0.019 | +10.652 |
| Siirt | -0.916 | -0.754 | -0.999 | +0.007 | +6.908 |
| Şırnak | -0.937 | -0.751 | -1.127 | +0.038 | +2.354 |

### Interpretation

The positive-minus-negative NAO contrast is negative for mean, maximum and minimum temperature anomalies in all nine provinces.

This indicates lower composite temperature anomalies during positive NAO phases relative to negative NAO phases in the supplied contrast results.

The largest mean-temperature difference is observed in Adıyaman (-1.054 °C).

The strongest minimum-temperature difference is observed in Şırnak (-1.127 °C), followed by Batman (-1.122 °C).

The precipitation anomaly differences are much smaller and vary in sign.

The province-level results therefore indicate a stronger and more spatially consistent NAO phase contrast for temperature than for absolute precipitation anomalies.

![Figure 10. NAO phase composites by province](results/figures/Figure_04_NAO_Province_Phase_Composites.png)

**Figure 10.** Province-level temperature and precipitation anomaly composites under positive, neutral and negative NAO phases.

---

# 5.9. Province-Level AO Comparison: Positive minus Negative

| Province | T2M difference (°C) | Tmax difference (°C) | Tmin difference (°C) | Precipitation difference (mm/day) | Precipitation percentage difference |
|---|---:|---:|---:|---:|---:|
| Adıyaman | -0.949 | -0.916 | -1.160 | -0.187 | -23.061 |
| Batman | -0.761 | -0.665 | -1.156 | -0.232 | -20.403 |
| Diyarbakır | -0.731 | -0.581 | -0.989 | -0.222 | -23.154 |
| Gaziantep | -0.633 | -0.535 | -0.790 | -0.289 | -24.584 |
| Kilis | -0.606 | -0.496 | -0.619 | -0.341 | -24.694 |
| Mardin | -0.733 | -0.575 | -0.882 | -0.205 | -20.538 |
| Şanlıurfa | -0.663 | -0.509 | -0.576 | -0.197 | -36.680 |
| Siirt | -0.746 | -0.662 | -1.140 | -0.186 | -21.069 |
| Şırnak | -0.677 | -0.556 | -0.928 | -0.177 | -25.891 |

### Interpretation

The AO positive-minus-negative contrast is negative for all temperature indicators in all nine provinces.

The largest mean-temperature difference is observed in Adıyaman (-0.949 °C).

The largest minimum-temperature difference is also observed in Adıyaman (-1.160 °C), closely followed by Batman (-1.156 °C).

All nine provinces exhibit negative precipitation percentage anomaly contrasts.

The strongest relative precipitation contrast is observed in Şanlıurfa (-36.680 percentage points).

These results indicate that AO phase differences are spatially consistent for temperature and precipitation percentage anomalies.

![Figure 11. AO phase composites by province](results/figures/Figure_04_AO_Province_Phase_Composites.png)

**Figure 11.** Province-level temperature and precipitation anomaly composites under positive, neutral and negative AO phases.

---

# 5.10. Regional Comparison of Atmospheric Phase Contrasts

The following table summarizes the average differences across the nine provinces and the number of provinces with FDR-significant contrasts.

| Contrast | Variable | Mean Difference | Mean Cohen's d | Significant Provinces |
|---|---|---:|---:|---:|
| AO Positive - Negative | T2M anomaly | -0.722 | -0.442 | 9/9 |
| AO Positive - Negative | Tmax anomaly | -0.611 | -0.271 | 8/9 |
| AO Positive - Negative | Tmin anomaly | -0.915 | -0.324 | 9/9 |
| AO Positive - Negative | Precipitation anomaly | -0.226 | -0.253 | 2/9 |
| AO Positive - Negative | Precipitation percentage anomaly | -24.453 | -0.323 | 9/9 |
| El Niño - La Niña | T2M anomaly | -0.701 | -0.407 | 9/9 |
| El Niño - La Niña | Tmax anomaly | -0.976 | -0.439 | 9/9 |
| El Niño - La Niña | Tmin anomaly | -0.529 | -0.184 | 0/9 |
| El Niño - La Niña | Precipitation anomaly | +0.406 | +0.426 | 9/9 |
| El Niño - La Niña | Precipitation percentage anomaly | +29.117 | +0.344 | 7/9 |
| NAO Positive - Negative | T2M anomaly | -0.940 | -0.585 | 9/9 |
| NAO Positive - Negative | Tmax anomaly | -0.813 | -0.386 | 9/9 |
| NAO Positive - Negative | Tmin anomaly | -0.986 | -0.374 | 9/9 |
| NAO Positive - Negative | Precipitation anomaly | -0.015 | -0.015 | 0/9 |
| NAO Positive - Negative | Precipitation percentage anomaly | +5.924 | +0.062 | 0/9 |

### Comparative Interpretation

The ENSO comparison demonstrates consistent differences between El Niño and La Niña phases for mean temperature, maximum temperature and precipitation anomalies.

All nine provinces exhibit FDR-significant mean-temperature, maximum-temperature and absolute precipitation anomaly contrasts.

However, the minimum-temperature ENSO contrast is not FDR-significant in any province.

The NAO comparison demonstrates particularly consistent temperature differences.

All nine provinces exhibit significant mean, maximum and minimum temperature contrasts.

In contrast, neither absolute precipitation anomalies nor precipitation percentage anomalies show significant NAO contrasts after FDR correction.

The AO comparison demonstrates consistent temperature contrasts and significant precipitation percentage contrasts.

All nine provinces exhibit significant differences in mean temperature, minimum temperature and precipitation percentage anomalies.

However, absolute precipitation anomaly contrasts are significant in only two provinces.

These results indicate that the statistical characteristics of atmospheric phase responses depend on the selected climate variable and teleconnection regime.

![Figure 12. Phase contrast significance counts](results/figures/Figure_07_Phase_Contrast_Significance_Counts.png)

**Figure 12.** Number of provinces with FDR-significant atmospheric phase contrasts for each meteorological variable.

![Figure 13. Cohen's d comparison](results/figures/Figure_08_Province_Contrast_Cohens_d.png)

**Figure 13.** Province-level standardized effect sizes for ENSO, NAO and AO phase contrasts.

---

# 5.11. Winter DJF Regional Composites

The winter analysis covers December, January and February.

The supplied winter composites are pooled regional results and should not be interpreted as nine separate province-specific estimates.

## ENSO Winter Composites

| Phase | n | T2M anomaly (°C) | Precipitation anomaly (mm/day) | Precipitation percentage anomaly |
|---|---:|---:|---:|---:|
| El Niño | 387 | -0.304 | +0.298 | +14.959 |
| Neutral | 396 | -0.143 | -0.050 | -2.384 |
| La Niña | 432 | +0.403 | -0.220 | -11.215 |

The winter composites indicate colder and wetter regional anomalies during El Niño relative to La Niña.

## NAO Winter Composites

| Phase | n | T2M anomaly (°C) | Precipitation anomaly (mm/day) | Precipitation percentage anomaly |
|---|---:|---:|---:|---:|
| Positive | 603 | -0.184 | -0.113 | -5.238 |
| Neutral | 414 | -0.119 | +0.039 | +1.526 |
| Negative | 198 | +0.809 | +0.261 | +12.762 |

The negative NAO phase exhibits the highest winter mean-temperature anomaly and precipitation anomaly among the three NAO categories.

## AO Winter Composites

| Phase | n | T2M anomaly (°C) | Precipitation anomaly (mm/day) | Precipitation percentage anomaly |
|---|---:|---:|---:|---:|
| Positive | 432 | -1.023 | -0.318 | -15.500 |
| Neutral | 360 | +0.658 | +0.127 | +6.304 |
| Negative | 423 | +0.485 | +0.217 | +10.464 |

The positive AO phase exhibits the strongest negative winter temperature and precipitation anomalies in the pooled regional results.

The positive AO mean-temperature anomaly is -1.023 °C, while the corresponding precipitation anomaly is -0.318 mm/day.

![Figure 14. Winter DJF regional composites](results/figures/Figure_09_Winter_DJF_Regional_Composites.png)

**Figure 14.** Pooled regional winter temperature and precipitation anomalies under ENSO, NAO and AO phases.

---

# 6. Integrated Discussion

The combined results demonstrate that atmospheric teleconnection relationships across Southeastern Türkiye are not uniform across climate variables, provinces or analysis periods.

## 6.1. Regional Warming Signal

All nine provinces exhibit positive and FDR-significant trends in maximum and minimum temperature.

The maximum-temperature trends range from +0.351 to +0.463 °C per decade.

The minimum-temperature trends range from +0.328 to +0.418 °C per decade.

The results indicate that warming is spatially widespread in the supplied annual trend estimates.

The relative difference between maximum- and minimum-temperature trends varies among provinces.

Seven provinces exhibit stronger estimated maximum-temperature trends, whereas Şanlıurfa and Siirt exhibit slightly stronger minimum-temperature trends.

## 6.2. Variable-Specific Teleconnection Relationships

The partial-correlation analysis identifies different patterns for mean, maximum and minimum temperature anomalies.

Mean-temperature anomalies show significant partial relationships with NAO, ONI and AO in all nine provinces.

Maximum-temperature anomalies show the strongest regional consistency for ONI.

Minimum-temperature anomalies exhibit a different pattern, with AO significant in six provinces.

These findings demonstrate why the use of a single temperature indicator may not adequately represent regional teleconnection relationships.

## 6.3. Precipitation and ENSO

ONI exhibits positive partial correlations with precipitation anomalies in all nine provinces, with seven remaining significant after FDR correction.

This pattern is consistent with the El Niño–La Niña composite contrast, where El Niño has higher precipitation anomalies than La Niña across the provinces.

The results provide evidence of a regional statistical association between ENSO variability and precipitation anomalies.

They do not, however, demonstrate a direct causal mechanism.

## 6.4. Temporal Non-Stationarity

The temporal stability analysis identifies particularly strong changes in:

- Mean-temperature anomaly–ONI relationships.
- Precipitation anomaly–NAO relationships.
- Selected precipitation anomaly–AO relationships.

Mean-temperature anomaly–ONI correlations change significantly in all nine provinces.

Precipitation anomaly–NAO correlations change significantly in eight provinces.

This indicates that relationships identified in one part of the study period should not automatically be assumed to remain constant throughout the entire 1981–2025 period.

## 6.5. Atmospheric Phase Differences

ENSO, NAO and AO composites reveal different regional climate anomaly patterns.

The ENSO contrast is characterized by lower temperature anomalies and higher precipitation anomalies during El Niño relative to La Niña.

The NAO contrast is especially consistent for temperature indicators.

The AO contrast exhibits substantial differences in minimum temperature and precipitation percentage anomalies.

The findings demonstrate that the atmospheric indices should not be treated as interchangeable indicators of regional hydroclimatic variability.

---

# 7. Main Scientific Findings

The principal findings are summarized below.

1. All nine provinces exhibit statistically significant positive maximum-temperature trends.
2. All nine provinces exhibit statistically significant positive minimum-temperature trends.
3. Maximum-temperature Sen slopes range from +0.351 to +0.463 °C per decade.
4. Minimum-temperature Sen slopes range from +0.328 to +0.418 °C per decade.
5. Mean-temperature anomalies exhibit significant partial correlations with NAO, ONI and AO in all nine provinces.
6. ONI exhibits FDR-significant partial relationships with maximum-temperature anomalies in all nine provinces.
7. AO exhibits significant partial relationships with minimum-temperature anomalies in six provinces.
8. ONI exhibits significant partial relationships with precipitation anomalies in seven provinces.
9. Mean-temperature anomaly–ONI correlations change significantly between P1 and P2 in all nine provinces.
10. Precipitation anomaly–NAO correlations change significantly in eight provinces.
11. Mean-temperature anomaly–ONI regression slopes change significantly in all nine provinces.
12. El Niño–La Niña contrasts are significant for mean temperature, maximum temperature and precipitation anomalies in all nine provinces.
13. NAO positive–negative contrasts are significant for all three temperature anomaly variables in all nine provinces.
14. AO positive–negative contrasts are significant for mean temperature, minimum temperature and precipitation percentage anomalies in all nine provinces.
15. Winter DJF composites identify distinct temperature and precipitation anomaly patterns among ENSO, NAO and AO phases.

---

# 8. Limitations

Several limitations should be considered when interpreting the findings.

1. Statistical correlations and partial correlations do not establish causality.
2. ONI is a three-month running-mean index; overlapping observations may affect statistical independence.
3. Temporal stability tests compare two predefined periods and do not identify the exact timing of a possible structural break.
4. The supplied results do not establish the physical atmospheric mechanisms responsible for the observed relationships.
5. NASA POWER gridded meteorological data should not automatically be interpreted as equivalent to direct station observations.
6. The winter DJF composites are pooled regional results rather than separate province-level winter estimates.
7. The trend comparisons between maximum and minimum temperature are descriptive unless a dedicated test of their difference is conducted.
8. Serial correlation and multiple testing should be considered when interpreting statistical significance.
9. Phase composites describe conditional mean differences and should not be interpreted as deterministic outcomes for individual winters.

---

# 9. Conclusion

This study provides a province-level assessment of atmospheric teleconnections and regional hydroclimatic variability across nine provinces in Southeastern Türkiye during 1981–2025.

The results identify a spatially widespread warming signal in both maximum and minimum temperatures.

The partial-correlation analysis demonstrates that NAO, ONI and AO exhibit different statistical relationships with mean, maximum and minimum temperature anomalies.

ONI has the most spatially consistent partial relationship with precipitation anomalies.

The temporal stability analysis identifies significant changes in mean-temperature anomaly–ONI relationships across all nine provinces and in precipitation anomaly–NAO relationships across eight provinces.

Atmospheric phase composites further demonstrate that El Niño, La Niña, positive and negative NAO, and positive and negative AO conditions are associated with different regional temperature and precipitation anomaly patterns.

The principal contribution of this research is its integrated province-level evaluation of partial teleconnection relationships, temporal stability and atmospheric phase contrasts.

By combining these analytical dimensions, the study demonstrates that regional atmospheric teleconnection relationships are variable-specific, spatially heterogeneous and potentially non-stationary.

Further research using independent station observations, seasonal circulation diagnostics and physically based atmospheric analyses would help clarify the mechanisms underlying these statistical relationships.

---

# 10. Figures

All figures are stored in:

`results/figures/`

The following figures are included in this repository.

| Figure | File | Description |
|---|---|---|
| 1 | Figure_01_Overall_Means.png | Regional descriptive statistics |
| 2 | Figure_02_Precipitation_CV.png | Precipitation variability |
| 3 | Figure_03_Temperature_Trends_CI.png | Temperature trends and confidence intervals |
| 4 | Figure_04_Warming_Asymmetry.png | Maximum and minimum temperature trend comparison |
| 5 | Figure_01_Partial_Correlation_Heatmaps.png | Province-level partial correlation heatmaps |
| 6 | Figure_02_Significant_Correlation_Shifts.png | Significant temporal correlation changes |
| 7 | Figure_03_Shift_Counts_by_Province.png | Province-level temporal shift counts |
| 8 | Figure_04_ENSO_Province_Phase_Composites.png | ENSO phase composites |
| 9 | Figure_04_NAO_Province_Phase_Composites.png | NAO phase composites |
| 10 | Figure_04_AO_Province_Phase_Composites.png | AO phase composites |
| 11 | Figure_07_Phase_Contrast_Significance_Counts.png | FDR-significant phase contrast counts |
| 12 | Figure_08_Province_Contrast_Cohens_d.png | Province-level Cohen's d |
| 13 | Figure_09_Winter_DJF_Regional_Composites.png | Winter regional composites |
| 14 | Figure_10_Significant_Slope_Shifts.png | Regression-slope stability |

---

# 11. Repository Structure

```text
Atmospheric-Teleconnections-and-Regional-Hydroclimatic-Variability/
│
├── README.md
│
├── results/
│   └── figures/
│       ├── Figure_01_Overall_Means.png
│       ├── Figure_02_Precipitation_CV.png
│       ├── Figure_03_Temperature_Trends_CI.png
│       ├── Figure_04_Warming_Asymmetry.png
│       ├── Figure_01_Partial_Correlation_Heatmaps.png
│       ├── Figure_02_Significant_Correlation_Shifts.png
│       ├── Figure_03_Shift_Counts_by_Province.png
│       ├── Figure_04_ENSO_Province_Phase_Composites.png
│       ├── Figure_04_NAO_Province_Phase_Composites.png
│       ├── Figure_04_AO_Province_Phase_Composites.png
│       ├── Figure_07_Phase_Contrast_Significance_Counts.png
│       ├── Figure_08_Province_Contrast_Cohens_d.png
│       ├── Figure_09_Winter_DJF_Regional_Composites.png
│       └── Figure_10_Significant_Slope_Shifts.png
│
├── data/
│   ├── Stage10_Partial_Correlations_1981_2025.xlsx
│   ├── Stage11_Temporal_Stability_1981_2025.xlsx
│   └── Stage12_Phase_Composites_1981_2025.xlsx
│
└── scripts/
    ├── data_processing.R
    ├── partial_correlation.R
    ├── temporal_stability.R
    ├── phase_composites.R
    └── figure_generation.R
    12. Data Availability and Reproducibility
The principal result workbooks used in this research are:
- Stage10_Partial_Correlations_1981_2025.xlsx
- Stage11_Temporal_Stability_1981_2025.xlsx
- Stage12_Phase_Composites_1981_2025.xlsx
The earlier descriptive statistics and annual temperature trend summaries are also used in the regional assessment.

For full reproducibility, the repository should retain:
- Original NASA POWER data.
- Atmospheric index source files.
- Data preparation scripts.
- Anomaly calculation scripts.
- Statistical analysis scripts.
- Figure-generation scripts.
- Excel result workbooks.
All figure paths in this README are relative to the repository root.
Author
Prepared by Ahmet Solmaz

Geography | Climatology | Hydroclimatic Research | Environmental Analysis

Research interests:
- Atmospheric Teleconnections
- Climate Variability and Change
- Regional Hydroclimatology
- Temperature Trends
- Precipitation Anomalies
- Climate Risk Analysis
- Statistical Climatology
