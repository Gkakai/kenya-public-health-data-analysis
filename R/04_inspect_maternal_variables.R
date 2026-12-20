
# Inspect KDHS variable names and labels
# Purpose: Prepare a variable dictionary for maternal health analysis

library(haven)
library(dplyr)
library(purrr)
library(tibble)
library(here)

# Locate downloaded datasets
data_files <- list.files(
  here("data", "raw"),
  pattern = "\\.dta$",
  full.names = TRUE,
  recursive = TRUE,
  ignore.case = TRUE
)

if (length(data_files) == 0) {
  message("No KDHS microdata found in data/raw.")
  message("Download and place the approved datasets there before proceeding.")
} else {

  # Extract variable names and labels from each dataset
  variable_dictionary <- map_dfr(data_files, function(file) {

    dataset <- read_dta(file, n_max = 0)

    tibble(
      dataset = basename(file),
      variable = names(dataset),
      description = map_chr(
        dataset,
        ~ {
          label <- attr(.x, "label")
          if (is.null(label)) NA_character_ else as.character(label)
        }
      )
    )
  })

  # Save the dictionary
  output_dir <- here("outputs", "tables")
  dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

  write.csv(
    variable_dictionary,
    file.path(output_dir, "kdhs_variable_dictionary.csv"),
    row.names = FALSE
  )

  # Display potentially relevant maternal health variables
  maternal_variables <- variable_dictionary %>%
    filter(grepl(
      "^(m[0-9]+|v005|v021|v022|v024|v025|v106|v190)$",
      variable,
      ignore.case = TRUE
    ))

  print(maternal_variables, n = Inf)

  message("Variable dictionary successfully created.")
}
