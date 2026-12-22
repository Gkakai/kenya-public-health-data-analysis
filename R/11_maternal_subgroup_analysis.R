
# ============================================================
# SCRIPT: 11_maternal_subgroup_analysis.R
# PURPOSE: Compare maternal health indicators by residence
#          and region
# ============================================================

library(survey)
library(dplyr)
library(tibble)
library(haven)
library(ggplot2)

options(survey.lonely.psu = "adjust")

kdhs_design <- readRDS(
  "data/processed/kdhs_survey_design.rds"
)


# Create analysis indicators and readable group labels
kdhs_design$variables <- kdhs_design$variables %>%
  mutate(
    anc_4plus = as.numeric(anc_4plus),
    
    skilled_birth = case_when(
      m3a_1 == 1 | m3b_1 == 1 ~ 1,
      m3a_1 == 0 & m3b_1 == 0 ~ 0,
      TRUE ~ NA_real_
    ),
    
    facility_delivery = case_when(
      m15_1 %in% c(21, 22, 23, 31, 32, 41, 43, 44) ~ 1,
      m15_1 %in% c(11, 12) ~ 0,
      TRUE ~ NA_real_
    ),
    
    c_section = case_when(
      m17_1 == 1 ~ 1,
      m17_1 == 0 ~ 0,
      TRUE ~ NA_real_
    ),
    
    newborn_check = case_when(
      m70_1 == 1 ~ 1,
      m70_1 == 0 ~ 0,
      TRUE ~ NA_real_
    ),
    
    region_group = haven::as_factor(v024),
    residence_group = haven::as_factor(v025)
  )


indicators <- c(
  "anc_4plus",
  "skilled_birth",
  "facility_delivery",
  "c_section",
  "newborn_check"
)

indicator_labels <- c(
  anc_4plus = "Four or more ANC visits",
  skilled_birth = "Skilled birth attendance",
  facility_delivery = "Facility delivery",
  c_section = "Caesarean section",
  newborn_check = "Newborn health check"
)

# Function to calculate estimates for each group

calculate_group_estimates <- function(design, group_variable) {
  
  group_values <- unique(
    as.character(design$variables[[group_variable]])
  )
  
  group_values <- sort(group_values[!is.na(group_values)])
  
  output <- list()
  
  for (group_value in group_values) {
    
    # Correctly subset the complex survey design
    keep_rows <- !is.na(design$variables[[group_variable]]) &
      as.character(design$variables[[group_variable]]) == group_value
    
    group_design <- design[keep_rows, ]
    
    for (indicator in indicators) {
      
      valid_n <- sum(
        !is.na(group_design$variables[[indicator]])
      )
      
      estimate <- svymean(
        as.formula(paste0("~", indicator)),
        group_design,
        na.rm = TRUE
      )
      
      ci <- confint(estimate)
      
      output[[length(output) + 1]] <- tibble(
        group = group_value,
        indicator = unname(indicator_labels[indicator]),
        valid_records = valid_n,
        weighted_percentage = as.numeric(coef(estimate)[1]) * 100,
        standard_error = as.numeric(SE(estimate)[1]) * 100,
        lower_95_ci = as.numeric(ci[1, 1]) * 100,
        upper_95_ci = as.numeric(ci[1, 2]) * 100
      )
    }
  }
  
  bind_rows(output) %>%
    mutate(
      across(
        c(weighted_percentage, standard_error,
          lower_95_ci, upper_95_ci),
        ~ round(.x, 2)
      )
    )
}


# Urban/rural estimates
residence_results <- calculate_group_estimates(
  kdhs_design,
  "residence_group"
) %>%
  mutate(comparison = "Residence")

# Regional estimates
region_results <- calculate_group_estimates(
  kdhs_design,
  "region_group"
) %>%
  mutate(comparison = "Region")

# Combine results
subgroup_results <- bind_rows(
  residence_results,
  region_results
) %>%
  select(
    comparison, group, indicator, valid_records,
    weighted_percentage, standard_error,
    lower_95_ci, upper_95_ci
  )

# Save tables
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

write.csv(
  subgroup_results,
  "outputs/tables/maternal_health_subgroup_results.csv",
  row.names = FALSE
)

saveRDS(
  subgroup_results,
  "data/processed/maternal_health_subgroup_results.rds"
)

# Urban/rural chart
residence_plot <- residence_results %>%
  ggplot(
    aes(
      x = indicator,
      y = weighted_percentage,
      fill = group
    )
  ) +
  geom_col(position = "dodge") +
  coord_flip() +
  labs(
    title = "Maternal Healthcare by Place of Residence",
    subtitle = "KDHS 2022 | Weighted estimates",
    x = NULL,
    y = "Weighted percentage (%)",
    fill = "Residence"
  ) +
  theme_minimal(base_size = 12)

ggsave(
  "outputs/figures/maternal_health_urban_rural.png",
  residence_plot,
  width = 11,
  height = 7,
  dpi = 300
)

# Regional chart
region_plot <- region_results %>%
  ggplot(
    aes(
      x = reorder(group, weighted_percentage),
      y = weighted_percentage,
      fill = indicator
    )
  ) +
  geom_col(position = "dodge") +
  coord_flip() +
  labs(
    title = "Maternal Healthcare Across Kenyan Regions",
    subtitle = "KDHS 2022 | Weighted estimates",
    x = "Region",
    y = "Weighted percentage (%)",
    fill = "Indicator"
  ) +
  theme_minimal(base_size = 11)

ggsave(
  "outputs/figures/maternal_health_by_region.png",
  region_plot,
  width = 13,
  height = 9,
  dpi = 300
)

print(subgroup_results)

cat("\nSubgroup analysis completed successfully.\n")
