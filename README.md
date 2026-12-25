# Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)

**Prepared by Ahmet Solmaz**

---

## Abstract

This study investigates the relationships between large-scale atmospheric circulation patterns and regional hydroclimatic variability across nine provinces in Southeastern Türkiye during the period 1981–2025. The analysis focuses on the North Atlantic Oscillation (NAO), El Niño–Southern Oscillation (ENSO), represented by the Oceanic Niño Index (ONI), and the Arctic Oscillation (AO), together with temperature and precipitation variables obtained from NASA POWER.

The regional assessment incorporates 540 monthly observations per province and examines mean temperature (T2M), maximum temperature (T2M_MAX), minimum temperature (T2M_MIN), and precipitation (PRECTOTCORR). The analytical framework includes descriptive statistics, trend analysis, Sen's slope estimation, false discovery rate (FDR) correction, temporal correlation stability assessment, winter-season phase composites, and regional contrast tests.

The results indicate statistically significant warming trends in both maximum and minimum temperatures across all nine provinces. Maximum temperature trends range from +0.351 to +0.463 °C per decade, whereas minimum temperature trends range from +0.328 to +0.418 °C per decade. The comparison also reveals spatial differences in daytime and nighttime warming rates.

The temporal stability analysis for Diyarbakır identifies statistically significant changes in the relationships between temperature anomalies and ONI, as well as precipitation anomalies and NAO. Winter composites reveal contrasting hydroclimatic conditions among atmospheric phases. In particular, the positive AO phase is associated with the strongest regional winter cooling and precipitation deficit, while the negative NAO phase exhibits the strongest positive winter temperature anomaly.

These findings demonstrate that atmospheric teleconnections are associated with spatially and temporally heterogeneous hydroclimatic responses across Southeastern Türkiye.

**Keywords:** Atmospheric Teleconnections; NAO; ENSO; ONI; Arctic Oscillation; NASA POWER; Temperature Trends; Precipitation Variability; Mann–Kendall; Sen's Slope; Southeastern Türkiye.

---

## 1. Introduction

Atmospheric teleconnections represent large-scale circulation patterns that can be associated with climatic variability across geographically distant regions. Their relationships with regional temperature and precipitation are important for understanding hydroclimatic variability, seasonal anomalies, and changes in atmospheric circulation.

The North Atlantic Oscillation, El Niño–Southern Oscillation, and Arctic Oscillation represent major modes of atmospheric variability. Their regional associations may differ according to season, geographical location, climatic conditions, and the temporal period considered.

Southeastern Türkiye is an important region for investigating these relationships because of its pronounced seasonal temperature variability, Mediterranean-influenced precipitation regime, and spatial differences in continentality and elevation.

This study examines whether the statistical relationships between atmospheric circulation indices and regional hydroclimatic variables remain consistent throughout the 1981–2025 period.

### 1.1. Research Objectives

The principal objectives are:

1. To characterize the long-term temperature and precipitation conditions of nine provinces.
2. To quantify trends in maximum and minimum temperatures.
3. To investigate differences between daytime and nighttime warming rates.
4. To examine the temporal stability of teleconnection–climate relationships in Diyarbakır.
5. To evaluate winter temperature and precipitation anomalies under different ENSO, NAO, and AO phases.
6. To compare regional hydroclimatic responses between positive and negative atmospheric phases.
7. To identify spatial differences in the sensitivity of regional climate variables to large-scale atmospheric variability.

### 1.2. Scientific Contribution

The study combines long-term temperature trends with atmospheric teleconnection analysis and winter-phase comparisons.

Its principal contribution is the integrated assessment of:

- Long-term warming in maximum and minimum temperatures.
- Differences in daytime and nighttime warming rates.
- Temporal changes in teleconnection–climate correlations.
- Winter hydroclimatic contrasts associated with ENSO, NAO, and AO phases.
- Spatial consistency of phase-related differences across nine provinces.

The results provide a regional statistical perspective on atmospheric teleconnections and hydroclimatic variability in Southeastern Türkiye.

---

## 2. Study Area

The study covers nine provinces in Southeastern Türkiye:

1. Adıyaman
2. Batman
3. Diyarbakır
4. Gaziantep
5. Kilis
6. Mardin
7. Şanlıurfa
8. Siirt
9. Şırnak

The analysis covers January 1981–December 2025, corresponding to 45 years and 540 monthly observations per province.

The geographical diversity of the study region provides an opportunity to examine whether atmospheric teleconnection associations are spatially homogeneous or province-dependent.

---

## 3. Data Sources and Variables

### 3.1. NASA POWER Climate Variables

The regional hydroclimatic assessment uses monthly NASA POWER data.

| Variable | Description | Unit |
|---|---|---|
| T2M | Mean air temperature | °C |
| T2M_MAX | Maximum air temperature | °C |
| T2M_MIN | Minimum air temperature | °C |
| PRECTOTCORR | Corrected precipitation | mm/day |

The temperature variables are used to evaluate long-term warming and daytime–nighttime warming differences.

Precipitation is examined through descriptive statistics, anomalies, and winter phase comparisons.

### 3.2. Atmospheric Teleconnection Indices

| Index | Full name | Climate-system representation |
|---|---|---|
| NAO | North Atlantic Oscillation | North Atlantic atmospheric pressure variability |
| ONI | Oceanic Niño Index | ENSO-related tropical Pacific sea-surface temperature variability |
| AO | Arctic Oscillation | Northern Hemisphere atmospheric circulation variability |

ONI is based on a three-month running mean. Its temporal interpretation therefore differs from that of an independently observed monthly index.

