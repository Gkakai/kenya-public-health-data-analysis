
# ============================================================
# PROJECT: Kenya Public Health Data Analysis
# SCRIPT: 04_prepare_maternal_dataset.R
# PURPOSE: Prepare maternal healthcare analysis dataset
# SOURCE: KDHS 2022 Individual Recode
# ============================================================

library(haven)
library(dplyr)

# Import source dataset
individual_file <- file.path(
  "data", "raw", "kdhs",
  "individual_recode", "KEIR8CFL.DTA"
)

individual <- read_dta(individual_file)

# Select maternal health and survey variables
maternal_data <- individual %>%
  select(
    caseid,
    v005, v021, v022, v024, v025,
    v106, v190, v012,
    m14_1, m15_1, m17_1,
    m3a_1:m3n_1,
    m42c_1, m42d_1, m42e_1,
    m70_1, m71_1
  ) %>%
  filter(!is.na(m15_1)) %>%
  mutate(
    sample_weight = as.numeric(v005) / 1000000,
    
    anc_visits = as.numeric(m14_1),
    
    anc_4plus = case_when(
      is.na(m14_1) ~ NA_real_,
      as.numeric(m14_1) >= 98 ~ NA_real_,
      as.numeric(m14_1) >= 4 ~ 1,
      TRUE ~ 0
    )
  )

# Create processed data directory
dir.create(
  "data/processed",
  recursive = TRUE,
  showWarnings = FALSE
)

# Save analysis dataset
saveRDS(
  maternal_data,
  "data/processed/maternal_health_analysis.rds"
)

write.csv(
  maternal_data,
  "data/processed/maternal_health_analysis.csv",
  row.names = FALSE
)

# Report preparation results
cat("Eligible records:", nrow(maternal_data), "\n")
cat("Variables:", ncol(maternal_data), "\n")

message("Maternal analysis dataset prepared and saved.")
