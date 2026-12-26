
# Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)

**Author:** Ahmet Solmaz  
**Study Period:** 1981–2025  
**Study Area:** Southeastern Türkiye  
**Number of Provinces:** 9  
**Primary Data Source:** NASA POWER  
**Atmospheric Indices:** NAO, ONI and AO  
**Programming Environment:** R

---

## Abstract

This study investigates the statistical relationships between large-scale atmospheric teleconnections and regional hydroclimatic variability in Southeastern Türkiye during 1981–2025. The analysis focuses on nine provinces: Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Şanlıurfa, Siirt and Şırnak.

Monthly air temperature and precipitation variables obtained from NASA POWER are evaluated alongside three atmospheric circulation indicators: the North Atlantic Oscillation (NAO), Oceanic Niño Index (ONI), and Arctic Oscillation (AO).

The analytical framework integrates descriptive statistics, climatological anomaly calculations, Mann–Kendall trend analysis, Sen's slope estimation, Pearson and Spearman correlations, seasonal and lagged correlation analyses, multiple linear regression, partial correlation analysis, temporal stability assessment, and atmospheric phase composites.

A major objective is to determine whether atmospheric teleconnection–climate relationships are spatially consistent across the study area and whether their statistical characteristics have changed between 1981–2002 and 2003–2025.

The study provides a multi-scale statistical assessment of regional climate variability and contributes to the understanding of atmospheric teleconnections in a climatically heterogeneous part of Türkiye.

---

# 1. Introduction

Atmospheric teleconnections represent large-scale patterns of atmospheric and oceanic variability that can influence climate conditions over geographically distant regions.

The North Atlantic Oscillation, El Niño–Southern Oscillation and Arctic Oscillation are among the important circulation patterns associated with changes in temperature, precipitation and atmospheric circulation.

Their influence is not necessarily uniform across geographical regions. Topography, continentality, seasonal circulation and regional atmospheric conditions can modify the strength and direction of climate responses.

Southeastern Türkiye provides an important geographical setting for investigating these relationships because the region is influenced by continental, Mediterranean and large-scale atmospheric circulation processes.

Despite the importance of atmospheric circulation variability, regional assessments covering multiple provinces, climate variables, seasonal relationships and temporal stability remain valuable.

This research therefore examines the relationships between NAO, ONI and AO indices and regional temperature and precipitation anomalies over a 45-year period.

The study does not assume that atmospheric indices directly cause the observed regional climate variations. Instead, it evaluates statistical associations, conditional relationships, temporal changes and differences between atmospheric phases.

## 1.1. Research Objectives

The main objectives are:

1. To characterize the long-term temperature and precipitation conditions of nine provinces.
2. To identify long-term trends in maximum and minimum temperature and precipitation.
3. To examine the relationships between NAO, ONI, AO and regional climate anomalies.
4. To investigate seasonal differences in atmospheric teleconnection relationships.
5. To evaluate lagged relationships between atmospheric indices and regional climate anomalies.
6. To quantify the simultaneous statistical associations of atmospheric indices using multiple linear regression.
7. To examine the independent statistical associations of atmospheric indices using partial correlations.
8. To determine whether teleconnection relationships differ between two sub-periods.
9. To compare regional climate anomalies across ENSO, NAO and AO phases.
10. To investigate the spatial consistency of atmospheric phase responses across the nine provinces.

## 1.2. Research Questions

The research addresses the following questions:

- How do temperature and precipitation characteristics differ among the nine provinces?
- Are regional temperature anomalies statistically associated with NAO, ONI and AO?
- Are precipitation anomalies associated with the same atmospheric indices?
- Do the relationships vary by season?
- Are there delayed statistical relationships between atmospheric indices and regional climate variables?
- Do atmospheric indices provide complementary explanatory information in multiple regression models?
- Do partial correlations differ from ordinary correlations?
- Have atmospheric teleconnection relationships changed between 1981–2002 and 2003–2025?
- Do El Niño and La Niña phases correspond to different regional temperature and precipitation anomalies?
- Are NAO and AO phase responses spatially consistent?

---

# 2. Study Area

The study covers nine provinces in Southeastern Türkiye.

| Province | Study inclusion |
|---|---|
| Adıyaman | Included |
| Batman | Included |
| Diyarbakır | Included |
| Gaziantep | Included |
| Kilis | Included |
| Mardin | Included |
| Şanlıurfa | Included |
| Siirt | Included |
| Şırnak | Included |

The provinces represent different geographical and climatic conditions. Differences in elevation, topography, continentality and regional atmospheric exposure may contribute to spatial variations in the observed relationships.

The analysis uses province-level representative geographical coordinates for NASA POWER data extraction.

---

# 3. Data Sources and Variables

## 3.1. NASA POWER Climate Data

Monthly climate data are obtained from NASA POWER for 1981–2025.

The following variables are included:

| Variable | Description | Unit |
|---|---|---|
| T2M | Mean air temperature at 2 metres | °C |
| T2M_MAX | Maximum air temperature at 2 metres | °C |
| T2M_MIN | Minimum air temperature at 2 metres | °C |
| PRECTOTCORR | Corrected precipitation | mm/day |