### 3.3. Temporal Coverage

| Parameter | Specification |
|---|---|
| Study period | 1981–2025 |
| Temporal resolution | Monthly |
| Number of years | 45 |
| Monthly observations per province | 540 |
| Number of provinces | 9 |
| Diyarbakır stability period P1 | n = 264 |
| Diyarbakır stability period P2 | n = 276 |

For the Diyarbakır stability analysis, P1 corresponds to 1981–2002 and P2 to 2003–2025, based on the reported sample sizes.

---

## 4. Methodology

### 4.1. Descriptive Statistical Analysis

Descriptive statistics were used to characterize the distribution of temperature and precipitation.

The analysis includes:

- Arithmetic mean.
- Standard deviation.
- Minimum and maximum values.
- Coefficient of variation.

The coefficient of variation (CV) provides a relative measure of dispersion:

\[
CV = \frac{\sigma}{\mu}\times100
\]

where \(\sigma\) represents the standard deviation and \(\mu\) represents the mean.

For precipitation, CV is particularly useful for comparing relative variability among provinces with different mean precipitation levels.

### 4.2. Mann–Kendall Trend Test

The Mann–Kendall test evaluates the presence of a monotonic trend in a time series without requiring a normal distribution.

The test statistic is:

\[
S=\sum_{i=1}^{n-1}\sum_{j=i+1}^{n}
\operatorname{sgn}(x_j-x_i)
\]

Positive S values indicate increasing tendencies, whereas negative values indicate decreasing tendencies.

### 4.3. Sen's Slope Estimator

Sen's slope quantifies the magnitude of a monotonic trend.

The reported trend estimates are expressed in °C per decade.

\[
Q_{ij}=\frac{x_j-x_i}{j-i}
\]

The median of the pairwise slopes is used as the Sen slope estimate.

### 4.4. False Discovery Rate Correction

Because multiple provinces and temperature variables were examined, the Benjamini–Hochberg false discovery rate procedure was applied.

The adjusted p-values are used to evaluate the statistical significance of the trends while accounting for multiple hypothesis testing.

### 4.5. Daytime–Nighttime Warming Asymmetry

Differences between T2M_MAX and T2M_MIN Sen slopes were examined to identify whether daytime or nighttime warming was comparatively stronger.

A positive difference:

\[
\Delta T = Sen(T2M\_MAX)-Sen(T2M\_MIN)
\]

indicates a stronger maximum-temperature trend, whereas a negative difference indicates a stronger minimum-temperature trend.

### 4.6. Temporal Correlation Stability

The temporal stability analysis compares correlations between climate anomalies and atmospheric indices across two periods.

The analysis uses:

- Pearson correlation coefficients.
- Period-specific p-values.
- Correlation differences (\(\Delta r\)).
- Fisher's z transformation.
- FDR-adjusted significance values.

The Fisher transformation is:

\[
z=\frac{1}{2}\ln\left(\frac{1+r}{1-r}\right)
\]

A statistically significant difference after FDR correction indicates evidence that the correlation structure differs between the two periods.

A change in correlation sign is not, by itself, sufficient evidence of a statistically significant regime shift. The adjusted Fisher test is also considered.

### 4.7. Winter Phase Composite Analysis

Winter is defined as December–January–February (DJF).

Regional winter composites were calculated for:

- El Niño, Neutral, and La Niña phases.
- Positive, Neutral, and Negative NAO phases.
- Positive, Neutral, and Negative AO phases.

The evaluated variables include:

- Mean temperature anomaly (°C).
- Precipitation anomaly (mm/day).
- Precipitation percentage anomaly (%).

The composites describe the average hydroclimatic conditions associated with each atmospheric phase.

### 4.8. Regional Contrast Tests

Contrasts were evaluated between:

- AO Positive and AO Negative.
- El Niño and La Niña.
- NAO Positive and NAO Negative.

The analysis includes:

- Mean difference.
- Cohen's d effect size.
- Number of provinces with FDR-significant contrasts.

Cohen's d is used to express the standardized magnitude of differences between atmospheric phases.

---

# 5. Results

## 5.1. Overall Descriptive Statistics

The descriptive statistics demonstrate substantial spatial differences in temperature and precipitation across the nine provinces.

### Table 1. Overall temperature and precipitation statistics (n = 540 months per province)

| Province | Mean T2M (°C) | T2M SD (°C) | Min T2M (°C) | Max T2M (°C) | Mean PRE (mm/day) | PRE SD | Max PRE | PRE CV (%) |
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

### 5.1.1. Temperature Characteristics

Şanlıurfa exhibits the highest mean temperature, with 17.52 °C. Kilis follows with 16.98 °C, whereas Adıyaman has the lowest reported mean temperature at 10.78 °C.

The maximum observed mean-temperature value is 34.18 °C in Şanlıurfa. The minimum observed value is -7.56 °C in Adıyaman.

The relatively high standard deviations indicate substantial seasonal temperature variability throughout the study period.

### 5.1.2. Precipitation Characteristics

Batman has the highest mean precipitation rate at 1.34 mm/day, followed by Kilis at 1.33 mm/day and Siirt at 1.32 mm/day.

Şanlıurfa has the lowest mean precipitation rate at 0.94 mm/day.

The precipitation coefficient of variation ranges from 95.19% in Kilis to 114.73% in Şanlıurfa.

These values indicate substantial relative precipitation variability across the study region. Şanlıurfa exhibits the highest relative variability, suggesting that its precipitation distribution is particularly variable relative to its mean.

### 5.1.3. Regional Interpretation

The descriptive results demonstrate that the provinces do not share identical temperature and precipitation characteristics.

