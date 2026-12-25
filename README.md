Atmospheric Teleconnections and Regional Hydroclimatic Variability in Southeastern Türkiye (1981–2025)
Province-Level Partial Correlations, Temporal Stability and Atmospheric Phase Composites
Prepared by Ahmet Solmaz
Abstract
This study examines the statistical relationships between three large-scale atmospheric circulation indicators—the North Atlantic Oscillation (NAO), the Oceanic Niño Index (ONI, representing ENSO), and the Arctic Oscillation (AO)—and temperature and precipitation variability across nine provinces in Southeastern Türkiye during 1981–2025.

The regional assessment covers Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Şanlıurfa, Siirt and Şırnak. Meteorological variables include mean temperature (T2M), maximum temperature (T2M_MAX), minimum temperature (T2M_MIN) and corrected precipitation (PRECTOTCORR). The statistical analyses combine descriptive statistics, Mann–Kendall trend testing, Sen's slope estimation, partial correlation analysis, period-wise correlation comparisons, regression-slope stability tests and atmospheric-phase composite analysis.

The supplied results show positive and FDR-significant annual trends in maximum and minimum temperature in all nine provinces. Maximum-temperature Sen slopes range from +0.351 to +0.463 °C per decade, while minimum-temperature slopes range from +0.328 to +0.418 °C per decade. Partial correlations indicate that the relationships with temperature anomalies are generally negative after controlling for the other two indices, while ONI has a positive partial association with precipitation anomalies in seven provinces. Temporal-stability tests reveal widespread changes in selected temperature–ONI and precipitation–NAO/AO relationships, with clear province-level heterogeneity. Phase contrasts show robust temperature and precipitation differences between El Niño and La Niña phases and between positive and negative AO phases.

The findings are interpreted as statistical associations, not causal effects. All numerical results reported below are taken from the supplied Stage 3/5 result summaries and the Stage 10, Stage 11 and Stage 12 Excel workbooks. No missing province-level values have been imputed or invented.

Keywords: Atmospheric teleconnections; NAO; ENSO; ONI; Arctic Oscillation; NASA POWER; partial correlation; temporal stability; phase composites; Southeastern Türkiye.
1. Introduction
Atmospheric teleconnections describe large-scale patterns of atmospheric and oceanic variability that can be associated with climate anomalies far from their regions of origin. NAO, ENSO and AO are among the major circulation modes considered in regional climate research. Their statistical relationships with temperature and precipitation can vary according to season, geographical setting, background climate and analysis period.

Southeastern Türkiye is a relevant regional setting for examining these relationships because the nine provinces included in this study exhibit differences in temperature and precipitation characteristics. A regional assessment is therefore required rather than relying on a single representative station or province.

This research evaluates three complementary dimensions:
1. Independent statistical association: partial correlations estimate the association between one teleconnection index and a climate anomaly while controlling for the other two indices.
2. Temporal stability: correlation and regression-slope comparisons assess whether teleconnection relationships differ between P1 (1981–2002) and P2 (2003–2025).
3. Atmospheric phase contrasts: composite means and statistical tests compare climate anomalies under opposing phases of ENSO, NAO and AO.
The study does not assume that a statistically significant association demonstrates a physical causal mechanism. Interpretation is restricted to the statistical evidence available in the supplied datasets.
1.1. Research objectives
- Quantify regional temperature and precipitation characteristics across all nine provinces.
- Evaluate annual maximum- and minimum-temperature trends.
- Separate the statistical association of NAO, ONI and AO using partial correlations.
- Identify province-level differences in partial correlation magnitude and significance.
- Examine temporal changes in correlation coefficients between P1 and P2.
- Test changes in regression coefficients between the two periods.
- Compare temperature and precipitation anomalies under atmospheric circulation phases.
- Evaluate the spatial consistency of ENSO, NAO and AO phase contrasts.
- Identify which findings are regionally coherent and which are province-specific.
1.2. Research questions
1. Are maximum and minimum temperatures increasing in all nine provinces?
2. Which teleconnection index retains the strongest partial association with mean, maximum and minimum temperature anomalies?
3. Is precipitation variability more strongly associated with ONI, NAO or AO after controlling for the other indices?
4. Do correlation relationships remain stable between 1981–2002 and 2003–2025?
5. Are changes in correlation coefficients accompanied by changes in regression slopes?
6. Do El Niño and La Niña phases exhibit contrasting temperature and precipitation anomalies across the provinces?
7. Are AO and NAO phase contrasts spatially consistent?
8. Which province-level results remain statistically significant after false-discovery-rate adjustment?
2. Study area
The study includes nine provinces in Southeastern Türkiye:
Province	Province code used in source workbooks
Adıyaman	Adiyaman
Batman	Batman
Diyarbakır	Diyarbakir
Gaziantep	Gaziantep
Kilis	Kilis
Mardin	Mardin
Şanlıurfa	Sanliurfa
Siirt	Siirt
Şırnak	Sirnak
The original English-language workbook labels are retained in the computational workflow, while Turkish province names are used in the narrative and figures.
3. Data and variables
3.1. Study period
The overall study period is 1981–2025, corresponding to 45 years. The monthly sample size reported for the descriptive and partial-correlation analyses is 540 observations per province.

The temporal-stability workbook divides the series into:
- P1: 1981–2002, 264 monthly observations.
- P2: 2003–2025, 276 monthly observations.
3.2. Meteorological variables
Variable	Description	Unit
T2M	Mean air temperature	°C
T2M_MAX	Maximum air temperature	°C
T2M_MIN	Minimum air temperature	°C
PRECTOTCORR	Corrected precipitation	mm/day
T2M_anom	Mean temperature anomaly	°C
T2M_MAX_anom	Maximum temperature anomaly	°C
T2M_MIN_anom	Minimum temperature anomaly	°C
PRECTOTCORR_anom	Precipitation anomaly	mm/day
PRE_pct_anom	Precipitation percentage anomaly	%
PRE_std_anom	Standardized precipitation anomaly	Standardized units
NASA POWER is the meteorological data source identified for this project. The supplied workbooks contain processed analysis outputs rather than the original daily or monthly source observations.
3.3. Atmospheric indices
Index	Full name	Role in this study
NAO	North Atlantic Oscillation	North Atlantic circulation variability
ONI	Oceanic Niño Index	ENSO indicator
AO	Arctic Oscillation	Arctic atmospheric circulation variability
ONI is a three-month running-mean index. Consecutive ONI observations are therefore temporally overlapping and should not be interpreted as fully independent observations.
4. Statistical methodology
4.1. Descriptive statistics
The descriptive assessment uses the mean, standard deviation, minimum, maximum and coefficient of variation.
\[
CV = \frac{SD}{Mean}\times 100
\]
The coefficient of variation is used to compare relative precipitation variability among provinces. Because precipitation is non-negative and can be strongly skewed, CV should not be interpreted as a complete description of its distribution.
4.2. Climate anomalies
Anomalies are evaluated relative to the corresponding climatological reference. Calendar-month anomaly calculation is important because it reduces the influence of the annual seasonal cycle in monthly teleconnection analyses.
4.3. Mann–Kendall trend test and Sen's slope
The Mann–Kendall test evaluates monotonic trend direction and statistical significance. Sen's slope estimates the median rate of change. Annual temperature trends are reported in °C per decade.
4.4. Partial correlation
For each climate anomaly, the partial correlation between one index and the climate variable is estimated while controlling for the other two indices.

The three models are:
- NAO controlling for ONI and AO.
- ONI controlling for NAO and AO.
- AO controlling for NAO and ONI.
The workbook reports zero-order correlations, partial correlations, confidence limits, p-values and FDR-adjusted p-values. The partial correlation is the principal quantity used to describe the index-specific association after statistical control.
4.5. Temporal correlation stability
Correlation coefficients from P1 and P2 are compared using Fisher's z transformation. The reported difference is:
\[
\Delta r = r_{P2}-r_{P1}
\]
The FDR-adjusted Fisher p-value is used to identify statistically significant changes between periods. A significant difference between two correlations does not necessarily imply that both individual period-specific correlations are significant.
4.6. Regression-slope stability
The Stage 11 workbook also reports period-specific regression coefficients, their standard errors, the coefficient difference and FDR-adjusted p-values. These tests evaluate whether the estimated statistical association expressed by the regression slope changes between P1 and P2.
4.7. Atmospheric phase composites
Stage 12 compares phase-specific means for ENSO, NAO and AO. The opposing-phase contrasts are:
- El Niño minus La Niña.
- NAO Positive minus NAO Negative.
- AO Positive minus AO Negative.
The workbook reports Welch's t-test, Wilcoxon p-values, Cohen's d and FDR-adjusted Welch p-values. The sign of the mean difference follows the contrast order shown above.
4.8. Multiple-testing correction
The Benjamini–Hochberg false discovery rate (FDR) procedure is used in the supplied results. Unless otherwise stated, statistical significance is evaluated at:
\[
p_{FDR}<0.05
\]
5. Results
5.1. Regional descriptive statistics
The following values are from the previously supplied Stage 3 overall-statistics results. Each province has 540 monthly observations.
Province	T2M mean (°C)	T2M SD	T2M min	T2M max	PRE mean (mm/day)	PRE SD	PRE max	PRE CV (%)
Adıyaman	10.78	9.57	-7.56	27.30	1.10	1.07	6.99	97.09
Batman	15.88	10.47	-2.65	33.08	1.34	1.29	7.00	96.62
Diyarbakır	15.23	10.52	-3.69	32.67	1.29	1.23	6.69	95.87
Gaziantep	15.47	9.44	-0.96	31.29	1.18	1.23	6.90	104.86
Kilis	16.98	8.59	1.52	31.20	1.33	1.27	7.17	95.19
Mardin	15.30	10.27	-2.93	32.23	1.07	1.10	5.63	103.06
Şanlıurfa	17.52	9.97	0.32	34.18	0.94	1.08	7.61	114.73
Siirt	14.94	10.37	-3.54	32.13	1.32	1.27	6.88	96.33
Şırnak	14.61	10.22	-2.79	31.76	1.13	1.15	5.80	101.88
Interpretation
Şanlıurfa has the highest reported mean temperature (17.52 °C), while Adıyaman has the lowest (10.78 °C). The highest reported mean precipitation rate is found in Batman (1.34 mm/day), closely followed by Kilis (1.33 mm/day) and Siirt (1.32 mm/day). Şanlıurfa has the lowest mean precipitation rate (0.94 mm/day).

