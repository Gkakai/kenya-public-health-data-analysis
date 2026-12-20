
# KDHS 2022 - Survey Design Setup
# Maternal Healthcare Analysis

library(haven)
library(dplyr)
library(survey)
library(here)

# Expected dataset location
data_dir <- here("data", "raw")

# Find downloaded Stata files
data_files <- list.files(
  data_dir,
  pattern = "\\.dta$",
  full.names = TRUE,
  recursive = TRUE,
  ignore.case = TRUE
)

if (length(data_files) == 0) {

  message("KDHS microdata not yet available.")
  message("Survey design setup is ready for implementation.")

} else {

  message("KDHS datasets found:")
  print(basename(data_files))

  message("Before creating the survey design, confirm:")
  message("- Correct dataset and eligible population")
  message("- Sampling weight")
  message("- PSU variable")
  message("- Strata variable")
  message("- Any required weight scaling")
}