Şanlıurfa stands out through its high mean temperature and low mean precipitation, whereas Batman and Siirt exhibit comparatively high mean precipitation.

The observed differences provide an important background for interpreting the regional response to atmospheric teleconnections.

---

## 5.2. Annual Trends in Maximum and Minimum Temperatures

The Mann–Kendall and Sen slope results indicate statistically significant warming trends in both maximum and minimum temperatures across all nine provinces.

Importantly, all reported trends remain statistically significant after FDR correction.

### Table 2. T2M_MAX annual trend results

| Province | Sen slope (°C/decade) | 95% Confidence Interval | FDR-adjusted p-value |
|---|---:|---:|---:|
| Adıyaman | +0.351 | [0.098, 0.575] | 0.0111 |
| Batman | +0.417 | [0.208, 0.628] | 0.000069 |
| Diyarbakır | +0.421 | [0.212, 0.656] | 0.000581 |
| Gaziantep | +0.446 | [0.263, 0.660] | 0.000070 |
| Kilis | +0.463 | [0.267, 0.672] | 0.000108 |
| Mardin | +0.451 | [0.241, 0.638] | 0.000037 |
| Şanlıurfa | +0.374 | [0.167, 0.567] | 0.0011 |
| Siirt | +0.382 | [0.192, 0.605] | 0.000131 |
| Şırnak | +0.461 | [0.259, 0.662] | 0.000034 |

### 5.2.1. Maximum Temperature Interpretation

All nine provinces demonstrate positive maximum-temperature trends.

Kilis exhibits the strongest maximum-temperature increase, with a Sen slope of +0.463 °C per decade.

Şırnak follows with +0.461 °C per decade, while Mardin and Gaziantep show increases of +0.451 and +0.446 °C per decade, respectively.

Adıyaman exhibits the lowest maximum-temperature trend at +0.351 °C per decade. Nevertheless, its trend remains statistically significant after FDR correction (p = 0.0111).

The results indicate a widespread increase in maximum temperatures across the study region.

### Table 3. T2M_MIN annual trend results

| Province | Sen slope (°C/decade) | 95% Confidence Interval | FDR-adjusted p-value |
|---|---:|---:|---:|
| Adıyaman | +0.328 | [0.046, 0.591] | 0.0327 |
| Batman | +0.331 | [0.070, 0.564] | 0.0120 |
| Diyarbakır | +0.367 | [0.125, 0.616] | 0.0042 |
| Gaziantep | +0.350 | [0.186, 0.520] | 0.000325 |
| Kilis | +0.418 | [0.264, 0.533] | 0.000034 |
| Mardin | +0.343 | [0.119, 0.552] | 0.0075 |
| Şanlıurfa | +0.396 | [0.216, 0.579] | 0.000332 |
| Siirt | +0.401 | [0.140, 0.639] | 0.0035 |
| Şırnak | +0.356 | [0.148, 0.544] | 0.0014 |

### 5.2.2. Minimum Temperature Interpretation

Minimum temperatures also demonstrate statistically significant increases across all provinces.

Kilis exhibits the strongest minimum-temperature trend at +0.418 °C per decade, followed by Siirt (+0.401 °C per decade) and Şanlıurfa (+0.396 °C per decade).

Adıyaman has the lowest estimated minimum-temperature trend at +0.328 °C per decade.

The simultaneous increase in maximum and minimum temperatures suggests that warming is not restricted to daytime conditions.

The results also highlight the importance of examining nighttime warming separately rather than relying exclusively on mean or maximum temperature trends.

---

## 5.3. Daytime–Nighttime Warming Asymmetry

A comparison of maximum and minimum temperature trends reveals spatial differences in the relative rate of daytime and nighttime warming.

### Table 4. Daytime and nighttime warming comparison

| Province | T2M_MAX (°C/decade) | T2M_MIN (°C/decade) | Stronger warming |
|---|---:|---:|---|
| Adıyaman | +0.351 | +0.328 | Daytime |
| Batman | +0.417 | +0.331 | Daytime |
| Diyarbakır | +0.421 | +0.367 | Daytime |
| Gaziantep | +0.446 | +0.350 | Daytime |
| Kilis | +0.463 | +0.418 | Daytime |
| Mardin | +0.451 | +0.343 | Daytime |
| Şanlıurfa | +0.374 | +0.396 | Nighttime |
| Siirt | +0.382 | +0.401 | Nighttime |
| Şırnak | +0.461 | +0.356 | Daytime |

### 5.3.1. Interpretation

Seven provinces exhibit stronger maximum-temperature warming than minimum-temperature warming.

The difference is particularly pronounced in Batman, where maximum temperature increases by +0.417 °C per decade compared with +0.331 °C per decade for minimum temperature.

Gaziantep also exhibits a relatively strong daytime warming contrast (+0.446 versus +0.350 °C per decade).

In contrast, Şanlıurfa and Siirt demonstrate stronger nighttime warming.

In Şanlıurfa, minimum temperature increases by +0.396 °C per decade, exceeding the maximum-temperature trend of +0.374 °C per decade.

Similarly, Siirt exhibits a minimum-temperature trend of +0.401 °C per decade compared with +0.382 °C per decade for maximum temperature.

These results demonstrate that daytime–nighttime warming asymmetry is spatially heterogeneous.

The distinction is climatologically relevant because stronger nighttime warming can affect nocturnal thermal conditions, whereas stronger daytime warming may intensify daytime heat exposure.

However, the trend comparison alone does not establish the physical mechanisms responsible for these differences.

---

