
# ============================================================
# PROJECT: Maternal Healthcare Utilization in Kenya
# DATA: Kenya Demographic and Health Survey 2022
# SCRIPT: 01_import_data.R
# PURPOSE: Import and inspect approved survey data
# ============================================================

library(haven)
library(dplyr)
library(here)

# Confirm project directory
here::here()

# Locate the approved maternal dataset
maternal_file <- here(
  "data", "raw", "REC41.dta"
)

# Check whether the file exists
if (!file.exists(maternal_file)) {
  stop("Maternal dataset not found. Check data/raw/.")
}

# Import dataset
maternal_raw <- haven::read_dta(maternal_file)

# Initial inspection
cat("Number of observations:",
    nrow(maternal_raw), "\n")

cat("Number of variables:",
    ncol(maternal_raw), "\n")

# Inspect variable names
names(maternal_raw)

# Inspect dataset structure
glimpse(maternal_raw)

# Inspect variable labels
variable_labels <- data.frame(
  variable = names(maternal_raw),
  label = vapply(
    maternal_raw,
    function(x) {
      label <- attr(x, "label")
      if (is.null(label)) "" else as.character(label)
    },
    character(1)
  )
)

print(variable_labels)

# Do not export or publish raw survey records.
