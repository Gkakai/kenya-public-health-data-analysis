
# =====================================================
# KENYA PUBLIC HEALTH DATA ANALYSIS
# Theme: Maternal Health
# Dataset: KDHS 2022
# =====================================================

library(tidyverse)
library(haven)
library(janitor)
library(survey)
library(here)

# Project information
project_name <- "Kenya Public Health Data Analysis"
survey_name <- "Kenya Demographic and Health Survey 2022"

# Create output directories
dir.create(here("outputs", "figures"),
           recursive = TRUE, showWarnings = FALSE)

dir.create(here("outputs", "tables"),
           recursive = TRUE, showWarnings = FALSE)

# Check data availability
data_files <- list.files(
  here("data", "raw"),
  pattern = "\\.dta$",
  full.names = TRUE
)

if (length(data_files) == 0) {
  message("KDHS microdata access is pending.")
  message("Analysis framework prepared successfully.")
} else {
  message("KDHS datasets found:")
  print(basename(data_files))
}

message("Maternal health analysis framework ready.")