## 5.4. Temporal Stability of Teleconnection Relationships in Diyarbakır

The temporal stability analysis investigates whether the relationships between climate anomalies and atmospheric circulation indices remained consistent between P1 and P2.

The reported sample sizes are:

- P1: 264 monthly observations.
- P2: 276 monthly observations.

The comparison includes mean-temperature anomalies, maximum-temperature anomalies, minimum-temperature anomalies, and precipitation anomalies.

### Table 5. Temporal correlation stability results

| Climate variable | Index | r (P1) | p (P1) | r (P2) | p (P2) | Δr | Fisher z | FDR p |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| T2M_anom | NAO | -0.194 | 0.0015 | -0.196 | 0.0010 | -0.002 | -0.03 | 0.9769 |
| T2M_anom | ONI | -0.261 | 0.000017 | +0.017 | 0.7795 | +0.278 | +3.28 | 0.0065 |
| T2M_anom | AO | -0.197 | 0.0013 | -0.222 | 0.0002 | -0.025 | -0.30 | 0.9769 |
| T2M_MAX_anom | NAO | -0.139 | 0.0243 | -0.143 | 0.0174 | -0.004 | -0.05 | 0.9923 |
| T2M_MAX_anom | ONI | -0.239 | 0.00009 | -0.151 | 0.0121 | +0.088 | +1.05 | 0.6063 |
| T2M_MAX_anom | AO | -0.083 | 0.1791 | -0.166 | 0.0057 | -0.083 | -0.98 | 0.6343 |
| T2M_MIN_anom | NAO | -0.084 | 0.1730 | -0.131 | 0.0299 | -0.047 | -0.55 | 0.8221 |
| T2M_MIN_anom | ONI | -0.129 | 0.0361 | +0.017 | 0.7752 | +0.146 | +1.70 | 0.5111 |
| T2M_MIN_anom | AO | -0.189 | 0.0021 | -0.150 | 0.0127 | +0.039 | +0.46 | 0.8281 |
| PRECTOTCORR_anom | NAO | -0.148 | 0.0159 | +0.100 | 0.0985 | +0.248 | +2.88 | 0.0178 |
| PRECTOTCORR_anom | ONI | +0.125 | 0.0416 | +0.249 | 0.000028 | +0.124 | +1.48 | 0.1492 |
| PRECTOTCORR_anom | AO | -0.158 | 0.0102 | +0.008 | 0.8918 | +0.166 | +1.93 | 0.0650 |

### 5.4.1. Temperature Anomalies and NAO

The relationship between mean-temperature anomalies and NAO remains highly consistent between the two periods.

The correlation coefficient changes only slightly, from -0.194 in P1 to -0.196 in P2.

The Fisher z-test does not identify a statistically significant difference after FDR correction (p = 0.9769).

This result indicates temporal stability in the estimated negative association.

### 5.4.2. Temperature Anomalies and ONI

The most prominent temperature-related change is observed in the relationship between mean-temperature anomalies and ONI.

During P1, the correlation is negative and statistically significant (r = -0.261, p = 0.000017).

During P2, the relationship becomes nearly zero and statistically insignificant (r = +0.017, p = 0.7795).

The correlation difference is +0.278, and the Fisher z-statistic is +3.28.

Importantly, the difference remains statistically significant after FDR correction (p = 0.0065).

This constitutes evidence of a significant temporal change in the statistical relationship between mean-temperature anomalies and ONI in Diyarbakır.

The result should be interpreted as a change in statistical association rather than direct evidence of a physical regime shift caused by ENSO.

### 5.4.3. Temperature Anomalies and AO

The mean-temperature anomaly–AO relationship remains negative in both periods.

The correlation changes from -0.197 to -0.222.

However, the Fisher z-test does not identify a significant difference after FDR correction (p = 0.9769).

Therefore, despite the differences in the individual correlation estimates, the available results do not support a statistically significant temporal change in this relationship.

### 5.4.4. Precipitation Anomalies and NAO

A second important temporal change is identified in the precipitation anomaly–NAO relationship.

During P1, the correlation is negative (r = -0.148, p = 0.0159).

During P2, it becomes positive (r = +0.100, p = 0.0985).

The correlation difference is +0.248, with a Fisher z-statistic of +2.88.

The FDR-adjusted p-value is 0.0178, indicating a statistically significant difference between the two periods.

This finding suggests that the statistical relationship between NAO and precipitation anomalies in Diyarbakır changed during the study period.

The positive P2 correlation itself is not statistically significant at the conventional 0.05 level. The significant result concerns the difference between the two period-specific correlations.

### 5.4.5. Precipitation Anomalies and ONI

The precipitation anomaly–ONI relationship remains positive in both periods.

The correlation increases from +0.125 to +0.249.

However, the Fisher z-test does not identify a statistically significant difference after FDR correction (p = 0.1492).

Consequently, the observed increase in the correlation coefficient should not be interpreted as a confirmed temporal change.

### 5.4.6. Precipitation Anomalies and AO

The relationship between precipitation anomalies and AO changes from -0.158 to +0.008.

Although the estimated correlation changes direction, the FDR-adjusted Fisher test is not statistically significant (p = 0.0650).

Therefore, this result indicates a possible change in the estimated association, but it does not meet the adopted FDR-adjusted significance criterion.

### 5.4.7. Main Findings of the Stability Analysis

Two relationships exhibit statistically significant temporal changes after FDR correction:

1. T2M_anom–ONI: FDR-adjusted p = 0.0065.
2. PRECTOTCORR_anom–NAO: FDR-adjusted p = 0.0178.