Precipitation CV ranges from 95.19% in Kilis to 114.73% in Şanlıurfa. The difference of 19.54 percentage points indicates that relative precipitation variability is not spatially uniform. Şanlıurfa's high CV is consistent with a comparatively variable precipitation regime relative to its mean, although CV alone does not identify the timing or persistence of dry and wet periods.
5.2. Annual temperature trends across all provinces
5.2.1. Maximum temperature
Province	Sen slope (°C/decade)	95% CI lower	95% CI upper	FDR p
Adıyaman	+0.351	+0.098	+0.575	0.0111
Batman	+0.417	+0.208	+0.628	0.000069
Diyarbakır	+0.421	+0.212	+0.656	0.000581
Gaziantep	+0.446	+0.263	+0.660	0.000070
Kilis	+0.463	+0.267	+0.672	0.000108
Mardin	+0.451	+0.241	+0.638	0.000037
Şanlıurfa	+0.374	+0.167	+0.567	0.0011
Siirt	+0.382	+0.192	+0.605	0.000131
Şırnak	+0.461	+0.259	+0.662	0.000034
All nine maximum-temperature trends are positive and FDR-significant. The strongest estimated trend is in Kilis (+0.463 °C/decade), closely followed by Şırnak (+0.461 °C/decade). Adıyaman has the lowest estimated rate (+0.351 °C/decade). Every reported 95% confidence interval is above zero.
5.2.2. Minimum temperature
Province	Sen slope (°C/decade)	95% CI lower	95% CI upper	FDR p
Adıyaman	+0.328	+0.046	+0.591	0.0327
Batman	+0.331	+0.070	+0.564	0.0120
Diyarbakır	+0.367	+0.125	+0.616	0.0042
Gaziantep	+0.350	+0.186	+0.520	0.000325
Kilis	+0.418	+0.264	+0.533	0.000034
Mardin	+0.343	+0.119	+0.552	0.0075
Şanlıurfa	+0.396	+0.216	+0.579	0.000332
Siirt	+0.401	+0.140	+0.639	0.0035
Şırnak	+0.356	+0.148	+0.544	0.0014
Minimum-temperature trends are positive and FDR-significant in all nine provinces. Kilis has the highest estimated rate (+0.418 °C/decade), while Adıyaman has the lowest (+0.328 °C/decade).
5.2.3. Daytime–nighttime trend contrast
Province	Tmax slope	Tmin slope	Tmax − Tmin	Larger estimated trend
Adıyaman	0.351	0.328	+0.023	Tmax
Batman	0.417	0.331	+0.086	Tmax
Diyarbakır	0.421	0.367	+0.054	Tmax
Gaziantep	0.446	0.350	+0.096	Tmax
Kilis	0.463	0.418	+0.045	Tmax
Mardin	0.451	0.343	+0.108	Tmax
Şanlıurfa	0.374	0.396	-0.022	Tmin
Siirt	0.382	0.401	-0.019	Tmin
Şırnak	0.461	0.356	+0.105	Tmax
The estimated maximum-temperature trend exceeds the minimum-temperature trend in seven provinces. The largest difference is in Mardin (+0.108 °C/decade), followed by Şırnak (+0.105) and Gaziantep (+0.096). Minimum-temperature trends are slightly larger in Şanlıurfa and Siirt. These are descriptive differences between Sen slopes; no formal test of the difference between paired maximum- and minimum-temperature trends was supplied.
5.3. Stage 10: province-level partial correlations
The Stage 10 workbook contains 108 partial-correlation estimates: nine provinces × four climate variables × three teleconnection indices. Each estimate is based on 540 observations. The partial correlation controls for the other two indices.
5.3.1. Regional summary
Climate variable	Index	Mean zero-order r	Mean partial r	Provinces significant after FDR
Mean temperature anomaly	NAO	-0.2198	-0.1203	9/9
Mean temperature anomaly	ONI	-0.1273	-0.1317	9/9
Mean temperature anomaly	AO	-0.2041	-0.1059	9/9
Maximum temperature anomaly	NAO	-0.1665	-0.1028	7/9
Maximum temperature anomaly	ONI	-0.1612	-0.1624	9/9
Maximum temperature anomaly	AO	-0.1322	-0.0559	1/9
Minimum temperature anomaly	NAO	-0.1318	-0.0417	0/9
Minimum temperature anomaly	ONI	-0.0580	-0.0626	0/9
Minimum temperature anomaly	AO	-0.1643	-0.1130	6/9
Precipitation anomaly	NAO	-0.0131	+0.0367	0/9
Precipitation anomaly	ONI	+0.1516	+0.1466	7/9
Precipitation anomaly	AO	-0.0860	-0.0873	2/9
Regional interpretation
The mean-temperature anomaly results are the most spatially consistent: all nine provinces show FDR-significant partial correlations with NAO, ONI and AO. The mean partial correlation is negative for all three indices, with the largest absolute regional mean for ONI (-0.1317), followed by NAO (-0.1203) and AO (-0.1059).

For maximum-temperature anomalies, ONI is significant in all nine provinces and has a mean partial correlation of -0.1624. NAO is significant in seven provinces, while AO is significant in only one. This indicates that, within the supplied partial-correlation framework, ONI has the most spatially consistent association with maximum-temperature anomalies.

Minimum-temperature anomalies show a different pattern. No province has an FDR-significant partial correlation with NAO or ONI, whereas AO is significant in six provinces. This distinction suggests that the index-specific statistical relationships differ between maximum and minimum temperature.

For precipitation anomalies, ONI is the most spatially consistent index: seven of nine provinces have significant partial correlations, and the regional mean partial correlation is +0.1466. NAO is not FDR-significant in any province. AO is significant in two provinces. Thus, the supplied results identify ONI as the strongest regionally consistent partial correlate of precipitation anomalies.
5.3.2. Mean temperature anomaly: province-level partial correlations
Province	NAO partial r (FDR p)	ONI partial r (FDR p)	AO partial r (FDR p)
Adıyaman	-0.092* (0.0371)	-0.104* (0.0192)	-0.149** (0.0044)
Batman	-0.116* (0.0151)	-0.144** (0.0044)	-0.111* (0.0165)
Diyarbakır	-0.108* (0.0171)	-0.135** (0.0059)	-0.110* (0.0165)
Gaziantep	-0.128** (0.0073)	-0.111* (0.0165)	-0.090* (0.0378)
Kilis	-0.126** (0.0076)	-0.107* (0.0179)	-0.090* (0.0379)
Mardin	-0.129** (0.0073)	-0.142** (0.0044)	-0.106* (0.0179)
Şanlıurfa	-0.128** (0.0073)	-0.140** (0.0045)	-0.098* (0.0268)
Siirt	-0.114* (0.0157)	-0.143** (0.0044)	-0.110* (0.0165)
Şırnak	-0.142** (0.0044)	-0.161** (0.0044)	-0.090* (0.0378)
Maximum temperature anomaly: province-level partial correlations
Province	NAO partial r (FDR p)	ONI partial r (FDR p)	AO partial r (FDR p)
Adıyaman	-0.086 (0.0663)	-0.134** (0.0062)	-0.108* (0.0254)
Batman	-0.099* (0.0415)	-0.176*** (0.0002)	-0.068 (0.1401)
Diyarbakır	-0.093* (0.0498)	-0.197*** (5.45e-05)	-0.055 (0.2283)
Gaziantep	-0.113* (0.0230)	-0.111* (0.0230)	-0.032 (0.4760)
Kilis	-0.147** (0.0025)	-0.112* (0.0230)	-0.005 (0.9084)
Mardin	-0.095* (0.0477)	-0.192*** (5.45e-05)	-0.068 (0.1401)
Şanlıurfa	-0.112* (0.0230)	-0.153** (0.0016)	-0.037 (0.4285)
Siirt	-0.086 (0.0663)	-0.196*** (5.45e-05)	-0.074 (0.1149)
Şırnak	-0.095* (0.0477)	-0.191*** (5.45e-05)	-0.056 (0.2283)
Minimum temperature anomaly: province-level partial correlations
Province	NAO partial r (FDR p)	ONI partial r (FDR p)	AO partial r (FDR p)
Adıyaman	-0.011 (0.8024)	-0.086 (0.1400)	-0.142* (0.0262)
Batman	-0.043 (0.4180)	-0.070 (0.1842)	-0.120* (0.0282)
Diyarbakır	-0.021 (0.6829)	-0.069 (0.1842)	-0.128* (0.0282)
Gaziantep	-0.051 (0.3228)	-0.031 (0.5502)	-0.115* (0.0335)
Kilis	-0.067 (0.1948)	-0.016 (0.7358)	-0.091 (0.1183)
Mardin	-0.031 (0.5502)	-0.082 (0.1422)	-0.124* (0.0282)
Şanlıurfa	-0.053 (0.3228)	-0.052 (0.3228)	-0.084 (0.1400)
Siirt	-0.027 (0.5950)	-0.078 (0.1441)	-0.122* (0.0282)
Şırnak	-0.072 (0.1819)	-0.080 (0.1441)	-0.091 (0.1183)
Precipitation anomaly: province-level partial correlations
Province	NAO partial r (FDR p)	ONI partial r (FDR p)	AO partial r (FDR p)
Adıyaman	+0.034 (0.4918)	+0.136** (0.0053)	-0.056 (0.2882)
Batman	+0.025 (0.5869)	+0.164** (0.0012)	-0.080 (0.1451)
Diyarbakır	+0.022 (0.6163)	+0.184*** (0.0002)	-0.063 (0.2249)
Gaziantep	+0.033 (0.4918)	+0.093 (0.0849)	-0.123* (0.0128)
Kilis	+0.050 (0.3557)	+0.077 (0.1451)	-0.159** (0.0012)
Mardin	+0.043 (0.3963)	+0.200*** (8.35e-05)	-0.074 (0.1547)
Şanlıurfa	+0.045 (0.3861)	+0.151** (0.0017)	-0.078 (0.1451)
Siirt	+0.032 (0.4918)	+0.160** (0.0012)	-0.073 (0.1547)
Şırnak	+0.047 (0.3682)	+0.156** (0.0013)	-0.079 (0.1451)
Asterisks denote FDR-adjusted significance: * p < 0.05, ** p < 0.01, *** p < 0.001. Values are partial correlations, not zero-order correlations.
5.3.3. Province-specific interpretation of partial-correlation significance
The following list identifies the indices with FDR-significant partial correlations for each province. The exact coefficients and adjusted p-values are provided in the four preceding tables.
Province	Mean temperature	Maximum temperature	Minimum temperature	Precipitation
Adıyaman	NAO, ONI, AO	ONI, AO	AO	ONI
Batman	NAO, ONI, AO	NAO, ONI	AO	ONI
Diyarbakır	NAO, ONI, AO	NAO, ONI	AO	ONI
Gaziantep	NAO, ONI, AO	NAO, ONI	AO	AO
Kilis	NAO, ONI, AO	NAO, ONI	None	AO
Mardin	NAO, ONI, AO	NAO, ONI	AO	ONI
Şanlıurfa	NAO, ONI, AO	NAO, ONI	None	ONI
Siirt	NAO, ONI, AO	ONI	AO	ONI
Şırnak	NAO, ONI, AO	NAO, ONI	None	ONI
This province-level pattern clarifies the regional summary. ONI is significant for precipitation in eight provinces? No: the supplied workbook identifies seven provinces; Gaziantep and Kilis are the exceptions. Gaziantep and Kilis instead show significant AO partial correlations for precipitation. For maximum temperature, ONI is significant in all nine provinces, while NAO is significant in seven and AO in Adıyaman only. For minimum temperature, AO is significant in six provinces; NAO and ONI are not significant in any province after FDR adjustment.

Figure 1. Partial correlations between NAO, ONI and AO and four regional climate anomalies. The other two indices are controlled in each partial-correlation estimate. The figure highlights the stronger regional consistency of mean-temperature relationships and ONI–precipitation associations.
5.4. Stage 11: temporal stability of teleconnection correlations
The temporal-stability workbook contains 108 comparisons for each of the correlation and regression-slope analyses. P1 contains 264 observations (1981–2002), and P2 contains 276 observations (2003–2025).
5.4.1. Regional shift summary
Variable	Index	Mean r P1	Mean r P2	Mean Δr	Strengthened	Weakened	Reversed	Stable
T2M anomaly	NAO	-0.2154	-0.2001	+0.0153	0	0	0	9
T2M anomaly	ONI	-0.2560	+0.0125	+0.2685	0	2	7	0
T2M anomaly	AO	-0.1971	-0.2297	-0.0326	0	0	0	9
Tmax anomaly	NAO	-0.1629	-0.1464	+0.0165	0	0	0	9
Tmax anomaly	ONI	-0.2037	-0.1179	+0.0858	0	0	0	9
Tmax anomaly	AO	-0.0776	-0.1872	-0.1097	0	0	0	9
Tmin anomaly	NAO	-0.1045	-0.1393	-0.0348	0	0	0	9
Tmin anomaly	ONI	-0.1214	+0.0186	+0.1400	0	0	1	8
Tmin anomaly	AO	-0.1885	-0.1450	+0.0435	0	0	0	9
Precipitation anomaly	NAO	-0.1576	+0.0993	+0.2569	0	0	9	0
Precipitation anomaly	ONI	+0.0693	+0.2291	+0.1598	5	0	0	4
Precipitation anomaly	AO	-0.2039	+0.0025	+0.2064	0	3	4	2
Interpretation
The strongest region-wide correlation change is observed for mean-temperature anomalies and ONI. The mean correlation changes from -0.2560 in P1 to +0.0125 in P2, with seven provinces classified as sign reversals and two as weakened relationships.