The climate data are downloaded for all nine provinces using the NASA POWER API through R.

The monthly observations provide the basis for climatological, trend, correlation and atmospheric phase analyses.

**Data source:** https://power.larc.nasa.gov/

## 3.2. Atmospheric Teleconnection Indices

Three atmospheric indices are considered.

| Index | Full name | Main characteristics |
|---|---|---|
| NAO | North Atlantic Oscillation | Variability in the North Atlantic atmospheric pressure field |
| ONI | Oceanic Niño Index | ENSO-related tropical Pacific sea-surface temperature variability |
| AO | Arctic Oscillation | Northern Hemisphere atmospheric circulation variability |

ONI is based on the three-month running mean of sea-surface temperature anomalies in the Niño 3.4 region.

The indices are incorporated into the regional climate dataset using monthly dates.

## 3.3. Temporal Coverage

| Characteristic | Description |
|---|---|
| Start | January 1981 |
| End | December 2025 |
| Duration | 45 years |
| Monthly observations per complete series | 540 |
| Number of provinces | 9 |
| Climate variables | 4 |
| Atmospheric indices | 3 |

The complete theoretical monthly panel contains 4,860 province-month records before accounting for missing observations.

---

# 4. Methodological Framework

The research is organized into sequential analytical stages.

## Stage 1. Data Acquisition and Quality Control

The first stage involves:

- Downloading NASA POWER monthly climate data.
- Retrieving atmospheric circulation indices.
- Standardizing dates and variable names.
- Combining climate and atmospheric index datasets.
- Checking missing observations.
- Checking the temporal coverage.
- Organizing observations into a province-month panel.
- Creating seasonal classifications.

December is assigned to the following winter season year where seasonal-year calculations are required.

The analysis uses January–December calendar months. No additional thirteenth month is included.

## Stage 2. Data Integration and Anomaly Preparation

Climate observations and atmospheric indices are integrated using monthly dates.

Seasonal classifications are defined as:

| Season | Months |
|---|---|
| Winter | December–January–February |
| Spring | March–April–May |
| Summer | June–July–August |
| Autumn | September–October–November |

The integrated dataset provides a common temporal structure for subsequent analyses.

## Stage 3. Descriptive Statistical Analysis

Descriptive statistics are calculated for each province and climate variable.

The statistics include:

- Sample size
- Mean
- Standard deviation
- Minimum
- Maximum
- Coefficient of variation
- Monthly climatological means
- Seasonal means

The coefficient of variation is calculated as:

\[
CV=\frac{SD}{|\bar{x}|}\times100
\]

The descriptive analysis provides a baseline for comparing the climatic characteristics of the provinces.

### Stage 3 Figures

### Figure 3.1. Overall Temperature Mean and Standard Deviation

![Figure 3.1](./Fig3_01_Temp_Overall_Mean_SD.png)

### Figure 3.2. Overall Precipitation Mean and Coefficient of Variation

![Figure 3.2](./Fig3_02_Precip_Overall_Mean_CV.png)

### Figure 3.3. Monthly Temperature Climatology

![Figure 3.3](./Fig3_03_T2M_Monthly_Heatmap.png)

### Figure 3.4. Monthly Precipitation Climatology

![Figure 3.4](./Fig3_04_Precip_Monthly_Heatmap.png)

### Figure 3.5. Seasonal Temperature Characteristics

![Figure 3.5](./Fig3_05_T2M_Seasonal_Bars.png)

### Figure 3.6. Seasonal Precipitation Characteristics

![Figure 3.6](./Fig3_06_Precip_Seasonal_Bars.png)

### Figure 3.7. Minimum–Maximum Temperature Envelope

![Figure 3.7](./Fig3_07_Temp_MinMax_Envelope.png)

## Stage 4. Climatological Anomaly Analysis

Monthly anomalies are calculated relative to the corresponding calendar-month climatological mean.

Temperature anomaly:

\[
T'_{i,m,t}=T_{i,m,t}-\overline{T}_{i,m}
\]

Precipitation anomaly:

\[
P'_{i,m,t}=P_{i,m,t}-\overline{P}_{i,m}
\]

Where:

- \(i\) represents the province.
- \(m\) represents the calendar month.
- \(t\) represents the observation period.

Precipitation percentage anomalies are also calculated:

\[
P_{\%}'=100\times\frac{P-P_{\mathrm{clim}}}{P_{\mathrm{clim}}}
\]

Standardized precipitation anomalies are calculated using the monthly precipitation standard deviation.

The purpose is to distinguish unusual monthly conditions from the normal seasonal climate cycle.

### Stage 4 Figures

### Figure 4.1. Regional Temperature and Precipitation Anomaly Time Series

![Figure 4.1](./Fig4_01_Regional_Anomalies_Timeseries.png)

### Figure 4.2. Temperature Anomaly Heatmap

![Figure 4.2](./Fig4_02_T2M_Anomaly_Heatmap.png)

### Figure 4.3. Standardized Precipitation Anomaly Heatmap