These findings are particularly important because they demonstrate that teleconnection–climate relationships should not automatically be assumed to remain constant throughout a multi-decadal period.

The analysis also illustrates the distinction between a significant correlation within an individual period and a statistically significant difference between two periods.

---

## 5.5. Winter DJF Regional Phase Composites

The winter composite analysis examines the average temperature and precipitation anomalies associated with different atmospheric phases.

The reported sample sizes represent pooled regional monthly observations.

### Table 6. Winter regional phase composites

| Regime | Phase | n | T2M anomaly (°C) | PRE anomaly (mm/day) | PRE percentage anomaly (%) |
|---|---|---:|---:|---:|---:|
| ENSO | El Niño | 387 | -0.304 | +0.298 | +14.96 |
| ENSO | Neutral | 396 | -0.143 | -0.050 | -2.38 |
| ENSO | La Niña | 432 | +0.403 | -0.220 | -11.22 |
| NAO | Positive | 603 | -0.184 | -0.113 | -5.24 |
| NAO | Neutral | 414 | -0.119 | +0.039 | +1.53 |
| NAO | Negative | 198 | +0.809 | +0.261 | +12.76 |
| AO | Positive | 432 | -1.023 | -0.318 | -15.50 |
| AO | Neutral | 360 | +0.658 | +0.127 | +6.30 |
| AO | Negative | 423 | +0.485 | +0.217 | +10.46 |

### 5.5.1. ENSO Winter Composites

The El Niño phase is associated with a mean winter temperature anomaly of -0.304 °C and a positive precipitation anomaly of +0.298 mm/day.

The precipitation percentage anomaly reaches +14.96%.

During La Niña, the mean temperature anomaly is +0.403 °C, while precipitation anomalies are negative (-0.220 mm/day).

The precipitation percentage anomaly is -11.22%.

The difference between El Niño and La Niña therefore indicates contrasting winter temperature and precipitation conditions in the pooled regional composites.

These results suggest an association between ENSO phases and winter hydroclimatic variability in Southeastern Türkiye.

However, the composites describe average conditions and do not establish a causal ENSO mechanism.

### 5.5.2. NAO Winter Composites

The strongest positive winter temperature anomaly among the NAO phases occurs during the negative NAO phase.

The mean temperature anomaly reaches +0.809 °C, accompanied by a positive precipitation anomaly of +0.261 mm/day.

The precipitation percentage anomaly is +12.76%.

In contrast, the positive NAO phase exhibits a negative temperature anomaly (-0.184 °C) and a precipitation percentage anomaly of -5.24%.

The contrast between positive and negative NAO phases is therefore particularly evident in the temperature composites.

### 5.5.3. AO Winter Composites

The AO phase composites show the strongest negative winter temperature anomaly during the positive AO phase.

The mean temperature anomaly is -1.023 °C, while the precipitation anomaly is -0.318 mm/day.

The precipitation percentage anomaly reaches -15.50%.

The positive AO phase therefore represents the coldest and driest winter composite among the reported AO categories.

The negative AO phase exhibits a positive temperature anomaly of +0.485 °C and a positive precipitation anomaly of +0.217 mm/day.

The neutral AO phase also demonstrates positive anomalies, with a mean temperature anomaly of +0.658 °C.

These results highlight the pronounced differences between AO phases in the regional winter composites.

### 5.5.4. Comparative Winter Interpretation

Among the reported phase composites:

- The strongest negative winter temperature anomaly occurs during AO Positive (-1.023 °C).
- The strongest positive winter temperature anomaly occurs during NAO Negative (+0.809 °C).
- The largest precipitation deficit occurs during AO Positive (-15.50%).
- The largest positive precipitation anomaly occurs during ENSO El Niño (+14.96%).

The results demonstrate that different atmospheric indices are associated with distinct winter hydroclimatic patterns.

The magnitude of these differences should be interpreted in the context of phase frequency, sample composition, and the pooled regional structure.

---

## 5.6. Regional Contrast Tests

The contrast analysis evaluates the differences between opposite atmospheric phases.

The results include mean differences, average Cohen's d values, and the number of provinces with statistically significant contrasts after FDR correction.

### Table 7. AO Positive versus AO Negative

| Variable | Mean difference | Mean Cohen's d | FDR-significant provinces |
|---|---:|---:|---:|
| T2M_anom | -0.722 | -0.442 | 9/9 |
| T2M_MAX_anom | -0.611 | -0.271 | 8/9 |
| T2M_MIN_anom | -0.915 | -0.324 | 9/9 |
| PRECTOTCORR_anom | -0.226 | -0.253 | 2/9 |
| PRE_pct_anom | -24.453 | -0.323 | 9/9 |

The positive AO phase is associated with lower temperature anomalies than the negative AO phase.

The largest reported mean temperature contrast is observed for minimum temperature anomalies (-0.915).

The precipitation percentage anomaly difference is -24.453 percentage points.

The temperature contrasts are statistically significant in most or all provinces, depending on the variable.

The precipitation anomaly expressed in mm/day is significant in only 2 of the 9 provinces, whereas the precipitation percentage anomaly is significant in all 9 provinces.

This difference illustrates that statistical conclusions may depend on the representation of precipitation anomalies.

### Table 8. El Niño versus La Niña

| Variable | Mean difference | Mean Cohen's d | FDR-significant provinces |
|---|---:|---:|---:|
| T2M_anom | -0.701 | -0.407 | 9/9 |
| T2M_MAX_anom | -0.976 | -0.439 | 9/9 |
| T2M_MIN_anom | -0.529 | -0.184 | 0/9 |
| PRECTOTCORR_anom | +0.406 | +0.426 | 9/9 |
| PRE_pct_anom | +29.117 | +0.344 | 7/9 |