Precipitation–NAO relationships show a consistent direction change: all nine provinces are classified as sign reversals. The regional mean correlation changes from -0.1576 to +0.0993.

Precipitation–ONI relationships strengthen in five provinces and remain stable in four. The mean correlation increases from +0.0693 to +0.2291.

Precipitation–AO relationships are more heterogeneous: four provinces exhibit sign reversals, three weakened relationships and two stable relationships.

By contrast, the summary classification reports stable relationships across all nine provinces for maximum-temperature anomalies with NAO, ONI and AO, and for mean-temperature anomalies with NAO and AO.
5.4.2. Province-level correlation stability: all 108 comparisons
The following table reports the exact province-level correlation coefficients and FDR-adjusted tests from Stage 11. The difference is calculated as P2 minus P1.
Province	Variable	Index	r P1	r P2	Δr	FDR p	Classification
Adıyaman	T2M_anom	AO	-0.242	-0.249	-0.008	0.9769	Stable (ns)
Adıyaman	T2M_anom	NAO	-0.201	-0.205	-0.004	0.9769	Stable (ns)
Adıyaman	T2M_anom	ONI	-0.212	+0.034	+0.246	0.0136	Sign reversal
Adıyaman	T2M_MAX_anom	AO	-0.156	-0.215	-0.059	0.7666	Stable (ns)
Adıyaman	T2M_MAX_anom	NAO	-0.178	-0.166	+0.013	0.9923	Stable (ns)
Adıyaman	T2M_MAX_anom	ONI	-0.127	-0.128	-0.001	0.9923	Stable (ns)
Adıyaman	T2M_MIN_anom	AO	-0.204	-0.153	+0.051	0.8221	Stable (ns)
Adıyaman	T2M_MIN_anom	NAO	-0.085	-0.129	-0.045	0.8221	Stable (ns)
Adıyaman	T2M_MIN_anom	ONI	-0.167	+0.024	+0.191	0.5111	Sign reversal
Adıyaman	PRECTOTCORR_anom	AO	-0.176	+0.032	+0.209	0.0275	Sign reversal
Adıyaman	PRECTOTCORR_anom	NAO	-0.195	+0.139	+0.334	0.0013	Sign reversal
Adıyaman	PRECTOTCORR_anom	ONI	+0.036	+0.225	+0.190	0.0401	Strengthened
Batman	T2M_anom	AO	-0.194	-0.237	-0.043	0.9769	Stable (ns)
Batman	T2M_anom	NAO	-0.218	-0.193	+0.025	0.9769	Stable (ns)
Batman	T2M_anom	ONI	-0.268	+0.000	+0.269	0.0065	Sign reversal
Batman	T2M_MAX_anom	AO	-0.097	-0.194	-0.097	0.5892	Stable (ns)
Batman	T2M_MAX_anom	NAO	-0.166	-0.150	+0.016	0.9923	Stable (ns)
Batman	T2M_MAX_anom	ONI	-0.227	-0.120	+0.106	0.5892	Stable (ns)
Batman	T2M_MIN_anom	AO	-0.197	-0.153	+0.043	0.8221	Stable (ns)
Batman	T2M_MIN_anom	NAO	-0.125	-0.135	-0.010	0.9573	Stable (ns)
Batman	T2M_MIN_anom	ONI	-0.139	+0.021	+0.160	0.5111	Stable (ns)
Batman	PRECTOTCORR_anom	AO	-0.179	-0.011	+0.168	0.0631	Weakened
Batman	PRECTOTCORR_anom	NAO	-0.131	+0.078	+0.209	0.0275	Sign reversal
Batman	PRECTOTCORR_anom	ONI	+0.087	+0.252	+0.166	0.0631	Strengthened
Diyarbakır	T2M_anom	AO	-0.197	-0.222	-0.025	0.9769	Stable (ns)
Diyarbakır	T2M_anom	NAO	-0.194	-0.196	-0.002	0.9769	Stable (ns)
Diyarbakır	T2M_anom	ONI	-0.261	+0.017	+0.278	0.0065	Sign reversal
Diyarbakır	T2M_MAX_anom	AO	-0.083	-0.166	-0.083	0.6343	Stable (ns)
Diyarbakır	T2M_MAX_anom	NAO	-0.139	-0.143	-0.004	0.9923	Stable (ns)
Diyarbakır	T2M_MAX_anom	ONI	-0.239	-0.151	+0.088	0.6063	Stable (ns)
Diyarbakır	T2M_MIN_anom	AO	-0.189	-0.150	+0.039	0.8281	Stable (ns)
Diyarbakır	T2M_MIN_anom	NAO	-0.084	-0.131	-0.047	0.8221	Stable (ns)
Diyarbakır	T2M_MIN_anom	ONI	-0.129	+0.017	+0.146	0.5111	Stable (ns)
Diyarbakır	PRECTOTCORR_anom	AO	-0.158	+0.008	+0.166	0.0650	Stable (ns)
Diyarbakır	PRECTOTCORR_anom	NAO	-0.148	+0.100	+0.248	0.0178	Sign reversal
Diyarbakır	PRECTOTCORR_anom	ONI	+0.125	+0.249	+0.124	0.1492	Stable (ns)
Gaziantep	T2M_anom	AO	-0.195	-0.207	-0.012	0.9769	Stable (ns)
Gaziantep	T2M_anom	NAO	-0.209	-0.203	+0.007	0.9769	Stable (ns)
Gaziantep	T2M_anom	ONI	-0.251	+0.045	+0.295	0.0065	Sign reversal
Gaziantep	T2M_MAX_anom	AO	-0.051	-0.174	-0.123	0.5892	Stable (ns)
Gaziantep	T2M_MAX_anom	NAO	-0.159	-0.142	+0.017	0.9923	Stable (ns)
Gaziantep	T2M_MAX_anom	ONI	-0.168	-0.055	+0.113	0.5892	Stable (ns)
Gaziantep	T2M_MIN_anom	AO	-0.212	-0.144	+0.068	0.8221	Stable (ns)
Gaziantep	T2M_MIN_anom	NAO	-0.107	-0.158	-0.052	0.8221	Stable (ns)
Gaziantep	T2M_MIN_anom	ONI	-0.079	+0.036	+0.115	0.6215	Stable (ns)
Gaziantep	PRECTOTCORR_anom	AO	-0.275	-0.017	+0.257	0.0121	Weakened
Gaziantep	PRECTOTCORR_anom	NAO	-0.219	+0.086	+0.304	0.0034	Sign reversal
Gaziantep	PRECTOTCORR_anom	ONI	+0.035	+0.157	+0.122	0.1596	Stable (ns)
Kilis	T2M_anom	AO	-0.190	-0.208	-0.018	0.9769	Stable (ns)
Kilis	T2M_anom	NAO	-0.221	-0.188	+0.034	0.9769	Stable (ns)
Kilis	T2M_anom	ONI	-0.255	+0.060	+0.315	0.0057	Sign reversal
Kilis	T2M_MAX_anom	AO	-0.045	-0.162	-0.117	0.5892	Stable (ns)
Kilis	T2M_MAX_anom	NAO	-0.194	-0.155	+0.039	0.9155	Stable (ns)
Kilis	T2M_MAX_anom	ONI	-0.165	-0.062	+0.103	0.5892	Stable (ns)
Kilis	T2M_MIN_anom	AO	-0.198	-0.125	+0.073	0.8221	Stable (ns)
Kilis	T2M_MIN_anom	NAO	-0.097	-0.168	-0.071	0.8221	Stable (ns)
Kilis	T2M_MIN_anom	ONI	-0.054	+0.038	+0.092	0.7813	Stable (ns)
Kilis	PRECTOTCORR_anom	AO	-0.279	-0.069	+0.210	0.0275	Weakened
Kilis	PRECTOTCORR_anom	NAO	-0.202	+0.071	+0.273	0.0098	Sign reversal
Kilis	PRECTOTCORR_anom	ONI	+0.050	+0.120	+0.070	0.4144	Stable (ns)
Mardin	T2M_anom	AO	-0.195	-0.245	-0.049	0.9769	Stable (ns)
Mardin	T2M_anom	NAO	-0.227	-0.208	+0.019	0.9769	Stable (ns)
Mardin	T2M_anom	ONI	-0.266	+0.004	+0.270	0.0065	Sign reversal
Mardin	T2M_MAX_anom	AO	-0.069	-0.215	-0.146	0.5892	Stable (ns)
Mardin	T2M_MAX_anom	NAO	-0.155	-0.148	+0.007	0.9923	Stable (ns)
Mardin	T2M_MAX_anom	ONI	-0.228	-0.150	+0.078	0.6344	Stable (ns)
Mardin	T2M_MIN_anom	AO	-0.200	-0.143	+0.057	0.8221	Stable (ns)
Mardin	T2M_MIN_anom	NAO	-0.112	-0.124	-0.012	0.9573	Stable (ns)
Mardin	T2M_MIN_anom	ONI	-0.141	+0.003	+0.144	0.5111	Stable (ns)
Mardin	PRECTOTCORR_anom	AO	-0.193	+0.040	+0.233	0.0194	Sign reversal
Mardin	PRECTOTCORR_anom	NAO	-0.126	+0.112	+0.237	0.0194	Sign reversal
Mardin	PRECTOTCORR_anom	ONI	+0.107	+0.297	+0.190	0.0366	Strengthened
Şanlıurfa	T2M_anom	AO	-0.188	-0.229	-0.041	0.9769	Stable (ns)
Şanlıurfa	T2M_anom	NAO	-0.208	-0.214	-0.006	0.9769	Stable (ns)
Şanlıurfa	T2M_anom	ONI	-0.269	+0.009	+0.278	0.0065	Sign reversal
Şanlıurfa	T2M_MAX_anom	AO	-0.049	-0.178	-0.129	0.5892	Stable (ns)
Şanlıurfa	T2M_MAX_anom	NAO	-0.158	-0.148	+0.010	0.9923	Stable (ns)
Şanlıurfa	T2M_MAX_anom	ONI	-0.190	-0.118	+0.072	0.6612	Stable (ns)
Şanlıurfa	T2M_MIN_anom	AO	-0.162	-0.119	+0.043	0.8221	Stable (ns)
Şanlıurfa	T2M_MIN_anom	NAO	-0.064	-0.160	-0.096	0.7813	Stable (ns)
Şanlıurfa	T2M_MIN_anom	ONI	-0.102	+0.017	+0.119	0.6215	Stable (ns)
Şanlıurfa	PRECTOTCORR_anom	AO	-0.221	+0.017	+0.238	0.0194	Sign reversal
Şanlıurfa	PRECTOTCORR_anom	NAO	-0.210	+0.135	+0.345	0.0013	Sign reversal
Şanlıurfa	PRECTOTCORR_anom	ONI	+0.074	+0.225	+0.151	0.0828	Stable (ns)
Siirt	T2M_anom	AO	-0.193	-0.234	-0.040	0.9769	Stable (ns)
Siirt	T2M_anom	NAO	-0.221	-0.184	+0.037	0.9769	Stable (ns)
Siirt	T2M_anom	ONI	-0.256	-0.012	+0.244	0.0136	Weakened
Siirt	T2M_MAX_anom	AO	-0.088	-0.194	-0.106	0.5892	Stable (ns)
Siirt	T2M_MAX_anom	NAO	-0.168	-0.127	+0.041	0.9155	Stable (ns)
Siirt	T2M_MAX_anom	ONI	-0.253	-0.133	+0.120	0.5892	Stable (ns)
Siirt	T2M_MIN_anom	AO	-0.169	-0.164	+0.004	0.9588	Stable (ns)
Siirt	T2M_MIN_anom	NAO	-0.127	-0.099	+0.028	0.9137	Stable (ns)
Siirt	T2M_MIN_anom	ONI	-0.149	+0.019	+0.167	0.5111	Stable (ns)
Siirt	PRECTOTCORR_anom	AO	-0.166	-0.002	+0.164	0.0651	Stable (ns)
Siirt	PRECTOTCORR_anom	NAO	-0.099	+0.078	+0.177	0.0580	Sign reversal
Siirt	PRECTOTCORR_anom	ONI	+0.058	+0.267	+0.209	0.0275	Strengthened
Şırnak	T2M_anom	AO	-0.181	-0.238	-0.058	0.9769	Stable (ns)
Şırnak	T2M_anom	NAO	-0.238	-0.209	+0.029	0.9769	Stable (ns)
Şırnak	T2M_anom	ONI	-0.265	-0.045	+0.221	0.0261	Weakened
Şırnak	T2M_MAX_anom	AO	-0.060	-0.188	-0.128	0.5892	Stable (ns)
Şırnak	T2M_MAX_anom	NAO	-0.149	-0.138	+0.011	0.9923	Stable (ns)
Şırnak	T2M_MAX_anom	ONI	-0.238	-0.144	+0.094	0.5892	Stable (ns)
Şırnak	T2M_MIN_anom	AO	-0.166	-0.154	+0.013	0.9573	Stable (ns)
Şırnak	T2M_MIN_anom	NAO	-0.140	-0.149	-0.008	0.9573	Stable (ns)
Şırnak	T2M_MIN_anom	ONI	-0.133	-0.008	+0.125	0.6215	Stable (ns)
Şırnak	PRECTOTCORR_anom	AO	-0.188	+0.024	+0.212	0.0275	Sign reversal
Şırnak	PRECTOTCORR_anom	NAO	-0.089	+0.096	+0.185	0.0482	Sign reversal
Şırnak	PRECTOTCORR_anom	ONI	+0.052	+0.269	+0.217	0.0263	Strengthened
5.4.3. FDR-significant correlation shifts
A total of 27 province-variable-index relationships have FDR-adjusted Fisher p-values below 0.05. They are listed below; all other comparisons are retained in the complete table above but do not meet the specified FDR threshold.
Province	Variable	Index	r P1	r P2	Δr	Fisher z	FDR p	Classification
Adıyaman	PRECTOTCORR_anom	AO	-0.176	+0.032	+0.209	+2.431	0.0275	Sign reversal
Gaziantep	PRECTOTCORR_anom	AO	-0.275	-0.017	+0.257	+3.056	0.0121	Weakened
Kilis	PRECTOTCORR_anom	AO	-0.279	-0.069	+0.210	+2.517	0.0275	Weakened
Mardin	PRECTOTCORR_anom	AO	-0.193	+0.040	+0.233	+2.723	0.0194	Sign reversal
Şanlıurfa	PRECTOTCORR_anom	AO	-0.221	+0.017	+0.238	+2.792	0.0194	Sign reversal
Şırnak	PRECTOTCORR_anom	AO	-0.188	+0.024	+0.212	+2.470	0.0275	Sign reversal
Adıyaman	PRECTOTCORR_anom	NAO	-0.195	+0.139	+0.334	+3.894	0.0013	Sign reversal
Batman	PRECTOTCORR_anom	NAO	-0.131	+0.078	+0.209	+2.425	0.0275	Sign reversal
Diyarbakır	PRECTOTCORR_anom	NAO	-0.148	+0.100	+0.248	+2.881	0.0178	Sign reversal
Gaziantep	PRECTOTCORR_anom	NAO	-0.219	+0.086	+0.304	+3.559	0.0034	Sign reversal
Kilis	PRECTOTCORR_anom	NAO	-0.202	+0.071	+0.273	+3.185	0.0098	Sign reversal
Mardin	PRECTOTCORR_anom	NAO	-0.126	+0.112	+0.237	+2.755	0.0194	Sign reversal
Şanlıurfa	PRECTOTCORR_anom	NAO	-0.210	+0.135	+0.345	+4.036	0.0013	Sign reversal
Şırnak	PRECTOTCORR_anom	NAO	-0.089	+0.096	+0.185	+2.143	0.0482	Sign reversal
Adıyaman	PRECTOTCORR_anom	ONI	+0.036	+0.225	+0.190	+2.237	0.0401	Strengthened
Mardin	PRECTOTCORR_anom	ONI	+0.107	+0.297	+0.190	+2.296	0.0366	Strengthened
Siirt	PRECTOTCORR_anom	ONI	+0.058	+0.267	+0.209	+2.489	0.0275	Strengthened
Şırnak	PRECTOTCORR_anom	ONI	+0.052	+0.269	+0.217	+2.585	0.0263	Strengthened
Adıyaman	T2M_anom	ONI	-0.212	+0.034	+0.246	+2.877	0.0136	Sign reversal
Batman	T2M_anom	ONI	-0.268	+0.000	+0.269	+3.184	0.0065	Sign reversal
Diyarbakır	T2M_anom	ONI	-0.261	+0.017	+0.278	+3.285	0.0065	Sign reversal
Gaziantep	T2M_anom	ONI	-0.251	+0.045	+0.295	+3.475	0.0065	Sign reversal
Kilis	T2M_anom	ONI	-0.255	+0.060	+0.315	+3.707	0.0057	Sign reversal
Mardin	T2M_anom	ONI	-0.266	+0.004	+0.270	+3.198	0.0065	Sign reversal
Şanlıurfa	T2M_anom	ONI	-0.269	+0.009	+0.278	+3.287	0.0065	Sign reversal
Siirt	T2M_anom	ONI	-0.256	-0.012	+0.244	+2.891	0.0136	Weakened
Şırnak	T2M_anom	ONI	-0.265	-0.045	+0.221	+2.624	0.0261	Weakened
Province-level interpretation of significant correlation changes
Mean temperature anomaly–ONI: All nine provinces show a positive change in the correlation coefficient. Seven are classified as sign reversals: Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin and Şanlıurfa. Siirt and Şırnak remain negative in P2 but are substantially weaker. The largest Δr is observed in Kilis (+0.315), followed by Gaziantep (+0.295), Diyarbakır (+0.278) and Şanlıurfa (+0.278).