![Figure 4.3](./Fig4_03_PRE_StdAnomaly_Heatmap.png)

### Figure 4.4. Sen's Slope and Temperature Warming Asymmetry

![Figure 4.4](./Fig4_04_Sen_Slope_Asymmetry.png)

### Figure 4.5. Temperature Anomaly Distributions

![Figure 4.5](./Fig4_05_Temp_Anomaly_Boxplots.png)

## Stage 5. Mann–Kendall Trend Analysis and Sen's Slope

Long-term climate trends are evaluated using the Mann–Kendall test and Sen's slope estimator.

The Mann–Kendall test evaluates the presence of a monotonic trend.

The test statistic is based on:

\[
S=\sum_{i=1}^{n-1}\sum_{j=i+1}^{n}\operatorname{sgn}(x_j-x_i)
\]

Sen's slope estimates the magnitude of the trend:

\[
\beta=\operatorname{median}\left(\frac{x_j-x_i}{j-i}\right)
\]

The analysis includes:

- Annual temperature trends.
- Annual precipitation trends.
- Maximum temperature trends.
- Minimum temperature trends.
- Seasonal Mann–Kendall analysis.
- Sen's slope estimation.
- Statistical significance assessment.

Multiple-testing correction is applied where reported in the corresponding analysis outputs.

### Stage 5 Figures

### Figure 5.1. Annual Temperature Mann–Kendall and Sen's Slope Results

![Figure 5.1](./Fig5_01_Annual_Temp_MK_Sen.png)

### Figure 5.2. Annual Precipitation Mann–Kendall and Sen's Slope Results

![Figure 5.2](./Fig5_02_Annual_Precip_MK_Sen.png)

### Figure 5.3. Seasonal Mann–Kendall Trend Heatmap

![Figure 5.3](./Fig5_03_Seasonal_MK_Heatmap.png)

### Figure 5.4. Season-Specific Sen's Slope Comparisons

![Figure 5.4](./Fig5_04_Season_Specific_Sen_Fac.png)

## Stage 6. Pearson and Spearman Correlation Analysis

Pearson and Spearman correlation coefficients are calculated to evaluate statistical associations between atmospheric indices and climate anomalies.

Pearson correlation:

\[
r=\frac{\operatorname{Cov}(X,Y)}{\sigma_X\sigma_Y}
\]

Spearman correlation evaluates monotonic associations using ranked observations.

The analysis includes:

- NAO–temperature relationships.
- NAO–precipitation relationships.
- ONI–temperature relationships.
- ONI–precipitation relationships.
- AO–temperature relationships.
- AO–precipitation relationships.

The correlations are calculated separately for each province.

The analysis uses monthly climatological anomalies rather than relying only on raw climate values.

### Stage 6 Figures

### Figure 6.1. Pearson Correlation Heatmap

![Figure 6.1](./Fig6_01_Pearson_Anomaly_Heatmap.png)

### Figure 6.2. Spearman Correlation Heatmap

![Figure 6.2](./Fig6_02_Spearman_Anomaly_Heatmap.png)

### Figure 6.3. Pearson versus Spearman Correlation Comparison

![Figure 6.3](./Fig6_03_Pearson_vs_Spearman_Scat.png)

### Figure 6.4. Correlation Forest Plot

![Figure 6.4](./Fig6_04_Correlation_Forest_Plot.png)

### Figure 6.5. Regional Mean Correlation Coefficients

![Figure 6.5](./Fig6_05_Regional_Mean_Corr_Bars.png)

## Stage 7. Seasonal Correlation Analysis

The relationships between atmospheric indices and climate anomalies are investigated separately for winter, spring, summer and autumn.

This stage examines whether atmospheric teleconnection relationships change according to the seasonal circulation regime.

Pearson and Spearman coefficients are calculated for each province, climate variable, atmospheric index and season.

The analysis is particularly important because an annual correlation may conceal contrasting seasonal relationships.

### Stage 7 Figures

### Figure 7.1. Seasonal Pearson Correlation Heatmap

![Figure 7.1](./Fig7_01_Seasonal_Pearson_Heatmap.png)

### Figure 7.2. Seasonal Spearman Correlation Heatmap

![Figure 7.2](./Fig7_02_Seasonal_Spearman_Heatmap.png)

### Figure 7.3. Regional Seasonal Correlation Profiles

![Figure 7.3](./Fig7_03_Regional_Seasonal_Profiles.png)

### Figure 7.4. Winter DJF Correlation Analysis

![Figure 7.4](./Fig7_04_Winter_DJF_Focus.png)

### Figure 7.5. ENSO Seasonal Correlation Comparisons

![Figure 7.5](./Fig7_05_ENSO_Seasonal_Bars.png)

## Stage 8. Lagged Correlation Analysis

Lagged correlation analysis investigates whether atmospheric index variations are statistically associated with subsequent regional climate anomalies.

The analysis considers lags from zero to three months:

| Lag | Interpretation |
|---|---|
| 0 | Same-month association |
| 1 | One-month lag |
| 2 | Two-month lag |
| 3 | Three-month lag |