The El Niño–La Niña contrast indicates substantial differences in maximum-temperature and precipitation anomalies.

The largest absolute temperature difference is observed in maximum temperature anomalies (-0.976).

The mean precipitation anomaly difference is +0.406 mm/day, while the percentage anomaly difference is +29.117 percentage points.

The minimum-temperature anomaly contrast has a mean Cohen's d of -0.184 but does not reach FDR-adjusted significance in any province.

This distinction indicates that the El Niño–La Niña contrast is more spatially consistent for maximum temperature and precipitation than for minimum temperature.

### Table 9. NAO Positive versus NAO Negative

| Variable | Mean difference | Mean Cohen's d | FDR-significant provinces |
|---|---:|---:|---:|
| T2M_anom | -0.940 | -0.585 | 9/9 |
| T2M_MAX_anom | -0.813 | -0.386 | 9/9 |
| T2M_MIN_anom | -0.986 | -0.374 | 9/9 |
| PRECTOTCORR_anom | -0.015 | -0.015 | 0/9 |
| PRE_pct_anom | +5.924 | +0.062 | 0/9 |

The NAO contrast produces the largest absolute mean temperature difference for minimum temperature anomalies (-0.986), closely followed by mean temperature anomalies (-0.940).

All three temperature variables exhibit FDR-significant differences in all nine provinces.

In contrast, precipitation differences are weak.

The mean precipitation anomaly difference is -0.015 mm/day, and the mean Cohen's d is -0.015.

Neither precipitation variable exhibits FDR-significant differences across the provinces.

This suggests that the NAO phase contrast is more consistently expressed in the temperature variables than in the precipitation variables in the reported results.

---

## 5.7. Cross-Index Comparison

The regional contrast results reveal different patterns among the three atmospheric indices.

### Temperature response

The NAO Positive–Negative comparison produces a mean temperature anomaly difference of -0.940 °C.

The ENSO El Niño–La Niña contrast produces a difference of -0.701 °C.

The AO Positive–Negative contrast produces a difference of -0.722 °C.

The largest absolute mean-temperature contrast is therefore associated with the NAO phase comparison.

### Maximum temperature response

The largest maximum-temperature contrast is observed for ENSO, with a mean difference of -0.976.

The corresponding contrasts are -0.813 for NAO and -0.611 for AO.

### Minimum temperature response

The NAO contrast exhibits the largest absolute minimum-temperature difference (-0.986).

AO follows with -0.915, whereas ENSO exhibits a smaller contrast (-0.529).

### Precipitation response

ENSO exhibits the strongest reported precipitation contrast.

The mean precipitation anomaly difference reaches +0.406 mm/day, with an average Cohen's d of +0.426.

The precipitation percentage anomaly difference reaches +29.117 percentage points.

AO also exhibits a substantial percentage anomaly contrast (-24.453 percentage points).

The NAO precipitation contrast is comparatively weak and does not reach FDR significance in any province.

### Overall interpretation

The results suggest that the relative importance of atmospheric indices differs according to the hydroclimatic variable examined.

NAO exhibits a particularly strong contrast in temperature anomalies, whereas ENSO demonstrates a pronounced contrast in precipitation anomalies and maximum temperature.

AO is associated with substantial winter temperature and precipitation percentage differences.

These comparisons should be interpreted as statistical associations rather than direct causal effects.

---

# 6. Figures and Their Scientific Purpose

The figures are intended to provide visual evidence for the statistical findings and to facilitate comparisons between provinces, periods, and atmospheric phases.

**Important:** The figure filenames below are a proposed naming convention. Save the corresponding exported PNG files in `results/figures/` using these names, or replace the links with the actual filenames produced by the R scripts.

### Figure 1. Study Area and Provincial Coverage

![Figure 1 – Study Area](results/figures/Figure_01_Study_Area.png)

**Scientific purpose:** This figure identifies the nine provinces included in the regional analysis. It provides geographical context for interpreting spatial differences in temperature and precipitation.

### Figure 2. Atmospheric Teleconnection Indices

![Figure 2 – Teleconnection Indices](results/figures/Figure_02_Teleconnection_Indices.png)

**Scientific purpose:** This figure presents the temporal variability of NAO, ONI, and AO. It helps identify the timing and persistence of different atmospheric phases during the study period.

### Figure 3. Regional Mean Temperature Time Series

![Figure 3 – Mean Temperature](results/figures/Figure_03_T2M_Time_Series.png)

**Scientific purpose:** This figure illustrates long-term temperature variability across the nine provinces and provides visual context for the regional warming assessment.

### Figure 4. Maximum and Minimum Temperature Time Series

![Figure 4 – Temperature Extremes](results/figures/Figure_04_T2M_MAX_MIN_Time_Series.png)

**Scientific purpose:** This figure compares maximum and minimum temperature evolution. It is particularly useful for examining differences between daytime and nighttime warming.

### Figure 5. Precipitation Time Series

![Figure 5 – Precipitation](results/figures/Figure_05_Precipitation_Time_Series.png)

**Scientific purpose:** This figure demonstrates the temporal variability of precipitation and identifies periods of relatively wet and dry conditions.

### Figure 6. Annual Temperature Trend Estimates

![Figure 6 – Temperature Trends](results/figures/Figure_06_Annual_Temperature_Trends.png)

**Scientific purpose:** This figure presents Sen slope estimates and confidence intervals for maximum and minimum temperatures. It allows direct comparison of trend magnitude and direction among provinces.