Precipitation anomaly–NAO: All nine provinces are classified as sign reversals in the shift summary, but eight reach FDR significance in the province-level Fisher tests. The significant cases are Adıyaman, Batman, Diyarbakır, Gaziantep, Kilis, Mardin, Şanlıurfa and Şırnak. Siirt is not included among the FDR-significant cases. The largest significant Δr is in Şanlıurfa (+0.345), followed by Adıyaman (+0.334) and Gaziantep (+0.304).

Precipitation anomaly–AO: Six provinces have FDR-significant correlation changes: Adıyaman, Gaziantep, Kilis, Mardin, Şanlıurfa and Şırnak. Four are classified as sign reversals and two as weakened relationships. Batman, Diyarbakır and Siirt do not meet the FDR significance threshold for this comparison.

Precipitation anomaly–ONI: Four provinces—Adıyaman, Mardin, Siirt and Şırnak—show FDR-significant strengthening. Their correlation coefficients remain positive and increase between P1 and P2.

Figure 2. Province-variable-index relationships with FDR-significant changes in correlation. Bars show Δr = r(P2) − r(P1). The sign and magnitude of the difference should be interpreted together with the original period-specific coefficients.

Figure 3. Number of FDR-significant temporal correlation changes in each province. This count describes the number of significant tests in the Stage 11 correlation-stability workbook; it is not a ranking of overall climatic sensitivity.
5.5. Stage 11: temporal stability of regression slopes
The slope-stability workbook tests whether the estimated regression coefficient linking each teleconnection index to each climate anomaly changed between P1 and P2.
5.5.1. Regional pattern
The most consistent slope changes concern mean-temperature anomalies and ONI: all nine provinces have FDR-significant changes in the ONI regression coefficient.

For precipitation anomalies, FDR-significant slope changes occur for:
- NAO in Adıyaman and Şanlıurfa.
- ONI in Adıyaman, Mardin, Şanlıurfa, Siirt and Şırnak.
No FDR-significant slope changes are reported for the maximum- or minimum-temperature anomaly models with NAO, ONI or AO, or for the mean-temperature anomaly models with NAO and AO.
5.5.2. All FDR-significant slope changes
Province	Variable	Index	Beta P1	Beta P2	Δ beta	Raw p	FDR p
Adıyaman	PRECTOTCORR_anom	NAO	-0.095	+0.145	+0.240	0.0031	0.0237
Şanlıurfa	PRECTOTCORR_anom	NAO	-0.079	+0.157	+0.236	0.0035	0.0237
Adıyaman	PRECTOTCORR_anom	ONI	+0.028	+0.257	+0.229	0.0052	0.0266
Mardin	PRECTOTCORR_anom	ONI	+0.087	+0.309	+0.222	0.0059	0.0266
Şanlıurfa	PRECTOTCORR_anom	ONI	+0.050	+0.264	+0.214	0.0087	0.0336
Siirt	PRECTOTCORR_anom	ONI	+0.047	+0.329	+0.281	0.0024	0.0237
Şırnak	PRECTOTCORR_anom	ONI	+0.036	+0.301	+0.264	0.0020	0.0237
Adıyaman	T2M_anom	ONI	-0.458	+0.064	+0.522	0.0031	0.0121
Batman	T2M_anom	ONI	-0.508	-0.007	+0.500	0.0020	0.0089
Diyarbakır	T2M_anom	ONI	-0.515	+0.027	+0.542	0.0010	0.0082
Gaziantep	T2M_anom	ONI	-0.449	+0.082	+0.531	0.0006	0.0082
Kilis	T2M_anom	ONI	-0.432	+0.104	+0.536	0.0003	0.0070
Mardin	T2M_anom	ONI	-0.490	+0.001	+0.491	0.0016	0.0087
Şanlıurfa	T2M_anom	ONI	-0.488	+0.012	+0.499	0.0012	0.0082
Siirt	T2M_anom	ONI	-0.470	-0.032	+0.438	0.0056	0.0189
Şırnak	T2M_anom	ONI	-0.454	-0.090	+0.364	0.0139	0.0418
Interpretation
For mean-temperature anomalies and ONI, all nine provinces show a shift from a negative P1 coefficient to a much weaker or positive P2 coefficient. The coefficient changes range from +0.364 in Şırnak to +0.542 in Diyarbakır. The largest change is in Diyarbakır (+0.542), followed by Kilis (+0.536), Gaziantep (+0.531) and Adıyaman (+0.522).

For precipitation anomalies and NAO, significant slope changes occur in Adıyaman and Şanlıurfa. In both provinces the coefficient changes from negative in P1 to positive in P2.

For precipitation anomalies and ONI, five provinces exhibit significant positive coefficient changes. Siirt has the largest Δ beta (+0.281), followed by Şırnak (+0.264), Adıyaman (+0.229), Mardin (+0.222) and Şanlıurfa (+0.214).

The correlation-stability and slope-stability analyses are complementary but not identical. A change in correlation magnitude and a change in a regression coefficient are related statistical properties, yet they need not yield identical significance decisions because the models, scales and uncertainty estimates differ.