The analysis is performed separately for NAO, ONI and AO.

The purpose is to identify possible delayed statistical associations.

A lagged correlation does not by itself demonstrate a physical propagation mechanism or causal relationship.

### Stage 8 Figures

### Figure 8.1. Lagged Correlation Profiles for All Climate Variables

![Figure 8.1](./Fig8_01_Lagged_Profiles_AllVars.png)

### Figure 8.2. Lagged Correlation Heatmap for Temperature

![Figure 8.2](./Fig8_02_Lag_Heatmap_T2M.png)

### Figure 8.3. Lagged Correlation Heatmap for Precipitation

![Figure 8.3](./Fig8_03_Lag_Heatmap_Precip.png)

### Figure 8.4. Atmospheric Index Autocorrelation Diagnostics

![Figure 8.4](./Fig8_04_Index_ACF_Diagnostics.png)

### Figure 8.5. Effective Sample Size by Lag

![Figure 8.5](./Fig8_05_Effective_N_By_Lag.png)

## Stage 9. Multiple Linear Regression Analysis

Multiple linear regression is used to investigate the simultaneous statistical relationships between atmospheric indices and regional climate anomalies.

The general model is:

\[
Y_t=\beta_0+\beta_1NAO_t+\beta_2ONI_t+\beta_3AO_t+\beta_4Time_t+\epsilon_t
\]

Where:

- \(Y_t\) is the climate anomaly.
- \(NAO_t\) is the North Atlantic Oscillation index.
- \(ONI_t\) is the Oceanic Niño Index.
- \(AO_t\) is the Arctic Oscillation index.
- \(Time_t\) represents the temporal trend component.
- \(\epsilon_t\) is the residual.

The analysis includes:

- Standardized regression coefficients.
- Adjusted \(R^2\).
- Variance Inflation Factor (VIF).
- Durbin–Watson diagnostics.
- Residual autocorrelation assessment.
- Regression coefficient comparisons.

The regression models describe conditional statistical associations. They are not interpreted as causal attribution models.

### Stage 9 Figures

### Figure 9.1. Standardized Multiple Regression Coefficients

![Figure 9.1](./Fig9_01_MLR_Std_Betas.png)

### Figure 9.2. Adjusted R-Squared Values

![Figure 9.2](./Fig9_02_MLR_Adjusted_R2.png)

### Figure 9.3. HAC-Adjusted Regression Results

![Figure 9.3](./Fig9_03_MLR_HAC_Heatmap.png)

### Figure 9.4. Multicollinearity Diagnostics

![Figure 9.4](./Fig9_04_MLR_VIF_Diagnostics.png)

### Figure 9.5. Residual Autocorrelation Tests

![Figure 9.5](./Fig9_05_Residual_Autocorr_Tests.png)

## Stage 10. Partial Correlation Analysis

Partial correlation analysis examines the relationship between an atmospheric index and a climate anomaly while controlling for the other two atmospheric indices.

For example, the partial association between NAO and temperature is calculated while controlling for ONI and AO.

The analysis includes:

- Zero-order correlations.
- Partial correlation coefficients.
- Confidence intervals.
- Statistical significance.
- Changes between zero-order and partial correlations.
- Regional comparisons.
- False discovery rate adjustment.

The partial correlation coefficient can be expressed as the correlation between residuals after controlling for the selected variables.

This approach helps identify whether an observed association remains after accounting for overlapping statistical relationships among the atmospheric indices.

### Stage 10 Figures

### Figure 10.1. Partial Correlation Heatmap

![Figure 10.1](./Fig10_01_Partial_Corr_Heatmap.png)

### Figure 10.2. Zero-Order versus Partial Correlation Dumbbell Plot

![Figure 10.2](./Fig10_02_Zero_vs_Partial_Dumbbell.png)

### Figure 10.3. Regional Zero-Order versus Partial Correlation Comparison

![Figure 10.3](./Fig10_03_Regional_Zero_vs_Partial.png)

### Figure 10.4. Partial Correlation Forest Plot

![Figure 10.4](./Fig10_04_Partial_Forest_Plot.png)

### Figure 10.5. Correlation Attenuation Analysis

![Figure 10.5](./Fig10_05_Covariance_Attenuation.png)

## Stage 11. Temporal Stability Analysis

Temporal stability analysis investigates whether atmospheric teleconnection relationships changed during the study period.

Two sub-periods are compared:

| Period | Years |
|---|---|
| P1 | 1981–2002 |
| P2 | 2003–2025 |

The analysis evaluates:

1. Changes in correlation coefficients.
2. Changes in absolute correlation strength.
3. Sign reversals.
4. Strengthened or weakened relationships.
5. Changes in multiple regression slopes.
6. Statistical differences between sub-periods.
7. Regional consistency of temporal changes.

Fisher's Z transformation is used to compare correlation coefficients.

The analysis also evaluates differences in regression slopes between the two periods.

False discovery rate adjustment is applied to the relevant families of statistical tests.

### Stage 11 Figures

### Figure 11.1. Temporal Correlation Shift Heatmap

