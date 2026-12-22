
# ============================================================
# KDHS 2022 - Maternal Data Validation
# ============================================================

library(dplyr)
library(tibble)

# Load prepared dataset
maternal_data <- readRDS(
  "data/processed/maternal_health_analysis.rds"
)

# Dataset overview
cat("Rows:", nrow(maternal_data), "\n")
cat("Columns:", ncol(maternal_data), "\n")

# Missing values
missing_summary <- tibble(
  variable = names(maternal_data),
  missing_count = vapply(
    maternal_data,
    function(x) sum(is.na(x)),
    numeric(1)
  )
) %>%
  mutate(
    missing_percentage = round(
      missing_count / nrow(maternal_data) * 100, 2
    )
  )

print(missing_summary, n = Inf)

# Check duplicate respondent IDs
cat(
  "Duplicate IDs:",
  sum(duplicated(maternal_data$caseid)),
  "\n"
)

# Check survey weights
cat(
  "Invalid survey weights:",
  sum(is.na(maternal_data$sample_weight) |
        maternal_data$sample_weight <= 0),
  "\n"
)

# Save validation results
write.csv(
  missing_summary,
  "outputs/tables/maternal_data_missing_values.csv",
  row.names = FALSE
)

message("Maternal data validation completed.")