Figure 10. FDR-significant differences in regression coefficients between P1 and P2. Positive values indicate a larger coefficient in P2 than P1.
5.6. Stage 12: atmospheric phase composites across all provinces
The Stage 12 workbook includes 486 province-level composite records and 135 province-level contrast tests. The composite results include six climate indicators for each province and atmospheric phase.
5.6.1. Regional composites across the full analysis sample
The following table summarizes the regional composite means in the Stage 12 Regional_Composites worksheet.
Regime	Phase	n	T2M anomaly (°C)	Tmax anomaly (°C)	Tmin anomaly (°C)	Precip. anomaly (mm/day)	Precip. anomaly (%)
ENSO	El Niño	1269	-0.310	-0.462	-0.185	+0.217	+15.45
ENSO	Neutral	2331	-0.042	-0.027	-0.085	-0.016	-1.02
ENSO	La Niña	1260	+0.391	+0.515	+0.344	-0.189	-13.67
NAO	Positive	1719	-0.335	-0.256	-0.320	-0.023	+2.12
NAO	Neutral	1737	-0.158	-0.197	-0.222	+0.029	+0.98
NAO	Negative	1404	+0.605	+0.557	+0.666	-0.008	-3.81
AO	Positive	1440	-0.424	-0.318	-0.622	-0.115	-14.30
AO	Neutral	2205	+0.113	+0.046	+0.244	+0.014	+3.75
AO	Negative	1215	+0.298	+0.293	+0.293	+0.111	+10.15
Interpretation of regional composites
ENSO: The El Niño composite has a mean temperature anomaly of -0.310 °C and a precipitation anomaly of +0.217 mm/day (+15.45%). The La Niña composite has a mean temperature anomaly of +0.391 °C and precipitation anomaly of -0.189 mm/day (-13.67%). Thus, the pooled regional composites show opposite-signed temperature and precipitation anomalies between El Niño and La Niña phases.

NAO: The NAO Negative composite has a mean temperature anomaly of +0.605 °C, while NAO Positive has -0.335 °C. The difference in the pooled mean temperature anomalies is +0.940 °C when expressed as Negative minus Positive. The precipitation anomaly means are much closer (-0.008 mm/day for NAO Negative and -0.023 mm/day for NAO Positive), indicating that the pooled precipitation contrast is comparatively small.

AO: AO Positive is associated with a pooled mean temperature anomaly of -0.424 °C, while AO Negative is associated with +0.298 °C. The pooled precipitation anomalies are -0.115 mm/day for AO Positive and +0.111 mm/day for AO Negative.

These composite means are descriptive. Statistical inference for opposing-phase differences is presented separately in the contrast-test section.
5.6.2. Province-level phase composites: mean temperature anomaly
The following tables report the mean temperature anomaly for each province under all three phases of each atmospheric regime.
ENSO phases
Province	El Niño (°C)	Neutral (°C)	La Niña (°C)
Adıyaman	-0.279	-0.044	+0.361
Batman	-0.324	-0.058	+0.434
Diyarbakır	-0.326	-0.053	+0.427
Gaziantep	-0.280	-0.027	+0.333
Kilis	-0.250	-0.029	+0.306
Mardin	-0.337	-0.045	+0.422
Şanlıurfa	-0.340	-0.039	+0.414
Siirt	-0.315	-0.045	+0.400
Şırnak	-0.344	-0.039	+0.419
NAO phases
Province	NAO Positive (°C)	NAO Neutral (°C)	NAO Negative (°C)
Adıyaman	-0.369	-0.189	+0.685
Batman	-0.327	-0.171	+0.613
Diyarbakır	-0.320	-0.175	+0.608
Gaziantep	-0.346	-0.133	+0.588
Kilis	-0.319	-0.123	+0.543
Mardin	-0.344	-0.156	+0.615
Şanlıurfa	-0.335	-0.150	+0.595
Siirt	-0.318	-0.169	+0.598
Şırnak	-0.334	-0.157	+0.603
AO phases
Province	AO Positive (°C)	AO Neutral (°C)	AO Negative (°C)
Adıyaman	-0.547	+0.136	+0.402
Batman	-0.456	+0.129	+0.305
Diyarbakır	-0.433	+0.118	+0.298
Gaziantep	-0.363	+0.089	+0.270
Kilis	-0.346	+0.083	+0.260
Mardin	-0.434	+0.118	+0.300
Şanlıurfa	-0.385	+0.099	+0.278
Siirt	-0.448	+0.129	+0.298
Şırnak	-0.407	+0.117	+0.270
5.6.3. Province-level phase composites: precipitation anomaly
ENSO phases
Province	El Niño (mm/day)	Neutral (mm/day)	La Niña (mm/day)
Adıyaman	+0.218	-0.017	-0.188
Batman	+0.236	-0.018	-0.203
Diyarbakır	+0.257	+0.001	-0.260
Gaziantep	+0.169	-0.001	-0.168
Kilis	+0.163	-0.017	-0.132
Mardin	+0.256	-0.018	-0.224
Şanlıurfa	+0.222	-0.016	-0.193
Siirt	+0.231	-0.033	-0.172
Şırnak	+0.201	-0.023	-0.160
NAO phases
Province	NAO Positive (mm/day)	NAO Neutral (mm/day)	NAO Negative (mm/day)
Adıyaman	+0.010	-0.017	+0.008
Batman	-0.047	+0.060	-0.016
Diyarbakır	-0.027	+0.012	+0.018
Gaziantep	-0.039	+0.018	+0.025
Kilis	-0.070	+0.069	-0.000
Mardin	-0.010	+0.028	-0.022
Şanlıurfa	+0.020	-0.020	+0.001
Siirt	-0.037	+0.071	-0.044
Şırnak	-0.005	+0.040	-0.043
AO phases
Province	AO Positive (mm/day)	AO Neutral (mm/day)	AO Negative (mm/day)
Adıyaman	-0.108	+0.027	+0.078
Batman	-0.104	-0.003	+0.128
Diyarbakır	-0.105	+0.005	+0.116
Gaziantep	-0.157	+0.030	+0.132
Kilis	-0.191	+0.042	+0.150
Mardin	-0.096	+0.003	+0.109
Şanlıurfa	-0.113	+0.028	+0.083
Siirt	-0.083	-0.003	+0.103
Şırnak	-0.082	+0.001	+0.096
5.6.4. Province-level precipitation percentage anomalies
ENSO phases
Province	El Niño (%)	Neutral (%)	La Niña (%)
Adıyaman	+22.66	-3.29	-16.74
Batman	+13.64	-0.30	-13.18
Diyarbakır	+15.86	+1.34	-18.44
Gaziantep	+15.08	+1.63	-18.20
Kilis	+13.24	-1.90	-9.82
Mardin	+16.17	+1.71	-19.46
Şanlıurfa	+18.47	-0.65	-17.40
Siirt	+13.61	-4.54	-5.30
Şırnak	+10.33	-3.22	-4.45
NAO phases
Province	NAO Positive (%)	NAO Neutral (%)	NAO Negative (%)
Adıyaman	+4.88	-7.15	+2.88
Batman	-0.18	+4.69	-5.58
Diyarbakır	+3.82	-3.30	-0.59
Gaziantep	+4.60	-2.04	-3.11
Kilis	+2.55	+1.77	-5.32
Mardin	+0.70	+3.60	-5.31
Şanlıurfa	+7.08	-4.12	-3.57
Siirt	-1.23	+7.80	-8.14
Şırnak	-3.15	+7.57	-5.51
AO phases
Province	AO Positive (%)	AO Neutral (%)	AO Negative (%)
Adıyaman	-10.57	+0.02	+12.49
Batman	-14.10	+5.74	+6.30
Diyarbakır	-11.06	+0.56	+12.10
Gaziantep	-16.06	+5.79	+8.52
Kilis	-13.24	+2.33	+11.46
Mardin	-14.20	+5.78	+6.34
Şanlıurfa	-17.58	+0.96	+19.10
Siirt	-14.18	+5.47	+6.89
Şırnak	-17.72	+7.07	+8.17
Interpretation of province-level composites
Across all nine provinces, mean temperature anomalies are negative during El Niño and positive during La Niña. The precipitation anomaly is positive during El Niño and negative during La Niña in every province. This directional consistency is an important regional feature of the supplied composite results.

For NAO, mean temperature anomalies are negative in the positive phase and positive in the negative phase in all nine provinces. Precipitation anomalies are comparatively small and show a less uniform pattern than temperature anomalies.

For AO, mean temperature anomalies are negative during AO Positive and positive during AO Negative in every province. Precipitation anomalies are negative during AO Positive and positive during AO Negative in all nine provinces. The magnitude of the precipitation percentage response differs among provinces, indicating spatial variability in relative precipitation response.

Figure 4. Province-level mean-temperature and precipitation anomalies under El Niño, neutral and La Niña phases. The figure shows the consistent sign contrast between El Niño and La Niña in the supplied province-level composites.

Figure 5. Province-level mean-temperature and precipitation anomalies under positive, neutral and negative NAO phases. Temperature contrasts are directionally consistent across the nine provinces, whereas precipitation responses are less uniform.

Figure 6. Province-level mean-temperature and precipitation anomalies under positive, neutral and negative AO phases. The positive and negative AO phases show opposite signs in the mean temperature and precipitation composites across the provinces.
5.7. Statistical contrasts between opposing atmospheric phases
The Stage 12 Contrast_Tests worksheet contains 135 province-level tests: nine provinces × three atmospheric regimes × five climate variables. The table below reports the mean difference, Cohen's d and FDR-adjusted Welch p-value for every test.