![Figure 11.1](./Fig11_01_Correlation_Shift_Heatmap.png)

### Figure 11.2. Correlation Comparison Between P1 and P2

![Figure 11.2](./Fig11_02_P1_vs_P2_Corr_Dumbbell.png)

### Figure 11.3. Regression Slope Differences

![Figure 11.3](./Fig11_03_Regression_Slope_Diff.png)

### Figure 11.4. Atmospheric Regime Shift Summary

![Figure 11.4](./Fig11_04_Regime_Shift_Summary.png)

## Stage 12. Atmospheric Phase Composite Analysis

The final analytical stage investigates regional climate anomalies under different atmospheric circulation phases.

Three atmospheric systems are evaluated.

### ENSO

- El Niño: ONI ≥ +0.5
- Neutral: -0.5 < ONI < +0.5
- La Niña: ONI ≤ -0.5

### NAO

- Positive NAO: NAO ≥ +0.5
- Neutral NAO: -0.5 < NAO < +0.5
- Negative NAO: NAO ≤ -0.5

### AO

- Positive AO: AO ≥ +0.5
- Neutral AO: -0.5 < AO < +0.5
- Negative AO: AO ≤ -0.5

The analysis calculates:

- Phase-specific sample sizes.
- Mean climate anomalies.
- Standard deviations.
- Standard errors.
- Median values.
- Interquartile ranges.
- Welch's t-test.
- Wilcoxon rank-sum tests.
- Cohen's d.
- False discovery rate-adjusted significance.

The following contrasts are evaluated:

| Atmospheric regime | Main contrast |
|---|---|
| ENSO | El Niño minus La Niña |
| NAO | Positive NAO minus Negative NAO |
| AO | Positive AO minus Negative AO |

### Stage 12 Figures

### Figure 12.1. Regional Atmospheric Phase Composites

![Figure 12.1](./Fig12_01_Regional_Phase_Composites.png)

### Figure 12.2. Temperature Anomaly Phase Heatmap

![Figure 12.2](./Fig12_02_T2M_Phase_Heatmap.png)

### Figure 12.3. Precipitation Percentage Anomaly Phase Heatmap

![Figure 12.3](./Fig12_03_Precip_Pct_Phase_Heatmap.png)

### Figure 12.4. Cohen's d for Atmospheric Phase Contrasts

![Figure 12.4](./Fig12_04_Phase_Contrast_CohensD.png)

### Figure 12.5. Winter DJF Atmospheric Phase Composites

![Figure 12.5](./Fig12_05_Winter_DJF_Composites.png)

---

# 5. Results and Scientific Interpretation

## 5.1. Descriptive Climate Characteristics

The descriptive results demonstrate considerable differences in temperature and precipitation characteristics among the nine provinces.

The following values summarize the reported overall statistics.

| Province | Mean T2M (°C) | Mean precipitation (mm/day) | Precipitation CV (%) |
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

Şanlıurfa has the highest reported mean temperature and precipitation coefficient of variation. Kilis also exhibits a relatively high mean temperature.

The precipitation coefficient of variation is highest in Şanlıurfa, indicating high relative variability compared with its mean precipitation.

The lowest reported precipitation CV occurs in Kilis.

These differences demonstrate that regional climate variability should not be represented by a single regional average without considering province-level characteristics.

## 5.2. Long-Term Temperature Trends

The Mann–Kendall and Sen's slope results indicate positive maximum- and minimum-temperature trends in all nine provinces.

### Maximum Temperature

| Province | Sen's slope (°C/decade) | 95% confidence interval |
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

### Minimum Temperature

| Province | Sen's slope (°C/decade) | 95% confidence interval |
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

All listed temperature trends are positive and statistically significant after the reported FDR correction.

The strongest reported maximum-temperature trend occurs in Kilis (+0.463 °C/decade), followed by Şırnak (+0.461 °C/decade).

For minimum temperature, the strongest trend occurs in Kilis (+0.418 °C/decade), followed by Siirt (+0.401 °C/decade).

The maximum-temperature trend exceeds the minimum-temperature trend in Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin and Şırnak.

In contrast, minimum-temperature warming is stronger in Şanlıurfa and Siirt.

These differences indicate that daytime and nighttime warming do not exhibit identical spatial patterns.

## 5.3. Partial Correlation Results

The Stage 10 workbook contains 108 province-level partial correlation records and a regional summary of 12 climate-variable/index combinations.

The following table reports the mean zero-order and partial correlation coefficients across the nine provinces.

| Climate variable | Index | Mean zero-order r | Mean partial r | Mean change |
|---|---|---:|---:|---:|
| T2M anomaly | NAO | -0.220 | -0.120 | +0.100 |
| T2M anomaly | ONI | -0.127 | -0.132 | -0.004 |
| T2M anomaly | AO | -0.204 | -0.106 | +0.098 |
| T2M_MAX anomaly | NAO | -0.166 | -0.103 | +0.064 |
| T2M_MAX anomaly | ONI | -0.161 | -0.162 | -0.001 |
| T2M_MAX anomaly | AO | -0.132 | -0.056 | +0.076 |
| T2M_MIN anomaly | NAO | -0.132 | -0.042 | +0.090 |
| T2M_MIN anomaly | ONI | -0.058 | -0.063 | -0.005 |
| T2M_MIN anomaly | AO | -0.164 | -0.113 | +0.051 |
| Precipitation anomaly | NAO | -0.013 | +0.037 | +0.050 |
| Precipitation anomaly | ONI | +0.152 | +0.147 | -0.005 |
| Precipitation anomaly | AO | -0.086 | -0.087 | -0.001 |

