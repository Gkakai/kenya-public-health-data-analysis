
# KDHS 2022 - Maternal Healthcare Logistic Regression

library(survey)

maternal_logistic_regression <- function(design, outcome, predictors) {

  required_variables <- c(outcome, predictors)

  missing_variables <- setdiff(
    required_variables,
    names(design$variables)
  )

  if (length(missing_variables) > 0) {
    stop(
      "Missing variables: ",
      paste(missing_variables, collapse = ", ")
    )
  }

  # Fit survey-weighted logistic regression
  model_formula <- reformulate(
    predictors,
    response = outcome
  )

  model <- svyglm(
    model_formula,
    design = design,
    family = quasibinomial()
  )

  # Extract odds ratios and confidence intervals
  coefficients <- coef(model)
  confidence <- confint(model)

  results <- data.frame(
    variable = names(coefficients),
    odds_ratio = exp(coefficients),
    lower_95 = exp(confidence[, 1]),
    upper_95 = exp(confidence[, 2]),
    p_value = summary(model)$coefficients[, 4],
    row.names = NULL
  )

  list(
    model = model,
    results = results
  )
}

message("Maternal logistic regression function loaded.")