The contrast directions are:
- ENSO: El Niño minus La Niña.
- NAO: NAO Positive minus NAO Negative.
- AO: AO Positive minus AO Negative.
A negative difference therefore means that the first phase in the contrast has a lower mean than the second phase.
Province	Regime	Variable	n first	n second	Mean first	Mean second	Difference	Welch t	Raw p	Wilcoxon p	Cohen's d	FDR p
Adıyaman	AO	PRECTOTCORR_anom	160	135	-0.108	+0.078	-0.187	-2.026	0.0437	0.0124	-0.238	0.0562
Adıyaman	AO	PRE_pct_anom	160	135	-10.573	+12.489	-23.061	-2.559	0.0110	0.0027	-0.301	0.0124
Adıyaman	AO	T2M_MAX_anom	160	135	-0.474	+0.441	-0.916	-3.161	0.0017	0.0040	-0.364	0.0156
Adıyaman	AO	T2M_MIN_anom	160	135	-0.762	+0.398	-1.160	-3.097	0.0022	0.0026	-0.363	0.0075
Adıyaman	AO	T2M_anom	160	135	-0.547	+0.402	-0.949	-4.600	6.31e-06	1.79e-05	-0.531	5.68e-05
Adıyaman	ENSO	PRECTOTCORR_anom	141	140	+0.218	-0.188	+0.407	+3.745	0.0002	0.0002	+0.446	0.0005
Adıyaman	ENSO	PRE_pct_anom	141	140	+22.663	-16.744	+39.407	+4.064	6.46e-05	0.0002	+0.484	0.0006
Adıyaman	ENSO	T2M_MAX_anom	141	140	-0.495	+0.437	-0.933	-3.185	0.0016	0.0039	-0.380	0.0021
Adıyaman	ENSO	T2M_MIN_anom	141	140	-0.286	+0.374	-0.660	-1.783	0.0756	0.1241	-0.213	0.1367
Adıyaman	ENSO	T2M_anom	141	140	-0.279	+0.361	-0.640	-2.873	0.0044	0.0032	-0.343	0.0044
Adıyaman	NAO	PRECTOTCORR_anom	191	156	+0.010	+0.008	+0.002	+0.023	0.9814	0.4595	+0.002	0.9814
Adıyaman	NAO	PRE_pct_anom	191	156	+4.878	+2.880	+1.998	+0.192	0.8479	0.9987	+0.021	0.8479
Adıyaman	NAO	T2M_MAX_anom	191	156	-0.279	+0.663	-0.941	-3.865	0.0001	0.0003	-0.412	0.0006
Adıyaman	NAO	T2M_MIN_anom	191	156	-0.326	+0.666	-0.992	-3.035	0.0026	0.0016	-0.324	0.0029
Adıyaman	NAO	T2M_anom	191	156	-0.369	+0.685	-1.054	-5.654	3.30e-08	6.93e-08	-0.600	7.05e-08
Batman	AO	PRECTOTCORR_anom	160	135	-0.104	+0.128	-0.232	-2.048	0.0415	0.0312	-0.241	0.0562
Batman	AO	PRE_pct_anom	160	135	-14.101	+6.303	-20.403	-2.744	0.0065	0.0081	-0.325	0.0124
Batman	AO	T2M_MAX_anom	160	135	-0.366	+0.299	-0.665	-2.640	0.0087	0.0224	-0.303	0.0332
Batman	AO	T2M_MIN_anom	160	135	-0.807	+0.349	-1.156	-3.028	0.0027	0.0035	-0.354	0.0075
Batman	AO	T2M_anom	160	135	-0.456	+0.305	-0.761	-3.879	0.0001	0.0003	-0.446	0.0003
Batman	ENSO	PRECTOTCORR_anom	141	140	+0.236	-0.203	+0.439	+3.623	0.0003	0.0001	+0.432	0.0006
Batman	ENSO	PRE_pct_anom	141	140	+13.644	-13.180	+26.824	+3.058	0.0025	0.0046	+0.365	0.0044
Batman	ENSO	T2M_MAX_anom	141	140	-0.443	+0.549	-0.991	-3.745	0.0002	0.0015	-0.447	0.0003
Batman	ENSO	T2M_MIN_anom	141	140	-0.259	+0.363	-0.623	-1.591	0.1127	0.1979	-0.190	0.1449
Batman	ENSO	T2M_anom	141	140	-0.324	+0.434	-0.758	-3.554	0.0004	0.0012	-0.424	0.0009
Batman	NAO	PRECTOTCORR_anom	191	156	-0.047	-0.016	-0.031	-0.317	0.7513	0.4949	-0.034	0.9814
Batman	NAO	PRE_pct_anom	191	156	-0.179	-5.581	+5.402	+0.614	0.5398	0.8067	+0.065	0.8454
Batman	NAO	T2M_MAX_anom	191	156	-0.251	+0.543	-0.795	-3.499	0.0005	0.0025	-0.375	0.0010
Batman	NAO	T2M_MIN_anom	191	156	-0.343	+0.779	-1.122	-3.460	0.0006	0.0008	-0.367	0.0012
Batman	NAO	T2M_anom	191	156	-0.327	+0.613	-0.940	-5.355	1.57e-07	9.32e-07	-0.565	2.01e-07
Diyarbakır	AO	PRECTOTCORR_anom	160	135	-0.105	+0.116	-0.222	-2.032	0.0431	0.0466	-0.240	0.0562
Diyarbakır	AO	PRE_pct_anom	160	135	-11.058	+12.096	-23.154	-2.602	0.0098	0.0146	-0.307	0.0124
Diyarbakır	AO	T2M_MAX_anom	160	135	-0.282	+0.299	-0.581	-2.220	0.0272	0.0415	-0.255	0.0377
Diyarbakır	AO	T2M_MIN_anom	160	135	-0.699	+0.289	-0.989	-2.725	0.0068	0.0161	-0.317	0.0102
Diyarbakır	AO	T2M_anom	160	135	-0.433	+0.298	-0.731	-3.691	0.0003	0.0004	-0.425	0.0003
Diyarbakır	ENSO	PRECTOTCORR_anom	141	140	+0.257	-0.260	+0.516	+4.443	1.29e-05	1.38e-05	+0.530	5.80e-05
Diyarbakır	ENSO	PRE_pct_anom	141	140	+15.859	-18.442	+34.301	+3.824	0.0002	0.0004	+0.456	0.0007
Diyarbakır	ENSO	T2M_MAX_anom	141	140	-0.608	+0.605	-1.213	-4.511	9.52e-06	4.69e-05	-0.538	7.15e-05
Diyarbakır	ENSO	T2M_MIN_anom	141	140	-0.250	+0.409	-0.660	-1.784	0.0755	0.0986	-0.213	0.1367
Diyarbakır	ENSO	T2M_anom	141	140	-0.326	+0.427	-0.754	-3.522	0.0005	0.0008	-0.420	0.0009
Diyarbakır	NAO	PRECTOTCORR_anom	191	156	-0.027	+0.018	-0.045	-0.452	0.6516	0.6795	-0.048	0.9814
Diyarbakır	NAO	PRE_pct_anom	191	156	+3.824	-0.593	+4.417	+0.444	0.6575	0.9357	+0.047	0.8454
Diyarbakır	NAO	T2M_MAX_anom	191	156	-0.227	+0.512	-0.740	-3.200	0.0015	0.0079	-0.344	0.0015
Diyarbakır	NAO	T2M_MIN_anom	191	156	-0.350	+0.689	-1.039	-3.380	0.0008	0.0031	-0.357	0.0012
Diyarbakır	NAO	T2M_anom	191	156	-0.320	+0.608	-0.928	-5.199	3.44e-07	1.45e-06	-0.551	3.44e-07
Gaziantep	AO	PRECTOTCORR_anom	160	135	-0.157	+0.132	-0.289	-2.649	0.0086	0.0110	-0.314	0.0385
Gaziantep	AO	PRE_pct_anom	160	135	-16.061	+8.523	-24.584	-3.188	0.0016	0.0026	-0.378	0.0124
Gaziantep	AO	T2M_MAX_anom	160	135	-0.248	+0.287	-0.535	-2.163	0.0313	0.0328	-0.249	0.0377
Gaziantep	AO	T2M_MIN_anom	160	135	-0.443	+0.347	-0.790	-3.048	0.0025	0.0034	-0.357	0.0075
Gaziantep	AO	T2M_anom	160	135	-0.363	+0.270	-0.633	-3.555	0.0004	0.0003	-0.410	0.0004
Gaziantep	ENSO	PRECTOTCORR_anom	141	140	+0.169	-0.168	+0.337	+2.970	0.0032	0.0008	+0.354	0.0036
Gaziantep	ENSO	PRE_pct_anom	141	140	+15.080	-18.197	+33.277	+3.414	0.0007	0.0003	+0.407	0.0022
Gaziantep	ENSO	T2M_MAX_anom	141	140	-0.346	+0.350	-0.696	-2.669	0.0081	0.0087	-0.318	0.0081
Gaziantep	ENSO	T2M_MIN_anom	141	140	-0.051	+0.195	-0.246	-0.895	0.3714	0.2651	-0.107	0.4178
Gaziantep	ENSO	T2M_anom	141	140	-0.280	+0.333	-0.613	-3.114	0.0020	0.0010	-0.371	0.0026
Gaziantep	NAO	PRECTOTCORR_anom	191	156	-0.039	+0.025	-0.064	-0.663	0.5080	0.1631	-0.070	0.9814
Gaziantep	NAO	PRE_pct_anom	191	156	+4.598	-3.107	+7.704	+0.724	0.4695	0.5587	+0.077	0.8454
Gaziantep	NAO	T2M_MAX_anom	191	156	-0.229	+0.580	-0.810	-3.706	0.0002	0.0004	-0.398	0.0006
Gaziantep	NAO	T2M_MIN_anom	191	156	-0.334	+0.626	-0.960	-4.081	5.63e-05	7.35e-05	-0.441	0.0004
Gaziantep	NAO	T2M_anom	191	156	-0.346	+0.588	-0.934	-5.663	3.14e-08	2.93e-08	-0.602	7.05e-08
Kilis	AO	PRECTOTCORR_anom	160	135	-0.191	+0.150	-0.341	-3.062	0.0024	0.0057	-0.362	0.0218
Kilis	AO	PRE_pct_anom	160	135	-13.237	+11.457	-24.694	-2.652	0.0086	0.0080	-0.320	0.0124
Kilis	AO	T2M_MAX_anom	160	135	-0.201	+0.296	-0.496	-1.936	0.0538	0.0524	-0.224	0.0538
Kilis	AO	T2M_MIN_anom	160	135	-0.368	+0.251	-0.619	-2.478	0.0138	0.0229	-0.293	0.0155
Kilis	AO	T2M_anom	160	135	-0.346	+0.260	-0.606	-3.631	0.0003	0.0004	-0.418	0.0004
Kilis	ENSO	PRECTOTCORR_anom	141	140	+0.163	-0.132	+0.295	+2.607	0.0096	0.0081	+0.311	0.0096
Kilis	ENSO	PRE_pct_anom	141	140	+13.236	-9.825	+23.061	+2.712	0.0071	0.0096	+0.323	0.0107
Kilis	ENSO	T2M_MAX_anom	141	140	-0.315	+0.429	-0.744	-2.778	0.0058	0.0078	-0.331	0.0066
Kilis	ENSO	T2M_MIN_anom	141	140	+0.021	+0.216	-0.196	-0.772	0.4409	0.6125	-0.092	0.4409
Kilis	ENSO	T2M_anom	141	140	-0.250	+0.306	-0.556	-2.958	0.0034	0.0019	-0.353	0.0038
Kilis	NAO	PRECTOTCORR_anom	191	156	-0.070	-0.000	-0.070	-0.733	0.4641	0.1659	-0.077	0.9814
Kilis	NAO	PRE_pct_anom	191	156	+2.552	-5.319	+7.871	+0.838	0.4029	0.2878	+0.091	0.8454
Kilis	NAO	T2M_MAX_anom	191	156	-0.359	+0.617	-0.976	-4.315	2.11e-05	2.74e-05	-0.465	0.0002
Kilis	NAO	T2M_MIN_anom	191	156	-0.311	+0.556	-0.867	-3.813	0.0002	0.0002	-0.414	0.0005
Kilis	NAO	T2M_anom	191	156	-0.319	+0.543	-0.862	-5.572	5.10e-08	3.02e-08	-0.592	7.65e-08
Mardin	AO	PRECTOTCORR_anom	160	135	-0.096	+0.109	-0.205	-2.061	0.0403	0.0284	-0.243	0.0562
Mardin	AO	PRE_pct_anom	160	135	-14.203	+6.335	-20.538	-2.279	0.0234	0.0130	-0.269	0.0234
Mardin	AO	T2M_MAX_anom	160	135	-0.326	+0.249	-0.575	-2.210	0.0279	0.0698	-0.254	0.0377
Mardin	AO	T2M_MIN_anom	160	135	-0.619	+0.263	-0.882	-2.620	0.0093	0.0084	-0.307	0.0119
Mardin	AO	T2M_anom	160	135	-0.434	+0.300	-0.733	-3.877	0.0001	0.0002	-0.447	0.0003
Mardin	ENSO	PRECTOTCORR_anom	141	140	+0.256	-0.224	+0.480	+4.494	1.03e-05	4.37e-06	+0.536	5.80e-05
Mardin	ENSO	PRE_pct_anom	141	140	+16.169	-19.456	+35.625	+3.150	0.0018	0.0008	+0.375	0.0041
Mardin	ENSO	T2M_MAX_anom	141	140	-0.551	+0.601	-1.152	-4.393	1.59e-05	0.0001	-0.524	7.15e-05
Mardin	ENSO	T2M_MIN_anom	141	140	-0.236	+0.400	-0.636	-1.854	0.0648	0.0634	-0.221	0.1367
Mardin	ENSO	T2M_anom	141	140	-0.337	+0.422	-0.758	-3.691	0.0003	0.0006	-0.440	0.0008
Mardin	NAO	PRECTOTCORR_anom	191	156	-0.010	-0.022	+0.011	+0.136	0.8918	0.6666	+0.014	0.9814
Mardin	NAO	PRE_pct_anom	191	156	+0.702	-5.308	+6.010	+0.559	0.5766	0.5257	+0.060	0.8454
Mardin	NAO	T2M_MAX_anom	191	156	-0.267	+0.509	-0.776	-3.444	0.0006	0.0040	-0.370	0.0010
Mardin	NAO	T2M_MIN_anom	191	156	-0.370	+0.616	-0.985	-3.441	0.0007	0.0006	-0.367	0.0012
Mardin	NAO	T2M_anom	191	156	-0.344	+0.615	-0.959	-5.621	3.92e-08	1.65e-07	-0.595	7.05e-08
Şanlıurfa	AO	PRECTOTCORR_anom	160	135	-0.113	+0.083	-0.197	-2.161	0.0316	0.0089	-0.253	0.0562
Şanlıurfa	AO	PRE_pct_anom	160	135	-17.584	+19.096	-36.680	-2.801	0.0056	0.0013	-0.345	0.0124
Şanlıurfa	AO	T2M_MAX_anom	160	135	-0.250	+0.259	-0.509	-2.136	0.0335	0.0638	-0.246	0.0377
Şanlıurfa	AO	T2M_MIN_anom	160	135	-0.387	+0.189	-0.576	-2.305	0.0219	0.0375	-0.270	0.0219
Şanlıurfa	AO	T2M_anom	160	135	-0.385	+0.278	-0.663	-3.693	0.0003	0.0003	-0.426	0.0003
Şanlıurfa	ENSO	PRECTOTCORR_anom	141	140	+0.222	-0.193	+0.415	+3.787	0.0002	2.27e-05	+0.451	0.0005
Şanlıurfa	ENSO	PRE_pct_anom	141	140	+18.469	-17.395	+35.865	+2.624	0.0092	4.58e-05	+0.313	0.0118
Şanlıurfa	ENSO	T2M_MAX_anom	141	140	-0.447	+0.471	-0.918	-3.784	0.0002	0.0003	-0.451	0.0003
Şanlıurfa	ENSO	T2M_MIN_anom	141	140	-0.111	+0.357	-0.468	-1.793	0.0740	0.0530	-0.214	0.1367
Şanlıurfa	ENSO	T2M_anom	141	140	-0.340	+0.414	-0.754	-3.833	0.0002	0.0001	-0.457	0.0007
Şanlıurfa	NAO	PRECTOTCORR_anom	191	156	+0.020	+0.001	+0.019	+0.206	0.8373	0.3096	+0.021	0.9814
Şanlıurfa	NAO	PRE_pct_anom	191	156	+7.082	-3.570	+10.652	+0.868	0.3860	0.7204	+0.091	0.8454
Şanlıurfa	NAO	T2M_MAX_anom	191	156	-0.234	+0.543	-0.777	-3.686	0.0003	0.0011	-0.399	0.0006
Şanlıurfa	NAO	T2M_MIN_anom	191	156	-0.238	+0.545	-0.783	-3.321	0.0010	0.0004	-0.361	0.0013
Şanlıurfa	NAO	T2M_anom	191	156	-0.335	+0.595	-0.930	-5.633	3.68e-08	5.37e-08	-0.599	7.05e-08
Siirt	AO	PRECTOTCORR_anom	160	135	-0.083	+0.103	-0.186	-1.632	0.1039	0.0610	-0.191	0.1039
Siirt	AO	PRE_pct_anom	160	135	-14.184	+6.885	-21.069	-2.645	0.0087	0.0084	-0.316	0.0124
Siirt	AO	T2M_MAX_anom	160	135	-0.385	+0.278	-0.662	-2.557	0.0111	0.0471	-0.293	0.0332
Siirt	AO	T2M_MIN_anom	160	135	-0.802	+0.338	-1.140	-2.958	0.0034	0.0080	-0.343	0.0075
Siirt	AO	T2M_anom	160	135	-0.448	+0.298	-0.746	-3.878	0.0001	0.0004	-0.446	0.0003
Siirt	ENSO	PRECTOTCORR_anom	141	140	+0.231	-0.172	+0.403	+3.313	0.0010	0.0013	+0.395	0.0016
Siirt	ENSO	PRE_pct_anom	141	140	+13.613	-5.304	+18.917	+1.830	0.0683	0.0066	+0.218	0.0769
Siirt	ENSO	T2M_MAX_anom	141	140	-0.466	+0.605	-1.071	-4.023	7.42e-05	0.0008	-0.480	0.0002
Siirt	ENSO	T2M_MIN_anom	141	140	-0.267	+0.393	-0.660	-1.622	0.1060	0.1519	-0.193	0.1449
Siirt	ENSO	T2M_anom	141	140	-0.315	+0.400	-0.715	-3.362	0.0009	0.0019	-0.401	0.0013
Siirt	NAO	PRECTOTCORR_anom	191	156	-0.037	-0.044	+0.007	+0.074	0.9415	0.6922	+0.008	0.9814
Siirt	NAO	PRE_pct_anom	191	156	-1.234	-8.141	+6.908	+0.799	0.4247	0.5803	+0.085	0.8454
Siirt	NAO	T2M_MAX_anom	191	156	-0.230	+0.523	-0.754	-3.293	0.0011	0.0054	-0.352	0.0013
Siirt	NAO	T2M_MIN_anom	191	156	-0.275	+0.724	-0.999	-3.005	0.0029	0.0028	-0.317	0.0029
Siirt	NAO	T2M_anom	191	156	-0.318	+0.598	-0.916	-5.280	2.29e-07	1.37e-06	-0.557	2.58e-07
Şırnak	AO	PRECTOTCORR_anom	160	135	-0.082	+0.096	-0.177	-1.688	0.0926	0.0374	-0.198	0.1039
Şırnak	AO	PRE_pct_anom	160	135	-17.716	+8.174	-25.891	-2.892	0.0042	0.0076	-0.348	0.0124
Şırnak	AO	T2M_MAX_anom	160	135	-0.327	+0.229	-0.556	-2.167	0.0310	0.1015	-0.250	0.0377
Şırnak	AO	T2M_MIN_anom	160	135	-0.709	+0.219	-0.928	-2.729	0.0067	0.0149	-0.317	0.0102
Şırnak	AO	T2M_anom	160	135	-0.407	+0.270	-0.677	-3.721	0.0002	0.0005	-0.429	0.0003
Şırnak	ENSO	PRECTOTCORR_anom	141	140	+0.201	-0.160	+0.361	+3.204	0.0015	0.0011	+0.382	0.0019
Şırnak	ENSO	PRE_pct_anom	141	140	+10.326	-4.450	+14.776	+1.293	0.1972	0.0190	+0.154	0.1972
Şırnak	ENSO	T2M_MAX_anom	141	140	-0.485	+0.585	-1.070	-4.040	6.92e-05	0.0004	-0.482	0.0002
Şırnak	ENSO	T2M_MIN_anom	141	140	-0.227	+0.384	-0.611	-1.781	0.0759	0.1292	-0.212	0.1367
Şırnak	ENSO	T2M_anom	141	140	-0.344	+0.419	-0.763	-3.817	0.0002	0.0004	-0.455	0.0007
Şırnak	NAO	PRECTOTCORR_anom	191	156	-0.005	-0.043	+0.038	+0.425	0.6709	0.5675	+0.045	0.9814
Şırnak	NAO	PRE_pct_anom	191	156	-3.154	-5.507	+2.354	+0.239	0.8112	0.7595	+0.026	0.8479
Şırnak	NAO	T2M_MAX_anom	191	156	-0.227	+0.524	-0.751	-3.286	0.0011	0.0053	-0.354	0.0013
Şırnak	NAO	T2M_MIN_anom	191	156	-0.330	+0.798	-1.127	-3.938	9.93e-05	0.0001	-0.415	0.0004
Şırnak	NAO	T2M_anom	191	156	-0.334	+0.603	-0.937	-5.731	2.18e-08	9.15e-08	-0.607	7.05e-08
5.7.1. Regional comparison of phase contrasts
The following table summarizes the mean differences and average Cohen's d across the nine provinces, together with the number of provinces in which the contrast is FDR-significant.
Contrast	Variable	Mean difference	Mean Cohen's d	FDR-significant provinces
AO Positive - Negative	PRECTOTCORR_anom	-0.226	-0.253	2/9
AO Positive - Negative	PRE_pct_anom	-24.453	-0.323	9/9
AO Positive - Negative	T2M_MAX_anom	-0.611	-0.271	8/9
AO Positive - Negative	T2M_MIN_anom	-0.915	-0.324	9/9
AO Positive - Negative	T2M_anom	-0.722	-0.442	9/9
El Nino - La Nina	PRECTOTCORR_anom	+0.406	+0.426	9/9
El Nino - La Nina	PRE_pct_anom	+29.117	+0.344	7/9
El Nino - La Nina	T2M_MAX_anom	-0.976	-0.439	9/9
El Nino - La Nina	T2M_MIN_anom	-0.529	-0.184	0/9
El Nino - La Nina	T2M_anom	-0.701	-0.407	9/9
NAO Positive - Negative	PRECTOTCORR_anom	-0.015	-0.015	0/9
NAO Positive - Negative	PRE_pct_anom	+5.924	+0.062	0/9
NAO Positive - Negative	T2M_MAX_anom	-0.813	-0.386	9/9
NAO Positive - Negative	T2M_MIN_anom	-0.986	-0.374	9/9
NAO Positive - Negative	T2M_anom	-0.940	-0.585	9/9
5.7.2. ENSO: El Niño minus La Niña
Across the nine provinces, the mean-temperature anomaly difference is -0.701 °C on average, with an average Cohen's d of -0.407. All nine provinces show FDR-significant differences.