The strongest mean zero-order temperature association in the table occurs between mean temperature anomaly and NAO (r = -0.220).

After controlling for ONI and AO, the mean partial correlation decreases in absolute magnitude to -0.120.

The mean partial correlation between T2M anomaly and AO is -0.106, compared with a zero-order correlation of -0.204.

This indicates that part of the zero-order association overlaps statistically with the other atmospheric indices.

For precipitation, the mean partial correlation with ONI remains positive (+0.147), close to the zero-order estimate (+0.152).

These results illustrate why ordinary and partial correlation analyses provide complementary information.

## 5.4. Temporal Stability Results

The Stage 11 workbook includes 108 correlation-stability records and 108 regression-slope stability records.

The regional mean correlation changes are summarized below.

| Variable | Index | Mean r, P1 | Mean r, P2 | Mean change |
|---|---|---:|---:|---:|
| T2M anomaly | NAO | -0.215 | -0.200 | +0.015 |
| T2M anomaly | ONI | -0.256 | +0.013 | +0.268 |
| T2M anomaly | AO | -0.197 | -0.230 | -0.033 |
| T2M_MAX anomaly | NAO | -0.163 | -0.146 | +0.017 |
| T2M_MAX anomaly | ONI | -0.204 | -0.118 | +0.086 |
| T2M_MAX anomaly | AO | -0.078 | -0.187 | -0.110 |
| T2M_MIN anomaly | NAO | -0.104 | -0.139 | -0.035 |
| T2M_MIN anomaly | ONI | -0.121 | +0.019 | +0.140 |
| T2M_MIN anomaly | AO | -0.189 | -0.145 | +0.044 |
| Precipitation anomaly | NAO | -0.158 | +0.099 | +0.257 |
| Precipitation anomaly | ONI | +0.069 | +0.229 | +0.160 |
| Precipitation anomaly | AO | -0.204 | +0.002 | +0.206 |

A total of 27 province-level correlation changes are statistically significant after the reported FDR correction.

Their distribution is:

| Climate variable | Atmospheric index | Significant provinces |
|---|---|---:|
| T2M anomaly | ONI | 9/9 |
| Precipitation anomaly | NAO | 8/9 |
| Precipitation anomaly | AO | 6/9 |
| Precipitation anomaly | ONI | 4/9 |

The ONI–mean temperature relationship exhibits a particularly consistent temporal change across the study area.

The mean correlation changes from -0.256 in P1 to +0.013 in P2.

This result indicates that the negative association observed in the first period becomes substantially weaker in the second period.

The precipitation relationship with NAO also changes from a negative mean correlation (-0.158) to a positive mean correlation (+0.099).

The temporal stability results indicate that the statistical relationships between atmospheric circulation and regional climate anomalies are not necessarily stationary.

The observed changes should be interpreted as differences between sub-period statistical associations rather than proof of a specific physical mechanism.

## 5.5. Atmospheric Phase Composite Results

The Stage 12 workbook contains province-level composites, regional composites, phase contrast tests and winter DJF summaries.

The following values are regional monthly composites from the `Regional_Composites` worksheet. They are not winter-only estimates.

### ENSO Phase Composites

| Phase | Sample size | Mean T2M anomaly (°C) | Mean precipitation anomaly (mm/day) | Mean precipitation anomaly (%) |
|---|---:|---:|---:|---:|
| El Niño | 1,269 | -0.310 | +0.217 | +15.451 |
| Neutral | 2,331 | -0.042 | -0.016 | -1.025 |
| La Niña | 1,260 | +0.391 | -0.189 | -13.666 |

The regional composites indicate cooler mean temperature anomalies during El Niño and warmer anomalies during La Niña.

The precipitation anomaly is positive during El Niño and negative during La Niña.

This suggests contrasting regional hydroclimatic conditions between the two ENSO phases in the pooled monthly results.

### NAO Phase Composites

| Phase | Sample size | Mean T2M anomaly (°C) | Mean precipitation anomaly (mm/day) | Mean precipitation anomaly (%) |
|---|---:|---:|---:|---:|
| Positive NAO | 1,719 | -0.335 | -0.023 | +2.119 |
| Neutral NAO | 1,737 | -0.158 | +0.029 | +0.979 |
| Negative NAO | 1,404 | +0.605 | -0.008 | -3.805 |

The negative NAO phase is associated with a higher regional mean temperature anomaly than the positive NAO phase in these pooled composites.

The precipitation anomaly differences are comparatively small in the regional mean.

### AO Phase Composites

