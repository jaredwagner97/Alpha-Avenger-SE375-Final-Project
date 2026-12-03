# SE375 DOE Project (CODE AI GENERATED- PLEASE SEE ACKNOWLEDGEMENT FOR CHAT LOG)
# Import and prepare experimental data

library(readxl)
library(ggplot2)
library(dplyr)

df <- read_excel(
  "data/Statapult Data Collection.xlsx",
  sheet = "Fractional"
)

names(df) <- c(
  "Trial",
  "Hook",
  "Stop",
  "Tension",
  "Projectile",
  "Arm",
  "Distance",
  "Target_Error",
  "Random_Value"
)

# Convert independent variables to factors
df$Hook <- factor(df$Hook)
df$Stop <- factor(df$Stop)
df$Tension <- factor(df$Tension)
df$Projectile <- factor(df$Projectile)
df$Arm <- factor(df$Arm)

# Verify imported data
View(df)
summary(df)

#Change stop angle to categorical variable (from two-level factor)
df$Hook <- factor(df$Hook)
df$Stop <- factor(df$Stop)
df$Projectile <- factor(df$Projectile)
df$Arm <- factor(df$Arm)

#Check distribution of experimental observations
table(df$Stop)

  # Examine replication across configurations
  xtabs(~ Hook + Stop + Projectile + Arm,
        data = df)
  

#ANOVA
  model <- lm(
    Distance ~ Hook + Stop + Projectile + Arm,
    data = df
  )
  
  summary(model)
  
  drop1(model, test = "F")
  
