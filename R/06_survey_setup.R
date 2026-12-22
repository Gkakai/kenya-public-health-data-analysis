
# ============================================================
# KDHS 2022 - Complex Survey Design
# ============================================================

library(survey)
library(haven)

# Load prepared dataset
maternal_data <- readRDS(
  "data/processed/maternal_health_analysis.rds"
)

# Configure survey design
options(survey.lonely.psu = "adjust")

kdhs_design <- svydesign(
  ids = ~v021,
  strata = ~v022,
  weights = ~sample_weight,
  data = maternal_data,
  nest = TRUE
)

# Save survey design for subsequent analysis
saveRDS(
  kdhs_design,
  "data/processed/kdhs_survey_design.rds"
)

cat("Survey design successfully created.\n")
cat("Records:", nrow(maternal_data), "\n")
cat("PSUs:", length(unique(maternal_data$v021)), "\n")
cat("Strata:", length(unique(maternal_data$v022)), "\n")