| Phase | Sample size | Mean T2M anomaly (°C) | Mean precipitation anomaly (mm/day) | Mean precipitation anomaly (%) |
|---|---:|---:|---:|---:|
| Positive AO | 1,440 | -0.424 | -0.115 | -14.302 |
| Neutral AO | 2,205 | +0.113 | +0.014 | +3.747 |
| Negative AO | 1,215 | +0.298 | +0.111 | +10.151 |

The positive AO phase is associated with a negative regional temperature anomaly and negative precipitation anomalies.

The negative AO phase shows positive regional mean temperature and precipitation anomalies.

These results demonstrate that atmospheric phase composites can reveal differences that are not necessarily apparent in annual or overall correlation analyses.

## 5.6. Phase Contrast Significance

The Stage 12 contrast analysis contains 135 province-level comparisons.

The number of provinces with FDR-significant Welch contrasts is summarized below.

| Regime | Variable | Significant provinces |
|---|---|---:|
| AO | T2M anomaly | 9/9 |
| AO | T2M_MAX anomaly | 8/9 |
| AO | T2M_MIN anomaly | 9/9 |
| AO | Precipitation anomaly | 2/9 |
| AO | Precipitation percentage anomaly | 9/9 |
| ENSO | T2M anomaly | 9/9 |
| ENSO | T2M_MAX anomaly | 9/9 |
| ENSO | T2M_MIN anomaly | 0/9 |
| ENSO | Precipitation anomaly | 9/9 |
| ENSO | Precipitation percentage anomaly | 7/9 |
| NAO | T2M anomaly | 9/9 |
| NAO | T2M_MAX anomaly | 9/9 |
| NAO | T2M_MIN anomaly | 9/9 |
| NAO | Precipitation anomaly | 0/9 |
| NAO | Precipitation percentage anomaly | 0/9 |

Temperature contrasts are statistically significant across all nine provinces for several atmospheric phase comparisons.

Precipitation responses are more heterogeneous.

For example, the NAO phase contrasts are significant for mean, maximum and minimum temperature in all nine provinces, whereas neither absolute nor percentage precipitation contrasts are FDR-significant in the reported comparison.

For ENSO, mean temperature and maximum temperature contrasts are significant across all nine provinces. Absolute precipitation anomaly contrasts are also significant in all nine provinces.

The minimum-temperature ENSO contrast is not FDR-significant in any province.

For AO, mean, maximum and minimum temperature contrasts are significant in most or all provinces. Relative precipitation percentage contrasts are significant across all nine provinces, whereas absolute precipitation anomaly contrasts are significant in only two provinces.

These differences indicate that the statistical response to atmospheric phases depends on both the climate variable and the atmospheric circulation regime.

---

# 6. Integrated Discussion

The results demonstrate that regional hydroclimatic variability in Southeastern Türkiye is associated with several large-scale atmospheric circulation indicators.

However, the associations are not uniform across all climate variables, provinces, seasons and time periods.

The temperature trend analysis indicates positive maximum- and minimum-temperature trends across the entire study area.

The differences between daytime and nighttime warming suggest that the regional warming pattern has spatially varying characteristics.

The correlation and partial correlation analyses indicate that NAO, ONI and AO do not necessarily provide independent or identical statistical information.

The partial correlation results show that some zero-order associations become weaker after controlling for the other atmospheric indices. In contrast, the ONI–precipitation association remains relatively similar after controlling for NAO and AO.

The seasonal and lagged correlation analyses provide additional temporal detail. They help determine whether the relationships differ between seasons and whether associations are strongest at different time lags.

The multiple regression analysis provides a simultaneous statistical assessment of the three atmospheric indices while accounting for a temporal trend component.

The temporal stability analysis reveals that several relationships differ between 1981–2002 and 2003–2025.

In particular, the ONI–mean temperature relationship exhibits a consistent weakening or reversal across the nine provinces.

The NAO–precipitation relationship also demonstrates substantial temporal changes.

The phase composite analysis provides another perspective by comparing climate anomalies under different atmospheric regimes.

The phase contrast results indicate that temperature responses are generally more spatially consistent than absolute precipitation responses.

Precipitation responses are more heterogeneous and may reflect the influence of regional topography, local circulation, seasonal atmospheric processes and the interaction of multiple climate drivers.

Taken together, the results support the importance of examining atmospheric teleconnections at multiple temporal and statistical scales rather than relying on a single correlation coefficient.

---

# 7. Scientific Contributions

The main scientific contributions of this research are:

1. A 45-year regional assessment of atmospheric teleconnections in Southeastern Türkiye.
2. A multi-province analysis covering nine provinces.
3. The combined evaluation of mean, maximum and minimum temperature and precipitation.
4. The use of calendar-month anomalies to reduce the influence of the seasonal cycle.
5. The integration of Mann–Kendall and Sen's slope trend analysis.
6. The comparison of Pearson and Spearman correlation structures.
7. The investigation of seasonal atmospheric teleconnection relationships.
8. The assessment of lagged statistical associations.
9. The use of multiple linear regression to evaluate simultaneous atmospheric index relationships.
10. The use of partial correlations to assess conditional associations.
11. The investigation of temporal stability between two multi-decadal periods.
12. The comparison of ENSO, NAO and AO phase composites.
13. The use of effect sizes and multiple-testing correction in phase contrast analysis.
14. A reproducible R-based framework using publicly accessible climate data.

