
# ============================================================
# PROJECT: Kenya Public Health Data Analysis
# DATA: KDHS 2022
# SCRIPT: 02_import_kdhs_data.R
# PURPOSE: Import the approved KDHS datasets
# ============================================================

library(haven)

# Individual Recode
individual_file <- file.path(
  "data", "raw", "kdhs",
  "individual_recode", "KEIR8CFL.DTA"
)

# Pregnancy/Postnatal Recode
pregnancy_file <- file.path(
  "data", "raw", "kdhs",
  "pregnancy_postnatal_recode", "KENR8CFL.DTA"
)

# Confirm files exist
if (!file.exists(individual_file)) {
  stop("Individual Recode dataset not found.")
}

if (!file.exists(pregnancy_file)) {
  stop("Pregnancy/Postnatal Recode dataset not found.")
}

# Import datasets
individual <- read_dta(individual_file)
pregnancy <- read_dta(pregnancy_file)

# Report dimensions
cat("Individual Recode:", nrow(individual), "rows;",
    ncol(individual), "columns\n")

cat("Pregnancy/Postnatal Recode:", nrow(pregnancy),
    "rows;", ncol(pregnancy), "columns\n")

message("KDHS datasets imported successfully.")
