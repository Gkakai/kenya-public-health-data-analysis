
# KDHS 2022 - Weighted Analysis Functions
# These functions work with a correctly specified survey design.

library(survey)

# 1. Calculate a weighted proportion and 95% confidence interval
weighted_proportion <- function(design, outcome) {

  if (!outcome %in% names(design$variables)) {
    stop("Outcome variable not found in survey design.")
  }

  values <- design$variables[[outcome]]

  if (!is.numeric(values) &&
      !is.integer(values) &&
      !is.logical(values)) {
    stop("Outcome must be coded numerically as 0 and 1.")
  }

  result <- svymean(
    as.formula(paste0("~", outcome)),
    design,
    na.rm = TRUE
  )

  interval <- confint(result)

  data.frame(
    indicator = outcome,
    estimate = as.numeric(coef(result)[1]),
    standard_error = as.numeric(SE(result)[1]),
    lower_95 = interval[1, 1],
    upper_95 = interval[1, 2]
  )
}


# 2. Compare weighted proportions across groups
weighted_by_group <- function(design, outcome, group) {

  required_variables <- c(outcome, group)

  if (!all(required_variables %in% names(design$variables))) {
    stop("One or more variables are missing from survey design.")
  }

  formula <- as.formula(paste0("~", outcome))
  group_formula <- as.formula(paste0("~", group))

  svyby(
    formula,
    group_formula,
    design,
    svymean,
    na.rm = TRUE,
    vartype = c("se", "ci"),
    keep.names = FALSE
  )
}

message("Weighted analysis functions loaded successfully.")