### Figure 7. Daytime–Nighttime Warming Asymmetry

![Figure 7 – Warming Asymmetry](results/figures/Figure_07_Day_Night_Warming_Asymmetry.png)

**Scientific purpose:** This figure compares maximum and minimum temperature trends to identify provinces where daytime or nighttime warming is stronger.

### Figure 8. Teleconnection–Climate Correlation Matrix

![Figure 8 – Correlation Matrix](results/figures/Figure_08_Correlation_Matrix.png)

**Scientific purpose:** This figure summarizes the correlation structure between atmospheric indices and climate variables. It helps identify positive, negative, and weak statistical associations.

### Figure 9. Seasonal Teleconnection Relationships

![Figure 9 – Seasonal Relationships](results/figures/Figure_09_Seasonal_Correlations.png)

**Scientific purpose:** This figure examines whether teleconnection–climate relationships differ among seasons. Seasonal contrasts are important because atmospheric circulation associations may not remain constant throughout the year.

### Figure 10. Lagged Correlation Analysis

![Figure 10 – Lagged Correlations](results/figures/Figure_10_Lagged_Correlations.png)

**Scientific purpose:** This figure illustrates the correlation structure at different time lags. It helps investigate whether atmospheric indices are associated with delayed regional temperature or precipitation responses.

### Figure 11. Diyarbakır Temporal Stability Analysis

![Figure 11 – Temporal Stability](results/figures/Figure_11_Correlation_Stability.png)

**Scientific purpose:** This figure compares correlation coefficients between P1 and P2. It is particularly important for visualizing the statistically significant changes in the T2M anomaly–ONI and precipitation anomaly–NAO relationships.

### Figure 12. Winter ENSO Phase Composites

![Figure 12 – ENSO Winter Composites](results/figures/Figure_12_Winter_ENSO_Composites.png)

**Scientific purpose:** This figure compares winter temperature and precipitation anomalies during El Niño, Neutral, and La Niña conditions.

### Figure 13. Winter NAO and AO Phase Composites

![Figure 13 – NAO and AO Winter Composites](results/figures/Figure_13_Winter_NAO_AO_Composites.png)

**Scientific purpose:** This figure illustrates winter hydroclimatic differences among positive, neutral, and negative NAO and AO phases.

### Figure 14. Regional Contrast Tests

![Figure 14 – Regional Contrast Tests](results/figures/Figure_14_Regional_Contrast_Tests.png)

**Scientific purpose:** This figure presents mean differences and Cohen's d values for opposite atmospheric phases. It helps identify which variables demonstrate the strongest standardized contrasts.

### Figure 15. Provincial Comparison of Teleconnection Responses

![Figure 15 – Provincial Comparison](results/figures/Figure_15_Provincial_Comparison.png)

**Scientific purpose:** This figure compares the province-level statistical responses to atmospheric phases and highlights regional heterogeneity.

---

# 7. Discussion

## 7.1. Regional Warming Characteristics

The trend analysis demonstrates statistically significant increases in both maximum and minimum temperatures across all nine provinces.

Maximum-temperature trends range from +0.351 to +0.463 °C per decade, while minimum-temperature trends range from +0.328 to +0.418 °C per decade.

The consistency of positive trends across the study region suggests that warming is a widespread feature of the observed temperature records.

However, the magnitude of warming is not identical across provinces.

Kilis exhibits the strongest trends in both maximum and minimum temperature, whereas Adıyaman exhibits the lowest estimated trends for both variables.

These differences emphasize the importance of province-level assessments in regional climate research.

## 7.2. Daytime and Nighttime Warming Differences

The comparison of maximum and minimum temperature trends identifies two different warming patterns.

In seven provinces, maximum temperatures increase more rapidly than minimum temperatures.

In Şanlıurfa and Siirt, minimum-temperature warming is stronger.

This spatial contrast suggests that regional warming is not characterized by a uniform change in daytime and nighttime temperatures.

The results also indicate that the use of mean temperature alone may conceal important differences in thermal evolution.

## 7.3. Temporal Instability of Teleconnection Associations

The Diyarbakır stability analysis provides evidence that some atmospheric teleconnection relationships changed between the two study periods.

The mean-temperature anomaly–ONI relationship changed from a statistically significant negative correlation in P1 to a nearly zero correlation in P2.

The precipitation anomaly–NAO relationship also changed sign.

Both differences remain statistically significant after FDR correction.

These findings demonstrate that teleconnection relationships should be evaluated within a temporal framework rather than assumed to be stationary.

The other examined relationships do not show statistically significant differences after FDR correction.

## 7.4. Winter Atmospheric Phase Differences

The winter composites identify distinct hydroclimatic patterns across ENSO, NAO, and AO phases.

The positive AO phase is associated with the strongest negative temperature and precipitation anomalies.

The negative NAO phase exhibits the strongest positive temperature anomaly.

ENSO composites also reveal contrasting winter conditions, with El Niño associated with positive precipitation anomalies and La Niña associated with negative precipitation anomalies in the pooled regional results.

These findings highlight the importance of considering different atmospheric circulation patterns separately.

## 7.5. Spatial Consistency of Atmospheric Phase Contrasts

The regional contrast tests indicate that temperature responses are comparatively consistent across provinces for several atmospheric phase comparisons.

For NAO, all nine provinces show FDR-significant contrasts in mean, maximum, and minimum temperature anomalies.

For ENSO, significant contrasts occur in all provinces for mean and maximum temperature anomalies, but not for minimum temperature anomalies.

For AO, the percentage precipitation anomaly contrast is significant in all nine provinces, while the absolute precipitation anomaly contrast is significant in only two.

