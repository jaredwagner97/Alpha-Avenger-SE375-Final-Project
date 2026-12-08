
# SE375: Design of Experiments Project

**United States Military Academy**  
**SE375: Statistics for Engineers**  
**Group Members: Xavier Archawski, Brady Mott, Jared Wagner  **
**Section: G2 **
**December 2026**

---

## 1. Problem Definition

Our objective is to determine which factors of our statapult are most impactful 
on projectile distance, and which levels of these factors reliably launch a 
projectile 85 inches. We will conduct an experiment of no more than 32 
observations using one full-factorial design and one fractional-factorial design.


## 2. Experimental Design

We are going to test the fractional factorial design because it provides a
holistic perspective on our catapult, allowing us to discover the best factor 
settings for our distance of 85 inches. We will conduct this experiment with
8 trials per replicate for 4 replicates, 4 factors, and 2 levels for each 
factor. We will be able to test more factors in the same number of trials, 
which will allow us to have a control on 'projectile-type', which according 
to the data collected plays a significant role in launch distance of
the projectile.  

### Experimental Factors

The tension pin was held constant at position 2 throughout 
the experiment.

The original design consisted of eight treatment 
combinations with four planned replicates, producing 
32 experimental observations.


## 3. Data Collection and Experimental Complications

During data collection, we realized that our selected stop angle of 5 was not 
the setting we wanted to test. When creating our scale that we wanted to test, 
5 was selected on a scale that had a maximum of 6 levels, based on the picture
attached to the project. In reality, the catapult's highest setting was 5, 
going against our intent of getting a more middle-ground setting. Because of 
this, and our observations during the experiment, we adjusted the stop angle to
a position of 3, giving us distances closer to our assigned target. This 
created an imbalance to our original fractional factorial design. Because of
this, we will treat Stop Angle as a categorical variable with three levels
rather than a two-level factor. Because our experimental design was unbalanced,
we will use partial F-tests.

The experimental data can be found in the (data/'Statapult Data Collection.xlsx').

## 4. Exploratory Data Analysis

### 4.1 Descriptive Statistics

Number of observations: 32
Mean Distance: 61.406
Median Distance: 60.00
Standard Deviation: 16.806
Minimum Distance: 33.00
Maximum Distance: 92.00
Range: 59.00

Standard deviation and range demonstrates the wide-spread of data collected.
This is an indicator that our different catapult variations had an impact
on achieved distance. 

### 4.2 Boxplots

Boxplots: (figures/boxplots.png)
<img width="905" height="604" alt="image" src="https://github.com/user-attachments/assets/854d5540-2756-493c-8748-3bbe0f5a737a" />

The boxplots show varying differences in launch distance across factor levels.
Stop angle and projectile type seem to have the largest variation among their 
levels, shown by median differences of more than ~20 inches. On the contrary,
hook position and arm angle show less variation among levels, with median 
differences less than ~20 inches. 

### 4.3 Main Effects
<img width="1229" height="804" alt="image" src="https://github.com/user-attachments/assets/e783ffc7-3b2c-469f-b4df-d88bf47a454e" />

Main Effects Plots: (figures/main_effects.png)

| Factor | Level | Mean Distance |
|---|---|---:|
| Hook Position | 2 | 59.56 |
| Hook Position | 4 | 63.25 |
| Stop Angle | 2 | 65.94 |
| Stop Angle | 3 | 78.40 |
| Stop Angle | 5 | 47.09 |
| Projectile Type | Hollow | 68.88 |
| Projectile Type | Smooth | 53.94 |
| Arm Angle | 100 degrees | 65.38 |
| Arm Angle | 160 degrees | 57.44 |

Stop Angle demonstrated the largest observed difference 
between factor-level means, followed by Projectile Type, 
Arm Angle, and Hook Position.

These comparisons represent unadjusted means and do not 
independently establish statistical significance.

### 4.4 Interaction Effects
<img width="1669" height="661" alt="image" src="https://github.com/user-attachments/assets/be51bca0-d931-477d-9a6f-f48b9a084d77" />

Interaction Effects: (figures/interaction_effects.png)

Interaction plots allow us to determine whether our seemingly
most impactful variable, stop angle, depended on 
hook position, projectile type, or arm angle.

## 5. Analysis of Variance

Significance Level = 0.05 (for all experiments)

### 5.1 Main Effects

Main Effects ANOVA Output: (results/main_effects_ANOVA.txt)

For each experimental factor:

- H0: The factor has no effect on mean launch distance 
  after accounting for the other modeled factors.
- Ha: The factor affects mean launch distance.

Partial F-tests were conducted to account for the 
unbalanced experimental design.

| Factor | F-Statistic | P-Value | Decision |
|---|---:|---:|---|
| Hook Position | 0.251 | 0.620560 | Fail to reject H0 |
| Stop Angle | 14.198 | 0.000068 | Reject H0 |
| Projectile Type | 11.769 | 0.002022 | Reject H0 |
| Arm Angle | 2.585 | 0.119965 | Fail to reject H0 |