The maximum-temperature anomaly difference is -0.976 °C on average, and all nine provinces are FDR-significant. In contrast, the minimum-temperature anomaly contrast is not FDR-significant in any province (0/9), despite a negative mean difference across the regional summary.

The precipitation anomaly difference is +0.406 mm/day on average and is FDR-significant in all nine provinces. The precipitation percentage anomaly difference is +29.117 percentage points on average and is significant in seven provinces.

This combination indicates that, in the supplied phase composites, El Niño is associated with lower temperature anomalies but higher precipitation anomalies than La Niña across the study area. The maximum-temperature contrast is more consistently significant than the minimum-temperature contrast.
5.7.3. NAO: Positive minus Negative
The mean-temperature anomaly difference is -0.940 °C on average, with all nine provinces showing FDR-significant contrasts. Maximum-temperature and minimum-temperature differences are also FDR-significant in all nine provinces.

The precipitation anomaly difference is small (-0.015 mm/day on average) and is not FDR-significant in any province. The precipitation percentage anomaly difference is +5.924 percentage points on average, but is also not significant in any province.

Thus, the NAO phase contrast is much more consistent for temperature than for precipitation in the supplied tests.
5.7.4. AO: Positive minus Negative
The mean-temperature anomaly difference is -0.722 °C on average and is FDR-significant in all nine provinces. Minimum-temperature differences are also significant in all nine provinces. Maximum-temperature differences are significant in eight provinces.

The precipitation anomaly difference is -0.226 mm/day on average, but only two provinces show FDR-significant results. By contrast, precipitation percentage anomaly differences are significant in all nine provinces, with an average contrast of -24.453 percentage points.

This distinction is important: the relative precipitation response (percentage anomaly) is spatially consistent in the AO contrast, while the absolute precipitation anomaly (mm/day) is significant in only two provinces.

Figure 7. Number of FDR-significant phase contrasts in each province for ENSO, NAO and AO. Each regime contributes five variables to the count. The plot is a count of significant tests, not a measure of effect magnitude.

Figure 8. Cohen's d for the 5 climate variables and 3 opposing-phase contrasts across all nine provinces. The figure complements the p-value results by showing standardized effect magnitude and direction.
5.8. Winter (DJF) atmospheric phase composites
The Stage 12 Winter_DJF_Regional worksheet provides pooled regional results for December–January–February. These values are not province-specific; they represent the regional pooled composite.
Regime	Phase	n	T2M anomaly (°C)	Precipitation anomaly (mm/day)	Precipitation anomaly (%)
ENSO	El Niño	387	-0.304	+0.298	+14.959
ENSO	Neutral	396	-0.143	-0.050	-2.384
ENSO	La Niña	432	+0.403	-0.220	-11.215
NAO	Positive	603	-0.184	-0.113	-5.238
NAO	Neutral	414	-0.119	+0.039	+1.526
NAO	Negative	198	+0.809	+0.261	+12.762
AO	Positive	432	-1.023	-0.318	-15.500
AO	Neutral	360	+0.658	+0.127	+6.304
AO	Negative	423	+0.485	+0.217	+10.464
Winter interpretation
ENSO: El Niño winters show a mean temperature anomaly of -0.304 °C and a precipitation anomaly of +0.298 mm/day (+14.959%). La Niña winters show +0.403 °C and -0.220 mm/day (-11.215%). The contrast therefore indicates colder and wetter pooled winter anomalies during El Niño relative to La Niña.

