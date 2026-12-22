source("R/01_inspect_kdhs_data.R")
# Kenya Public Health Data Analysis
# Maternal Health - KDHS 2022

library(haven)
library(dplyr)
library(janitor)

# Check data directory
data_dir <- here::here("data", "raw")

# Find downloaded Stata datasets
files <- list.files(
  data_dir,
  pattern = "\\.dta$",
  full.names = TRUE
)

print(files)

# Stop if no dataset is available
if (length(files) == 0) {
  message("No KDHS datasets downloaded yet.")
} else {

  # Import first dataset
  kdhs <- read_dta(files[1]) |>
    clean_names()

  # Inspect dataset
  print(dim(kdhs))
  print(names(kdhs))
  glimpse(kdhs)
}