At a significance level of 0.05, because P-Value < 0.05, we reject the null for
stop angle (P = 0.000068) and projectile type (P = 0.00202). The 
data provides sufficient evidence that the stop angle and projectile type
have an impact on distance. 

At a significance level of 0.05, because P-Value > 0.05, we fail to 
reject the null for hook position (P = 0.621) and arm angle (P = 0.120). The 
data provides insufficient evidence that hook position and arm angle
have an impact on distance. 


### 5.2 Interaction Effects

Interaction ANOVA Output: (results/interaction_ANOVA.txt)

Model Comparison Output: (results/model_comparison.txt)

| Interaction | P-Value | Significant? |
| Stop Angle x Hook Position | 0.141676 | No |
| Stop Angle x Projectile Type | 0.976273 | No |
| Stop Angle x Arm Angle | 0.520418 | No |

A partial F-test was conducted to compare the 
main-effects model against the model containing 
the selected interaction terms.

| Statistic | Value |
| F-Statistic | 0.8931 |
| P-Value | 0.5186 |

At a significance level of 0.05, because P-Value > 0.05 (P = 0.519), we fail to 
reject the null that the interaction effects have an insiginificant impact 
on distance.
Because of its insignificance, we did not use our interaction model for
further analysis.We will move forward with the main-effects model. 

## 6. Model Validation

### 6.1 Residual Diagnostics
<img width="1207" height="764" alt="image" src="https://github.com/user-attachments/assets/13312f74-27a8-4500-ae5e-c690730192c5" />

Residual Diagnostic Plot: (figures/residual_diagnostics.png)

The residuals versus fitted values plot displayed 
approximately random scatter around zero without 
substantial curvature.

The normal Q-Q plot indicated that most residuals 
approximately followed the theoretical normal 
distribution.

The Scale-Location plot exhibited minor curvature 
but no pronounced funneling.

Observation 16 exhibited a relatively large positive 
residual. The observation was retained because there 
was no established measurement error or other 
justification for removing it.

### 6.2 Statistical Assumption Tests

| Assumption | Test | P-Value | Decision |
| Normality | Shapiro-Wilk | 0.1927 | Fail to reject H0 |
| Constant Variance | Breusch-Pagan | 0.2349 | Fail to reject H0 |

Neither test provided sufficient evidence of a 
violation of the corresponding assumption.

### 6.3 Independence
<img width="873" height="540" alt="image" src="https://github.com/user-attachments/assets/a6ee0c74-4908-4d80-9205-37a8aa3a0681" />

Residuals vs. Run Order: (figures/residuals_run_order.png)
Statistical Assumption Test Output: (results/assumption_tests.txt)

Independence is not violated as the residuals spike evenly up and down of 0. 

Potential run-order effects cannot be conclusively 
ruled out because the Stop Angle modification 
occurred during experimentation.

## 7. Final Regression Model

The selected main-effects regression model was:

$$
\hat{y}=74.650+1.924x_A+10.335x_{B3}
-17.880x_{B5}-13.174x_C-6.174x_D
$$

The indicator variables equal one when the corresponding 
factor is set to the specified level and zero otherwise.

| Variable | Setting Represented |
|---|---|
| x_A | Hook Position 4 |
| x_B3 | Stop Angle 3 |
| x_B5 | Stop Angle 5 |
| x_C | Smooth Projectile |
| x_D | Arm Angle 160 degrees |

The reference configuration consists of Hook Position 2, 
Stop Angle 2, a hollow projectile, and an Arm Angle 
of 100 degrees.

### 7.1 Model Performance

Full Regression Output: (results/regression_model.txt)

| Statistic | Value |
| R-Squared | 0.6529 |
| Adjusted R-Squared | 0.5862 |
| Residual Standard Error | 10.81 |
| Overall F-Statistic | 9.782 |
| Overall Model P-Value | 0.00002395 |

The model explains approximately 65.29% of the 
observed variation in launch distance.

Although the overall model is statistically significant, 
approximately 34.71% of the observed variation remains 
unexplained. Consequently, substantial uncertainty 
remains when predicting individual launch distances.

## 8. Targeting Analysis

### 8.1 Configuration Optimization

Complete Configuration Rankings: (results/ranked_configurations.csv)

Previously tested configurations were ranked according 
to their predicted absolute deviation from the assigned 
target distance.

| Hook | Stop | Projectile | Arm | Predicted Distance | Absolute Error |
| 4 | 3 | Hollow | 100 | 86.91 | 1.91 |
| 2 | 3 | Hollow | 160 | 78.81 | 6.19 |
| 2 | 2 | Hollow | 100 | 74.65 | 10.35 |

The model predicted that Hook Position 4, Stop Angle 3, 
a hollow projectile, and an Arm Angle of 100 degrees 
would produce the mean distance closest to the target.