#Create final targeting data csv
  targeting <- data.frame(
    Trial = c(1, 2, 3),
    Hook = c(2, 2, 2),
    Stop = c(2, 2, 2),
    Tension = c(2, 2, 2),
    Projectile = c("Hollow", "Hollow", "Hollow"),
    Arm = c(100, 100, 100),
    Distance = c(87, 83, 83)
  )
  
  write.csv(targeting,
            "data/targeting_data.csv",
            row.names = FALSE)
  
  # SECTION 1: EXPLORATORY DATA ANALYSIS
  
  # Overall descriptive statistics
  summary(df$Distance)
  
  mean(df$Distance)
  sd(df$Distance)
  var(df$Distance)
  
  # Check for missing observations
  colSums(is.na(df))
  
  # Number of observations
  nrow(df)
  
  # Mean distance by factor level
  
  aggregate(Distance ~ Hook, data = df, FUN = mean)
  
  aggregate(Distance ~ Stop, data = df, FUN = mean)
  
  aggregate(Distance ~ Projectile, data = df, FUN = mean)
  
  aggregate(Distance ~ Arm, data = df, FUN = mean)
  
  # Boxplots for each experimental factor
  
  par(mfrow = c(2, 2))
  
  boxplot(Distance ~ Hook, data = df,
          main = "Hook Position",
          xlab = "Hook Position",
          ylab = "Launch Distance",
          col = "lightblue")
  
  boxplot(Distance ~ Stop, data = df,
          main = "Stop Angle",
          xlab = "Stop Angle",
          ylab = "Launch Distance",
          col = "lightblue")
  
  boxplot(Distance ~ Projectile, data = df,
          main = "Projectile Type",
          xlab = "Projectile Type",
          ylab = "Launch Distance",
          col = "lightblue")
  
  boxplot(Distance ~ Arm, data = df,
          main = "Arm Angle",
          xlab = "Arm Angle",
          ylab = "Launch Distance",
          col = "lightblue")
  
  par(mfrow = c(1, 1))
  
  # Main effects plots
  
  par(mfrow = c(2, 2))
  
  # Hook Position
  plot(tapply(df$Distance, df$Hook, mean),
       type = "b", pch = 19, col = "blue",
       main = "Hook Position",
       xlab = "Hook Position",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:2, labels = levels(df$Hook))
  abline(h = mean(df$Distance), lty = 2)
  
  # Stop Angle
  plot(tapply(df$Distance, df$Stop, mean),
       type = "b", pch = 19, col = "blue",
       main = "Stop Angle",
       xlab = "Stop Angle",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:3, labels = levels(df$Stop))
  abline(h = mean(df$Distance), lty = 2)
  
  # Projectile Type
  plot(tapply(df$Distance, df$Projectile, mean),
       type = "b", pch = 19, col = "blue",
       main = "Projectile Type",
       xlab = "Projectile Type",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:2, labels = levels(df$Projectile))
  abline(h = mean(df$Distance), lty = 2)
  
  # Arm Angle
  plot(tapply(df$Distance, df$Arm, mean),
       type = "b", pch = 19, col = "blue",
       main = "Arm Angle",
       xlab = "Arm Angle",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:2, labels = levels(df$Arm))
  abline(h = mean(df$Distance), lty = 2)
  
  par(mfrow = c(1, 1))
  
  # Number of observations at each level
  
  table(df$Hook)
  table(df$Stop)
  table(df$Projectile)
  table(df$Arm)
  
  # Check experimental factor combinations
  
  xtabs(~ Hook + Projectile + Arm, data = df)
  
  # Check replication of each configuration
  
  df %>%
    group_by(Hook, Stop, Projectile, Arm) %>%
    summarise(
      Observations = n(),
      Mean_Distance = mean(Distance),
      SD = sd(Distance),
      .groups = "drop"
    )
  
  # Save corrected main effects plots
  
  dir.create("figures", showWarnings = FALSE)
  
  png("figures/main_effects.png",
      width = 1600,
      height = 1200,
      res = 150)
  
  par(mfrow = c(2, 2))
  
  # Hook Position
  plot(tapply(df$Distance, df$Hook, mean),
       type = "b", pch = 19, col = "blue",
       main = "Hook Position",
       xlab = "Hook Position",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:2, labels = levels(df$Hook))
  abline(h = mean(df$Distance), lty = 2)
  
  # Stop Angle
  plot(tapply(df$Distance, df$Stop, mean),
       type = "b", pch = 19, col = "blue",
       main = "Stop Angle",
       xlab = "Stop Angle",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:3, labels = levels(df$Stop))
  abline(h = mean(df$Distance), lty = 2)
  
  # Projectile Type
  plot(tapply(df$Distance, df$Projectile, mean),
       type = "b", pch = 19, col = "blue",
       main = "Projectile Type",
       xlab = "Projectile Type",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:2, labels = levels(df$Projectile))
  abline(h = mean(df$Distance), lty = 2)
  
  # Arm Angle
  plot(tapply(df$Distance, df$Arm, mean),
       type = "b", pch = 19, col = "blue",
       main = "Arm Angle",
       xlab = "Arm Angle",
       ylab = "Mean Distance",
       ylim = c(40, 85), xaxt = "n")
  axis(1, at = 1:2, labels = levels(df$Arm))
  abline(h = mean(df$Distance), lty = 2)
  
  dev.off()
  
  par(mfrow = c(1, 1))
  
  #Interactions involving stop angle
  # SECTION 2: INTERACTION EFFECTS
  
  par(mfrow = c(1, 3))
  
  interaction.plot(
    df$Stop, df$Hook, df$Distance,
    main = "Stop Angle vs. Hook",
    xlab = "Stop Angle",
    ylab = "Mean Distance",
    trace.label = "Hook",
    col = c("blue", "red"),
    lwd = 2,
    type = "b",
    ylim = c(30, 100)
  )
  
  interaction.plot(
    df$Stop, df$Projectile, df$Distance,
    main = "Stop Angle vs. Projectile",
    xlab = "Stop Angle",
    ylab = "Mean Distance",
    trace.label = "Projectile",
    col = c("blue", "red"),
    lwd = 2,
    type = "b",
    ylim = c(30, 100)
  )
  
  interaction.plot(
    df$Stop, df$Arm, df$Distance,
    main = "Stop Angle vs. Arm",
    xlab = "Stop Angle",
    ylab = "Mean Distance",
    trace.label = "Arm Angle",
    col = c("blue", "red"),
    lwd = 2,
    type = "b",
    ylim = c(30, 100)
  )
  
  par(mfrow = c(1, 1))
  
  # SECTION 3: MAIN EFFECTS ANOVA
  
  # Significance level
  alpha <- 0.05
  
  # Main effects model
  model_main <- lm(
    Distance ~ Hook + Stop + Projectile + Arm,
    data = df
  )
  
  # Regression model summary
  summary(model_main)
  
  # Partial F-tests for individual factors
  drop1(model_main, test = "F")
  
  # SECTION 4: INTERACTION EFFECTS ANOVA
  
  model_interaction <- lm(
    Distance ~ Hook + Stop + Projectile + Arm +
      Stop:Hook +
      Stop:Projectile +
      Stop:Arm,
    data = df
  )
  
  summary(model_interaction)
  
  # Test interaction effects
  drop1(model_interaction, test = "F")
  
  # Compare main effects and interaction models
  anova(model_main, model_interaction)
  
  # SECTION 5: RESIDUAL ANALYSIS
  
  par(mfrow = c(2, 2))
  
  plot(model_main)
  
  par(mfrow = c(1, 1))
  
  # Test normality of residuals
  
  shapiro.test(residuals(model_main))
  
  install.packages("lmtest")
  
  # Breusch-Pagan test for constant variance
  
  library(lmtest)
  
  bptest(model_main)
  
  # Residuals versus experimental run order
  
  plot(
    df$Trial,
    residuals(model_main),
    type = "b",
    pch = 19,
    col = "blue",
    main = "Residuals vs. Run Order",
    xlab = "Trial Number",
    ylab = "Residual"
  )
  
  abline(h = 0, lty = 2, col = "red")
  
  # SECTION 6: MODEL PERFORMANCE
  
  # R-squared
  summary(model_main)$r.squared
  
  # Adjusted R-squared
  summary(model_main)$adj.r.squared
  
  # Residual standard error
  summary(model_main)$sigma
  
  # Root mean square error
  sqrt(mean(residuals(model_main)^2))
  
  # Regression coefficients
  coef(model_main)
  
  # Confidence intervals for coefficients
  confint(model_main, level = 0.95)
  
  # Save residual diagnostic plots
  
  png("figures/residual_diagnostics.png",
      width = 1600,
      height = 1200,
      res = 150)
  
  par(mfrow = c(2, 2))
  
  plot(model_main)
  
  dev.off()
  
  par(mfrow = c(1, 1))
  
  # Save run order residual plot
  
  png("figures/residuals_run_order.png",
      width = 1200,
      height = 800,
      res = 150)
  
  plot(
    df$Trial,
    residuals(model_main),
    type = "b",
    pch = 19,
    col = "blue",
    main = "Residuals vs. Run Order",
    xlab = "Trial Number",
    ylab = "Residual"
  )
  
  abline(h = 0, lty = 2, col = "red")
  
  dev.off()
  
  # Investigate potentially influential observation
  
  df[16, ]
  
  residuals(model_main)[16]
  
  cooks.distance(model_main)[16]
  
  
  # SECTION 7: TARGETING PREDICTION MODEL
  
  # Assigned target distance
  target <- 85
  
  # Configuration used during targeting day
  final_config <- data.frame(
    Hook = factor("2", levels = levels(df$Hook)),
    Stop = factor("2", levels = levels(df$Stop)),
    Projectile = factor("Hollow",
                        levels = levels(df$Projectile)),
    Arm = factor("100", levels = levels(df$Arm))
  )
  
  # Predicted launch distance
  predict(model_main, newdata = final_config)
  
  # 95% confidence interval for mean distance
  predict(
    model_main,
    newdata = final_config,
    interval = "confidence",
    level = 0.95
  )
  
  # 95% prediction interval for individual launches
  predict(
    model_main,
    newdata = final_config,
    interval = "prediction",
    level = 0.95
  )
  
  # SECTION 8: CONFIGURATION OPTIMIZATION
  
  # Identify all previously tested configurations
  configurations <- unique(
    df[, c("Hook", "Stop", "Projectile", "Arm")]
  )
  
  # Generate predicted distance for each configuration
  configurations$Predicted_Distance <- predict(
    model_main,
    newdata = configurations
  )
  
  # Calculate absolute error from target
  configurations$Target_Error <- abs(
    configurations$Predicted_Distance - target
  )
  
  # Rank configurations by predicted accuracy
  configurations <- configurations[
    order(configurations$Target_Error),
  ]
  
  # Display ranked configurations
  print(configurations)
  
  # SECTION 9: FINAL TARGETING RESULTS
  
  targeting <- read.csv("data/targeting_data.csv")
  
  actual_mean <- mean(targeting$Distance)
  
  predicted_mean <- as.numeric(
    predict(model_main, newdata = final_config)
  )
  
  # Compare predicted, actual, and target distances
  comparison <- data.frame(
    Target = target,
    Predicted = predicted_mean,
    Actual = actual_mean,
    Target_Error = abs(actual_mean - target),
    Prediction_Error = actual_mean - predicted_mean,
    Percent_Error = abs(actual_mean - target) / target * 100,
    Standard_Deviation = sd(targeting$Distance)
  )
  
  print(comparison)
  
  # SECTION 10: EXPORT FIGURES AND RESULTS
  
  # Save boxplots
  png("figures/boxplots.png",
      width = 1600, height = 1200, res = 150)
  
  par(mfrow = c(2, 2))
  
  boxplot(Distance ~ Hook, data = df,
          main = "Hook Position",
          xlab = "Hook Position",
          ylab = "Launch Distance",
          col = "lightblue")
  
  boxplot(Distance ~ Stop, data = df,
          main = "Stop Angle",
          xlab = "Stop Angle",
          ylab = "Launch Distance",
          col = "lightblue")
  
  boxplot(Distance ~ Projectile, data = df,
          main = "Projectile Type",
          xlab = "Projectile Type",
          ylab = "Launch Distance",
          col = "lightblue")
  
  boxplot(Distance ~ Arm, data = df,
          main = "Arm Angle",
          xlab = "Arm Angle",
          ylab = "Launch Distance",
          col = "lightblue")
  
  dev.off()
  
  
  # Save interaction plots
  
  png("figures/interaction_effects.png",
      width = 2400, height = 1000, res = 150)
  
  par(mfrow = c(1, 3))
  
  interaction.plot(
    df$Stop, df$Hook, df$Distance,
    main = "Stop Angle vs. Hook",
    xlab = "Stop Angle",
    ylab = "Mean Distance",
    trace.label = "Hook",
    col = c("blue", "red"),
    lwd = 2, type = "b",
    ylim = c(30, 100)
  )
  
  interaction.plot(
    df$Stop, df$Projectile, df$Distance,
    main = "Stop Angle vs. Projectile",
    xlab = "Stop Angle",
    ylab = "Mean Distance",
    trace.label = "Projectile",
    col = c("blue", "red"),
    lwd = 2, type = "b",
    ylim = c(30, 100)
  )
  
  interaction.plot(
    df$Stop, df$Arm, df$Distance,
    main = "Stop Angle vs. Arm",
    xlab = "Stop Angle",
    ylab = "Mean Distance",
    trace.label = "Arm Angle",
    col = c("blue", "red"),
    lwd = 2, type = "b",
    ylim = c(30, 100)
  )
  
  dev.off()
  
  # Save final targeting experiment plot
  
  png("figures/targeting_results.png",
      width = 1400, height = 900, res = 150)
  
  plot(
    targeting$Trial,
    targeting$Distance,
    main = "Final Targeting Experiment",
    xlab = "Trial Number",
    ylab = "Launch Distance",
    ylim = c(70, 90),
    xaxt = "n",
    pch = 19,
    col = "blue",
    cex = 1.5
  )
  
  axis(1, at = 1:3)
  
  abline(h = target,
         col = "red", lty = 2, lwd = 2)
  
  abline(h = actual_mean,
         col = "darkgreen", lty = 2, lwd = 2)
  
  abline(h = predicted_mean,
         col = "gray40", lty = 3, lwd = 2)
  
  legend(
    "bottomright",
    legend = c("Target Distance",
               "Actual Mean",
               "Model Prediction"),
    col = c("red", "darkgreen", "gray40"),
    lty = c(2, 2, 3),
    lwd = 2
  )
  
  dev.off()
  
  # SECTION 11: EXPORT STATISTICAL RESULTS
  
  dir.create("results", showWarnings = FALSE)
  
  # Main effects ANOVA
  capture.output(
    drop1(model_main, test = "F"),
    file = "results/main_effects_ANOVA.txt"
  )
  
  # Interaction effects ANOVA
  capture.output(
    drop1(model_interaction, test = "F"),
    file = "results/interaction_ANOVA.txt"
  )
  
  # Model comparison
  capture.output(
    anova(model_main, model_interaction),
    file = "results/model_comparison.txt"
  )
  
  # Regression model
  capture.output(
    summary(model_main),
    file = "results/regression_model.txt"
  )
  
  # Statistical assumption tests
  capture.output(
    shapiro.test(residuals(model_main)),
    bptest(model_main),
    file = "results/assumption_tests.txt"
  )
  
  # Ranked configurations
  write.csv(
    configurations,
    "results/ranked_configurations.csv",
    row.names = FALSE
  )
  
  # Final targeting results
  write.csv(
    comparison,
    "results/targeting_comparison.csv",
    row.names = FALSE
  )
  
  # Prediction intervals
  capture.output(
    predict(model_main,
            newdata = final_config,
            interval = "confidence"),
    predict(model_main,
            newdata = final_config,
            interval = "prediction"),
    file = "results/prediction_intervals.txt"
  )