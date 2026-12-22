
# ============================================================
# PROJECT: Kenya Public Health Data Analysis
# SCRIPT: 08_run_maternal_analysis.R
# PURPOSE: Calculate weighted national maternal health indicators
# DATA: Kenya Demographic and Health Survey (KDHS) 2022
# ============================================================

library(survey)
library(dplyr)
library(tibble)

options(survey.lonely.psu = "adjust")

# Load the prepared complex survey design
kdhs_design <- readRDS(
  "data/processed/kdhs_survey_design.rds"
)

# Create outcome indicators
kdhs_design$variables <- kdhs_design$variables %>%
  mutate(
    # Four or more antenatal care visits
    anc_4plus = as.numeric(anc_4plus),
    
    # Skilled birth attendance
    skilled_birth = case_when(
      m3a_1 == 1 | m3b_1 == 1 ~ 1,
      m3a_1 == 0 & m3b_1 == 0 ~ 0,
      TRUE ~ NA_real_
    ),
    
    # Facility delivery
    facility_delivery = case_when(
      m15_1 %in% c(21, 22, 23, 31, 32, 41, 43, 44) ~ 1,
      m15_1 %in% c(11, 12) ~ 0,
      TRUE ~ NA_real_
    ),
    
    # Caesarean section
    c_section = case_when(
      m17_1 == 1 ~ 1,
      m17_1 == 0 ~ 0,
      TRUE ~ NA_real_
    ),
    
    # Newborn health check after delivery/discharge
    newborn_check = case_when(
      m70_1 == 1 ~ 1,
      m70_1 == 0 ~ 0,
      TRUE ~ NA_real_
    )
  )

# Define indicators
indicators <- c(
  "anc_4plus",
  "skilled_birth",
  "facility_delivery",
  "c_section",
  "newborn_check"
)

indicator_labels <- c(
  "Four or more antenatal care visits",
  "Skilled birth attendance",
  "Facility delivery",
  "Caesarean section",
  "Newborn health check after delivery/discharge"
)

# Calculate weighted estimates and confidence intervals
results <- lapply(seq_along(indicators), function(i) {
  
  variable <- indicators[i]
  
  estimate <- svymean(
    as.formula(paste0("~", variable)),
    design = kdhs_design,
    na.rm = TRUE
  )
  
  ci <- confint(estimate)
  
  tibble(
    indicator = indicator_labels[i],
    valid_records = sum(!is.na(kdhs_design$variables[[variable]])),
    weighted_percentage = as.numeric(coef(estimate)[1]) * 100,
    standard_error = as.numeric(SE(estimate)[1]) * 100,
    lower_95_ci = as.numeric(ci[1, 1]) * 100,
    upper_95_ci = as.numeric(ci[1, 2]) * 100
  )
})

national_results <- bind_rows(results) %>%
  mutate(
    across(
      c(weighted_percentage, standard_error,
        lower_95_ci, upper_95_ci),
      ~ round(.x, 2)
    )
  )

# Save results
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

write.csv(
  national_results,
  "outputs/tables/national_maternal_health_indicators.csv",
  row.names = FALSE
)

saveRDS(
  national_results,
  "data/processed/national_maternal_results.rds"
)

print(national_results)

cat("\nNational maternal health analysis completed successfully.\n")

# ============================================================
# NATIONAL MATERNAL HEALTH INDICATORS - VISUALISATION
# ============================================================

library(ggplot2)

indicator_plot <- ggplot(
  national_results,
  aes(
    x = reorder(indicator, weighted_percentage),
    y = weighted_percentage
  )
) +
  geom_col(fill = "#167D9A", width = 0.65) +
  geom_text(
    aes(label = paste0(weighted_percentage, "%")),
    hjust = -0.15,
    size = 4
  ) +
  coord_flip() +
  scale_y_continuous(
    limits = c(0, 110),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Maternal and Newborn Healthcare in Kenya",
    subtitle = "KDHS 2022 | National survey-weighted estimates",
    x = NULL,
    y = "Weighted percentage (%)",
    caption = "Source: Kenya Demographic and Health Survey 2022"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold"),
    axis.text.y = element_text(size = 10)
  )

ggsave(
  "outputs/figures/national_maternal_health_indicators.png",
  plot = indicator_plot,
  width = 11,
  height = 7,
  dpi = 300
)

print(indicator_plot)

cat("National maternal health chart saved successfully.\n")
