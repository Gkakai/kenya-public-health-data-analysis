
library(tidyverse)
library(here)

# KDHS 2022 published national baseline indicators
maternal_data <- tibble(
  indicator = c(
    "Skilled antenatal care",
    "Four or more ANC visits",
    "First ANC visit in first trimester",
    "Facility delivery",
    "Postnatal care within 2 days",
    "Caesarean section"
  ),
  percentage = c(98, 66, 29, 88, 78, 17)
)

# Order indicators for plotting
maternal_data <- maternal_data |>
  arrange(percentage) |>
  mutate(indicator = factor(indicator, levels = indicator))

# Save indicator dataset
write_csv(
  maternal_data,
  here("outputs", "tables", "maternal_health_baseline.csv")
)

# Create chart
p <- ggplot(maternal_data,
            aes(x = percentage, y = indicator)) +
  geom_col(fill = "steelblue", width = 0.7) +
  geom_text(
    aes(label = paste0(percentage, "%")),
    hjust = -0.3,
    size = 4
  ) +
  scale_x_continuous(
    limits = c(0, 110),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Maternal Healthcare in Kenya",
    subtitle = "National indicators | KDHS 2022",
    x = "Percentage (%)",
    y = NULL,
    caption = "Source: Kenya Demographic and Health Survey 2022"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

# Display chart
print(p)

# Export chart
ggsave(
  here("outputs", "figures", "maternal_health_baseline.png"),
  plot = p,
  width = 10,
  height = 6,
  dpi = 300
)

message("Maternal health baseline analysis completed.")
