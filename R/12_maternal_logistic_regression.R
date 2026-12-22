
# ============================================================
# SCRIPT: 12_maternal_logistic_regression.R
# PURPOSE: Identify factors associated with facility delivery
# DATA: KDHS 2022
# METHOD: Survey-weighted logistic regression
# ============================================================

library(survey)
library(dplyr)
library(haven)
library(broom)

options(survey.lonely.psu = "adjust")

# Load survey design
kdhs_design <- readRDS(
  "data/processed/kdhs_survey_design.rds"
)

# Prepare outcome and explanatory variables
kdhs_design$variables <- kdhs_design$variables %>%
  mutate(
    facility_delivery = case_when(
      m15_1 %in% c(21, 22, 23, 31, 32, 41, 43, 44) ~ 1,
      m15_1 %in% c(11, 12) ~ 0,
      TRUE ~ NA_real_
    ),
    
    age = as.numeric(v012),
    education = as_factor(v106),
    wealth = as_factor(v190),
    residence = as_factor(v025),
    region = as_factor(v024)
  )

# Survey-weighted logistic regression
facility_model <- svyglm(
  facility_delivery ~ age + education + wealth +
    residence + region,
  design = kdhs_design,
  family = quasibinomial()
)

# Extract odds ratios and confidence intervals
model_coefficients <- coef(summary(facility_model))

regression_results <- tibble(
  variable = rownames(model_coefficients),
  coefficient = model_coefficients[, "Estimate"],
  standard_error = model_coefficients[, "Std. Error"],
  p_value = model_coefficients[, "Pr(>|t|)"]
) %>%
  mutate(
    odds_ratio = exp(coefficient),
    lower_95_ci = exp(coefficient - 1.96 * standard_error),
    upper_95_ci = exp(coefficient + 1.96 * standard_error),
    across(
      c(coefficient, standard_error, odds_ratio,
        lower_95_ci, upper_95_ci, p_value),
      ~ round(.x, 4)
    )
  )

# Save regression results
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

write.csv(
  regression_results,
  "outputs/tables/facility_delivery_logistic_regression.csv",
  row.names = FALSE
)

saveRDS(
  facility_model,
  "data/processed/facility_delivery_logistic_model.rds"
)

print(regression_results)

cat("\nSurvey-weighted logistic regression completed.\n")