NAO: NAO Negative winters show the highest mean temperature anomaly (+0.809 °C) and positive precipitation anomaly (+0.261 mm/day). NAO Positive winters show -0.184 °C and -0.113 mm/day. The temperature difference between the negative and positive phases is 0.993 °C when calculated as Negative minus Positive. This descriptive winter difference should not be confused with the annual or all-season contrast-test results.

AO: AO Positive winters show the strongest negative mean temperature anomaly (-1.023 °C) and the strongest negative precipitation anomaly (-0.318 mm/day). AO Negative winters show +0.485 °C and +0.217 mm/day. The AO Positive minus AO Negative temperature difference is -1.508 °C, and the precipitation anomaly difference is -0.535 mm/day.

Figure 9. Regional pooled winter temperature and precipitation anomalies under ENSO, NAO and AO phases. The panels distinguish temperature anomalies, precipitation anomalies in mm/day and precipitation percentage anomalies.
6. Integrated comparison across the nine provinces
The three analysis stages provide complementary evidence.
6.1. Which teleconnection is most consistently associated with each climate variable?
Climate variable	Most spatially consistent partial association	FDR-significant provinces
Mean temperature anomaly	NAO, ONI and AO (all significant in every province)	9/9 each
Maximum temperature anomaly	ONI	9/9
Minimum temperature anomaly	AO	6/9
Precipitation anomaly	ONI	7/9
The partial-correlation results indicate that the strongest regional consistency differs by climate variable. ONI is particularly prominent for maximum-temperature and precipitation anomalies, while AO has the most consistent significant association with minimum-temperature anomalies.
6.2. Where are temporal changes most coherent?
The most spatially coherent temporal correlation change is the mean-temperature anomaly–ONI relationship: all nine provinces show a positive Δr, with seven sign reversals and two weakened negative relationships. Precipitation–NAO correlations are classified as sign reversals in all nine provinces, although only eight are FDR-significant in the individual tests.

The precipitation–AO relationship is less uniform, with four sign reversals, three weakened relationships and two stable relationships. The precipitation–ONI relationship strengthens in five provinces and remains stable in four.
6.3. Which phase contrasts are most robust?
- ENSO: El Niño minus La Niña differences are significant in 9/9 provinces for mean temperature, maximum temperature and absolute precipitation anomaly; 7/9 for precipitation percentage anomaly; and 0/9 for minimum temperature.
- NAO: Positive minus Negative differences are significant in 9/9 provinces for mean, maximum and minimum temperature, but 0/9 for both precipitation indicators.
- AO: Positive minus Negative differences are significant in 9/9 provinces for mean temperature, minimum temperature and precipitation percentage anomaly; 8/9 for maximum temperature; and 2/9 for absolute precipitation anomaly.
These results show that temperature phase contrasts are more consistently significant than absolute precipitation contrasts for NAO and AO. The ENSO contrast is distinctive because it is significant for absolute precipitation anomaly in all nine provinces.
7. Discussion
7.1. Regional warming and teleconnection variability
The annual trend results show positive maximum- and minimum-temperature trends in every province. The maximum-temperature Sen slopes range from +0.351 to +0.463 °C per decade, while minimum-temperature slopes range from +0.328 to +0.418 °C per decade. The consistent positive direction across all nine provinces indicates a region-wide warming signal in the supplied annual trend analysis.

The partial-correlation results show that the relationships between temperature anomalies and atmospheric indices remain detectable after controlling for the other two indices. This is important because zero-order correlations may reflect shared variance among NAO, ONI and AO.
7.2. Different index relationships for maximum and minimum temperature
ONI has significant partial correlations with maximum-temperature anomalies in all nine provinces, whereas AO is significant in only one province for this variable. Minimum-temperature anomalies show a different pattern: AO is significant in six provinces, while NAO and ONI are not significant after FDR correction in any province.

This contrast indicates that maximum and minimum temperature anomalies should not automatically be treated as having identical teleconnection relationships.
7.3. Precipitation and ENSO
ONI is the most spatially consistent partial correlate of precipitation anomalies, with significant results in seven provinces. The phase composites show positive precipitation anomalies during El Niño and negative anomalies during La Niña in all nine provinces. The opposing-phase contrast is FDR-significant in every province for absolute precipitation anomaly.

These findings provide a coherent statistical signal in the supplied analysis. They do not, by themselves, establish the physical pathway linking ENSO to regional precipitation.
7.4. Temporal non-stationarity
The Stage 11 results demonstrate that the statistical relationships are not uniformly stable over the full 1981–2025 period. Mean-temperature anomaly–ONI relationships change direction or weaken across all provinces, while precipitation–NAO relationships change direction across all provinces. Precipitation–AO and precipitation–ONI show more heterogeneous patterns.

The regression-slope tests reinforce the importance of temporal comparison: all nine provinces have FDR-significant changes in the mean-temperature anomaly–ONI coefficient. Additional significant slope changes occur for precipitation anomalies with NAO and ONI in selected provinces.

The two periods should be interpreted as a statistical split used by the analysis. A detected difference does not identify the physical cause of the shift.
7.5. Spatial heterogeneity
Although several phase composites have consistent signs across all nine provinces, their magnitudes differ. For example, precipitation percentage anomalies under ENSO, NAO and AO phases vary substantially among provinces. This supports the need for province-level assessment alongside pooled regional averages.
8. Scientific contribution
The main contribution of this study is its integrated province-level comparison of three major atmospheric circulation indices across nine provinces in Southeastern Türkiye.

The analysis combines:
1. Long-term temperature trend estimates.
2. Partial correlations that control for the other teleconnection indices.
3. Temporal stability tests for correlations and regression coefficients.
4. Province-level phase composites.
5. Welch and Wilcoxon contrast testing.
6. Effect-size assessment using Cohen's d.
7. False-discovery-rate adjustment across multiple comparisons.
A key finding is that the apparent regional relationship depends on the climate variable being examined. ONI is particularly consistent for maximum-temperature and precipitation anomalies, while AO has a stronger role in the supplied minimum-temperature partial-correlation results. Temporal-stability tests further show that selected relationships—especially mean-temperature–ONI and precipitation–NAO—change substantially between the two study periods.

The study therefore provides a multi-index and multi-province statistical assessment rather than relying on a single teleconnection index or one regional average.
9. Limitations and interpretation safeguards
1. Association is not causation. Correlation, partial correlation, regression and composite differences do not prove causal atmospheric mechanisms.
2. Temporal dependence. Monthly climate observations are serially dependent. ONI is a three-month running mean, so adjacent observations overlap. Effective sample size or autocorrelation-robust inference should be considered when interpreting p-values.
3. Multiple testing. FDR adjustment is reported in the supplied workbooks, but the exact family of tests used for each correction should be documented in the reproducibility scripts.
4. Phase definitions. The thresholds and classification rules used to assign ENSO, NAO and AO phases should be recorded in the final methods documentation.
5. Pooled versus province-level results. The winter DJF table is a pooled regional result. It must not be described as a separate winter result for each province.
6. Partial correlation interpretation. Partial correlations control statistically for the other two indices, but they do not remove all possible confounding or establish physical independence.
7. Trend interpretation. The daytime–nighttime trend differences are descriptive comparisons of Sen slopes. A formal test is required before claiming that the difference between maximum- and minimum-temperature trends is statistically significant.
8. Data provenance. The supplied workbooks contain processed outputs. The final public repository should include source URLs, retrieval dates, variable definitions, preprocessing scripts and exact phase thresholds.
9. Reproducibility. The raw monthly data and complete R scripts are needed to independently reproduce all statistics and figures.
10. Conclusions
This study evaluates atmospheric teleconnection relationships with regional temperature and precipitation variability across nine provinces in Southeastern Türkiye during 1981–2025.

The annual trend results indicate positive and FDR-significant maximum- and minimum-temperature trends in all nine provinces. Maximum-temperature trends range from +0.351 to +0.463 °C per decade, while minimum-temperature trends range from +0.328 to +0.418 °C per decade.

Partial-correlation analysis demonstrates that teleconnection relationships differ by climate variable. Mean-temperature anomalies show significant partial associations with NAO, ONI and AO in all nine provinces. ONI is significant for maximum-temperature anomalies in all provinces and for precipitation anomalies in seven provinces. AO is significant for minimum-temperature anomalies in six provinces.

Temporal-stability analysis identifies widespread changes in mean-temperature anomaly–ONI and precipitation anomaly–NAO relationships. The direction and magnitude of these changes differ among provinces, but the regional patterns are clear. Regression-slope stability tests further identify FDR-significant changes in mean-temperature–ONI coefficients in all nine provinces.

Atmospheric phase composites show that El Niño is associated with lower temperature anomalies and higher precipitation anomalies than La Niña across the provinces. NAO and AO phase contrasts are particularly consistent for temperature indicators. For AO, precipitation percentage contrasts are significant in all nine provinces, although absolute precipitation anomaly contrasts are significant in only two.

Overall, the results demonstrate that regional hydroclimatic variability is associated with multiple atmospheric circulation indices, and that these relationships are variable-specific, spatially heterogeneous and temporally non-stationary.

The findings provide a statistical basis for further investigation of atmospheric teleconnections and regional climate variability in Southeastern Türkiye.
11. Figure inventory
Figure	File	Purpose
1	Figure_01_Partial_Correlation_Heatmaps.png	Province-level partial correlation structure
2	Figure_02_Significant_Correlation_Shifts.png	FDR-significant correlation changes between periods
3	Figure_03_Shift_Counts_by_Province.png	Number of significant temporal shifts by province
4	Figure_04_ENSO_Province_Phase_Composites.png	Province-level ENSO phase composites
5	Figure_04_NAO_Province_Phase_Composites.png	Province-level NAO phase composites
6	Figure_04_AO_Province_Phase_Composites.png	Province-level AO phase composites
7	Figure_07_Phase_Contrast_Significance_Counts.png	FDR-significant phase contrast counts by province and regime
8	Figure_08_Province_Contrast_Cohens_d.png	Province-level standardized phase-contrast effects
9	Figure_09_Winter_DJF_Regional_Composites.png	Pooled regional winter phase composites
10	Figure_10_Significant_Slope_Shifts.png	FDR-significant regression-slope changes
All figures are generated from the supplied result workbooks and the previously supplied Stage 3/5 summary values. Figures do not reconstruct unavailable raw monthly time series.
12. Data availability and reproducibility
The repository should include:
- NASA POWER source data and retrieval scripts.
- NAO, ONI and AO source data and retrieval metadata.
- Data-cleaning and anomaly-calculation scripts.
- Annual trend analysis scripts.
- Partial-correlation analysis scripts.
- Temporal correlation and slope stability scripts.
- Phase-composite and contrast-test scripts.
- Figure-generation scripts.
- Excel result workbooks or machine-readable CSV exports.
The supplied Excel result files used for this README are:
- Stage10_Partial_Correlations_1981_2025.xlsx
- Stage11_Temporal_Stability_1981_2025.xlsx
- Stage12_Phase_Composites_1981_2025.xlsx
Author
Ahmet Solmaz
Geography | Climatology | Hydroclimatic Research | Environmental Analysis

Research focus: Atmospheric teleconnections, climate variability, temperature trends, precipitation anomalies and regional hydroclimatic dynamics.