However, we selected a different final launch configuration with Hook = 2, 
Stop = 2, Projectile = Hollow, and Arm Angle = 100. Though this had a mean 
distance of 74.65, our error was large enough that we thought one of the 
launches at this configuration was a heavy outlier, especially since one of the 
launches under this configuration got exactly 85 inches. As we explain
later, this worked out well as all three launches centered around 85 inches
with relatively low variation comparatively. 

### 8.2 Selected Targeting Configuration

| Factor | Setting |
| Hook Position | 2 |
| Stop Angle | 2 |
| Tension Pin | 2 |
| Projectile Type | Hollow |
| Arm Angle | 100 degrees |

The selected configuration produced an observed mean 
distance of 77.00 during the screening experiment.

The fitted statistical model predicted a mean 
distance of 74.65 for this configuration.

### 8.3 Prediction Uncertainty

Prediction Interval Output: (results/prediction_intervals.txt)

| Statistic | Lower Bound | Upper Bound |
| 95% Confidence Interval | 65.86 | 83.44 |
| 95% Prediction Interval | 50.75 | 98.55 |

The confidence interval estimates the underlying 
mean launch distance.

The prediction interval estimates the uncertainty 
associated with a future individual launch.

The width of the prediction interval demonstrates 
the limitations of the model's predictive precision.

## 9. Final Targeting Experiment
<img width="1042" height="600" alt="image" src="https://github.com/user-attachments/assets/f2fa53e2-00ae-40ab-8511-b9948c110842" />

Final Targeting Results: (figures/targeting_results.png)

Three launches were conducted using the selected 
Statapult configuration.

| Trial | Distance | Signed Error |
| 1 | 87 | +2 |
| 2 | 83 | -2 |
| 3 | 83 | -2 |


### 9.1 Targeting Performance
Final Targeting Comparison: (results/targeting_comparison.csv)

| Metric | Value |
| Target Distance | 85.00 |
| Model Prediction | 74.65 |
| Actual Mean | 84.33 |
| Absolute Targeting Error | 0.67 |
| Percent Targeting Error | 0.78% |
| Sample Standard Deviation | 2.31 |
| Mean Absolute Error per Shot | 2.00 |

The selected configuration produced a mean launch 
distance of 84.33, resulting in an absolute deviation 
of approximately 0.67 from the assigned target.

All three launches were within two inches of the 
target and fell within the model's individual 
prediction interval.

The actual mean exceeded the model's predicted 
distance by approximately 9.68 inches.

Although the final targeting experiment achieved 
a high degree of accuracy, three observations are 
insufficient to establish long-term repeatability.

## 10. Conclusions and Recommendations

The experiment identified Stop Angle and Projectile 
Type as statistically significant factors associated 
with Statapult launch distance.

There was insufficient statistical evidence that the 
selected interaction terms improved the main-effects 
model.

The final regression model explained approximately 
65.29% of the observed variability in launch distance.

The final targeting experiment achieved a mean distance 
of 84.33 inches against a target of 85 inches, 
corresponding to a percent error of 0.78%.

The primary limitations of the experiment were:

- Modification of Stop Angle during data collection.
- Unequal replication across factor levels.
- Unexplained variability in launch distance.
- Limited replication during the final targeting experiment.

Future experiments should verify the physical 
Statapult configuration before selecting factor levels, 
maintain a consistent experimental design throughout 
data collection, and collect additional replicates.

A higher-resolution fractional factorial design or 
full factorial design could improve the ability to 
independently estimate main effects and interactions.

Additional validation launches are recommended before 
drawing conclusions regarding long-term targeting 
accuracy and repeatability.

## 11. Reproducing the Analysis

All statistical analysis was conducted in RStudio.


### Repository Contents

- [Code](code/): R statistical analysis scripts.
- [Data](data/): Screening and targeting experimental data.
- [Figures](figures/): Reproducible statistical visualizations.
- [Results](results/): Statistical tests and model outputs.

## 12. Project Presentation

[Recorded Project Presentation](https://usarmywestpoint-my.sharepoint.com/:v:/r/personal/jared_wagner_westpoint_edu/Documents/Recordings/Call%20with%20Archawski,%20and%201%20other-20261207_202831-Meeting%20Recording.mp4?d=w5d73f5b46ba14ee7af3a8ba6e6385d50&csf=1&web=1&e=jtlygT&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D)


Acknowledgement of Assistance  

ChatGPT. Assistance given to the author, AI.I uploaded my files and asked 
"Im confused on what to do for the github/r-studio part". It then walked me 
through the rest of the project, providing code that I copied directly. It 
provided analysis to help me  understand the project better, and provided 
assistance in the layout and writing of the 'README.md'. OpenAI 
(https://chatgpt.com/share/6b118bb5-f600-83ea-959a-876e1ed72d08). 
West Point, NY, 03DEC2026. 
West Point, NY, 03DEC2026.