---

# 8. Limitations and Statistical Considerations

Several limitations should be considered.

- NASA POWER provides gridded climate estimates and should not be treated as identical to direct meteorological station observations.
- The analysis uses representative provincial coordinates rather than a complete spatial average over each administrative province.
- Correlation and partial correlation analyses do not establish causality.
- ONI is based on overlapping three-month running means.
- Atmospheric indices and climate anomalies may exhibit temporal autocorrelation.
- Standard correlation tests can overstate statistical significance when temporal dependence is ignored.
- The two sub-periods have different lengths.
- Statistical significance does not necessarily indicate a large practical effect.
- Atmospheric phase sample sizes are not necessarily equal.
- Regional averages can conceal province-level differences.
- The results may depend on the selected phase thresholds and anomaly reference period.

Future research could incorporate station-based validation, alternative atmospheric indices, robust block-bootstrap inference, additional lag structures and physically based circulation diagnostics.

---

# 9. Reproducibility and Repository Contents

The repository contains the R scripts, Excel analysis outputs and PNG figures used in the research.

The current repository stores the main figure files in the root directory. The figure links in this README therefore refer directly to the root-level PNG files.

## 9.1. R Scripts

| Script | Main purpose |
|---|---|
| Code1..R | NASA POWER and atmospheric index data acquisition and integration |
| Code2..R | Integrated teleconnection analysis and statistical outputs |
| Code3..R | Descriptive statistical analysis |
| Code4..R | Climate anomaly analysis |
| Code5..R | Trend analysis |
| Code6..R | Correlation analysis |
| Code7..R | Seasonal correlation analysis |
| Code8..R | Lagged correlation analysis |
| Code9..R | Multiple linear regression |
| Code11..R | Temporal stability analysis |
| Code12..R | Partial correlation analysis |
| Code13..R | Atmospheric phase composite analysis |

## 9.2. Excel Results

The repository includes the following workbooks:

- `Stage3_Descriptive_Stats_1981_2025.xlsx`
- `Stage4_Climate_Anomalies_1981_2025.xlsx`
- `Stage5_MK_Sens_Trends_1981_2025.xlsx`
- `Stage6_Pearson_Spearman_1981_2025.xlsx`
- `Stage7_Seasonal_Correlations_1981_2025.xlsx`
- `Stage8_Lagged_Correlations_1981_2025.xlsx`
- `Stage9_MLR_Models_1981_2025.xlsx`
- `Stage10_Partial_Correlations_1981_2025.xlsx`
- `Stage11_Temporal_Stability_1981_2025.xlsx`
- `Stage12_Phase_Composites_1981_2025.xlsx`

## 9.3. Figure Inventory

The repository contains 50 PNG figures covering descriptive statistics, anomalies, trends, correlations, seasonal relationships, lagged correlations, regression diagnostics, partial correlations, temporal stability and atmospheric phase composites.

All figure files are embedded directly in this README.

---

# 10. Conclusion

This research provides an integrated assessment of atmospheric teleconnections and regional hydroclimatic variability in Southeastern Türkiye during 1981–2025.

The results demonstrate positive maximum- and minimum-temperature trends across all nine provinces, while the magnitude of warming differs spatially.

The partial correlation analysis reveals that the statistical relationships between atmospheric indices and climate anomalies can change after controlling for other circulation indicators.

The temporal stability analysis identifies significant changes in several province-level relationships, particularly those involving ONI and temperature anomalies and NAO and precipitation anomalies.

The atmospheric phase composites reveal contrasting regional temperature and precipitation anomaly patterns across ENSO, NAO and AO phases.

The phase contrast analysis further demonstrates that temperature responses are generally more spatially consistent than absolute precipitation responses.

Overall, the findings emphasize the importance of multi-scale statistical analysis when investigating atmospheric teleconnections and regional climate variability.

The study provides a reproducible framework for examining the relationships between large-scale atmospheric circulation and regional hydroclimatic conditions in Türkiye.

---

# 11. Author

**Ahmet Solmaz**

Geography | Climatology | Hydroclimatological Research

Research interests:

- Climate variability and change
- Atmospheric teleconnections
- Hydroclimatology
- Temperature and precipitation trends
- Climate anomaly analysis
- Statistical climatology
- Regional climate dynamics

---

# 12. Keywords

Atmospheric Teleconnections; North Atlantic Oscillation; NAO; El Niño–Southern Oscillation; ENSO; Oceanic Niño Index; ONI; Arctic Oscillation; AO; NASA POWER; Climate Variability; Hydroclimatology; Temperature Anomalies; Precipitation Anomalies; Mann–Kendall; Sen's Slope; Partial Correlation; Multiple Linear Regression; Temporal Stability; Southeastern Türkiye; 1981–2025.