This distinction suggests that the regional consistency of atmospheric phase associations depends on the selected climate variable and anomaly representation.

---

# 8. Statistical Interpretation and Limitations

Several methodological considerations are important when interpreting the findings.

### 8.1. Association Does Not Establish Causation

Correlation and composite analyses identify statistical associations. They do not independently establish causal mechanisms between atmospheric indices and regional climate variability.

### 8.2. Temporal Autocorrelation

Monthly climate observations are not necessarily independent.

Serial dependence can affect correlation significance, trend inference, and phase-composite uncertainty.

Future methodological extensions may include effective sample-size corrections, block bootstrap procedures, and heteroskedasticity-and-autocorrelation-consistent inference.

### 8.3. ONI Temporal Structure

ONI is calculated using a three-month running mean. Its overlapping temporal structure should be considered when interpreting monthly correlations and phase composites.

### 8.4. NASA POWER Spatial Representation

NASA POWER provides gridded climate information. A point-based extraction should not automatically be interpreted as a complete representation of province-wide climatic conditions.

### 8.5. Pooled Winter Composite Sample Sizes

The winter composite sample sizes represent pooled regional monthly observations.

Because multiple observations may belong to the same winter season and province, they should not automatically be interpreted as independent samples.

The dependence structure should be considered when assessing uncertainty and significance.

### 8.6. Cohen's d and FDR Significance

Effect size and statistical significance represent different properties.

A small Cohen's d may still be statistically significant, particularly with sufficiently large samples. Conversely, a relatively large estimated effect may fail to reach statistical significance.

Therefore, Cohen's d and FDR-adjusted p-values should be interpreted together.

### 8.7. Confidence Intervals

The reported Sen slope confidence intervals describe uncertainty around trend estimates. They should be interpreted separately from the FDR-adjusted p-values.

---

# 9. Conclusion

This study investigated the relationships between atmospheric teleconnection indices and regional hydroclimatic variability across nine provinces in Southeastern Türkiye during 1981–2025.

The results reveal several important findings.

First, all nine provinces demonstrate statistically significant positive trends in maximum and minimum temperatures after FDR correction. Maximum-temperature trends range from +0.351 to +0.463 °C per decade, while minimum-temperature trends range from +0.328 to +0.418 °C per decade.

Second, daytime–nighttime warming asymmetry varies spatially. Seven provinces exhibit stronger maximum-temperature warming, whereas Şanlıurfa and Siirt demonstrate stronger minimum-temperature warming.

Third, the Diyarbakır temporal stability analysis identifies two statistically significant changes in teleconnection relationships. The mean-temperature anomaly–ONI relationship changes from a negative association in P1 to an insignificant near-zero association in P2. The precipitation anomaly–NAO relationship also changes sign, with a significant difference between the two periods after FDR correction.

Fourth, winter phase composites demonstrate contrasting hydroclimatic conditions. The positive AO phase exhibits the strongest negative winter temperature anomaly (-1.023 °C) and precipitation percentage anomaly (-15.50%). The negative NAO phase demonstrates the strongest positive winter temperature anomaly (+0.809 °C).

Finally, regional contrast tests show that the statistical consistency of atmospheric phase associations differs among climate variables. NAO contrasts are particularly strong for temperature anomalies, whereas ENSO contrasts are pronounced for maximum temperature and precipitation.

Overall, the findings demonstrate that regional warming and atmospheric teleconnection associations across Southeastern Türkiye are characterized by substantial spatial and temporal variability.

The study emphasizes the importance of integrating long-term trend analysis, temporal stability assessment, and atmospheric phase composites when investigating regional hydroclimatic variability.

---

## 10. Repository Structure

```text
Atmospheric-Teleconnections-and-Regional-Hydroclimatic-Variability/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── indices/
│
├── scripts/
│   ├── 01_data_acquisition.R
│   ├── 02_quality_control.R
│   ├── 03_descriptive_statistics.R
│   ├── 04_temperature_trends.R
│   ├── 05_correlation_analysis.R
│   ├── 06_seasonal_analysis.R
│   ├── 07_lagged_correlations.R
│   ├── 08_regression_analysis.R
│   ├── 09_partial_correlations.R
│   ├── 10_temporal_stability.R
│   ├── 11_winter_composites.R
│   ├── 12_regional_contrasts.R
│   └── 13_visualization.R
│
├── results/
│   ├── figures/
│   ├── tables/
│   └── statistical_outputs/
│
├── docs/
│
└── README.md
```

---

## 11. Reproducibility

The project is designed around the R statistical environment.

The analysis workflow is intended to support reproducible data processing, statistical evaluation, and visualization.

The following principles are important for reproducibility:

- Retain the original downloaded climate and teleconnection data.
- Document data sources and retrieval dates.
- Preserve the monthly temporal alignment of all variables.
- Record the definitions and thresholds used for atmospheric phases.
- Document missing-value treatment and quality-control procedures.
- Apply multiple-testing correction consistently.
- Retain the scripts used to generate tables and figures.

The numerical findings presented in this README are based on the supplied statistical result tables.

---

## 12. Author

**Ahmet Solmaz**

Geography | Climatology | Hydroclimatic Research | Environmental Research

Research interests include:

- Climate variability and change.
- Atmospheric teleconnections.
- Temperature and precipitation trends.
- Hydroclimatic extremes.
- Regional climate dynamics.
- Statistical climatology.

---

## 13. Citation

If you use or refer to this research, please cite the project as:

Solmaz, A. (2026). *Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025).* GitHub repository.

---

**Prepared by Ahmet Solmaz**
