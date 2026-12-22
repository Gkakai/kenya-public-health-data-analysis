# Kenya Public Health Data Analysis

## Maternal Healthcare in Kenya

**An analysis of the 2022 Kenya Demographic and Health Survey (KDHS)**

![R](https://img.shields.io/badge/R-Statistical%20Analysis-276DC3?logo=r)
![Quarto](https://img.shields.io/badge/Report-Quarto-blue)
![Status](https://img.shields.io/badge/Status-Completed%20Initial%20Analysis-success)

## Project Overview

This project investigates maternal and newborn healthcare utilisation in Kenya using individual-level data from the **2022 Kenya Demographic and Health Survey (KDHS)**.

The analysis applies R programming and complex survey statistical methods to examine antenatal care, skilled birth attendance, facility delivery, caesarean section and newborn health checks.

It also explores differences in healthcare utilisation across geographical and residential groups and investigates factors associated with facility delivery.

The project demonstrates a reproducible public health data analysis workflow, from raw data preparation and validation to statistical modelling, visualisation and reporting.

## Research Objectives

1. Estimate national coverage of selected maternal and newborn healthcare indicators.
2. Examine antenatal care attendance and skilled birth attendance.
3. Assess facility delivery and caesarean section prevalence.
4. Examine newborn health checks following delivery or discharge.
5. Compare healthcare indicators across survey regions and urban/rural residence.
6. Investigate factors associated with facility delivery using survey-weighted logistic regression.

## Data Source

**Kenya Demographic and Health Survey 2022**

The survey was conducted by the Kenya National Bureau of Statistics (KNBS) in collaboration with ICF.

The project uses the KDHS Individual Recode dataset, focusing on selected variables relating to women's maternal healthcare experiences and their most recent birth.

The prepared analytical dataset contains **10,391 records and 99 variables**.

The analysis accounts for the complex survey design using:
- Individual sample weights.
- Primary sampling units.
- Sampling strata.

**Important:** Original restricted DHS microdata are not included in this public repository. Users must obtain authorised access through [The DHS Program](https://dhsprogram.com/).

## Key National Findings

The following are survey-weighted estimates calculated from the prepared KDHS 2022 individual-level dataset.

| Indicator | Weighted estimate |
|---|---:|
| Four or more antenatal care visits | 67.2% |
| Skilled birth attendance | 89.7% |
| Facility delivery | 88.9% |
| Caesarean section | 16.8% |
| Newborn health check after delivery/discharge | 32.3% |

These estimates are based on the project's defined analytical sample and indicator definitions. They should not automatically be treated as official published KDHS headline estimates.

## Analytical Methods

### 1. Data preparation
- Importing Stata survey datasets into R.
- Selecting relevant maternal healthcare variables.
- Constructing analytical indicators.
- Cleaning and validating the prepared dataset.
- Checking missing values, duplicate identifiers and survey weights.

### 2. Descriptive analysis
- National survey-weighted proportions.
- Standard errors and 95% confidence intervals.
- Indicator visualisations.

### 3. Subgroup analysis
- Urban and rural comparisons.
- Regional comparisons.
- Weighted maternal healthcare estimates across population groups.

### 4. Logistic regression
Survey-weighted logistic regression was used to examine factors associated with facility delivery.

Explanatory variables included:
- Maternal age.
- Educational attainment.
- Household wealth.
- Urban/rural residence.
- Survey region.

Odds ratios, confidence intervals and p-values were extracted for interpretation.

## Tools and Technologies

| Tool | Application |
|---|---|
| R | Data management and statistical analysis |
| RStudio | R development environment |
| haven | Importing Stata datasets |
| tidyverse | Data manipulation |
| survey | Complex survey analysis |
| ggplot2 | Data visualisation |
| broom | Statistical model output |
| Quarto | Reproducible reporting |
| Git and GitHub | Version control and project sharing |

## Project Structure

```text
kenya-public-health-data-analysis/
│
├── data/
│   ├── raw/
│   │   └── kdhs/
│   ├── interim/
│   ├── metadata/
│   └── processed/
│
├── documentation/
│   ├── analysis_plan.md
│   ├── maternal_health_indicators.md
│   └── maternal_variable_map.md
│
├── R/
│   ├── 00_setup.R
│   ├── 01_inspect_kdhs_data.R
│   ├── 02_import_kdhs_data.R
│   ├── 03_inspect_maternal_variables.R
│   ├── 04_prepare_maternal_dataset.R
│   ├── 05_validate_maternal_data.R
│   ├── 06_survey_setup.R
│   ├── 07_weighted_analysis_functions.R
│   ├── 08_run_maternal_analysis.R
│   ├── 09_maternal_logistic_regression.R
│   ├── 10_maternal_baseline_reference.R
│   ├── 11_maternal_subgroup_analysis.R
│   └── 12_maternal_logistic_regression.R
│
├── outputs/
│   ├── figures/
│   └── tables/
│
├── reports/
│   ├── maternal_health_analysis.qmd
│   └── maternal_health_analysis.html
│
├── README.md
├── renv.lock
└── Kenya_Public_Health_Data_Analysis.Rproj
```

## Main Project Outputs

### Research report

The complete Quarto report presents the methodology, national estimates, subgroup comparisons, regression findings, visualisations and limitations.

**Report:** `reports/maternal_health_analysis.html`

### Tables

- `outputs/tables/national_maternal_health_indicators.csv`
- `outputs/tables/maternal_health_subgroup_results.csv`
- `outputs/tables/facility_delivery_logistic_regression.csv`
- `outputs/tables/maternal_data_missing_values.csv`

### Figures

- `outputs/figures/national_maternal_health_indicators.png`
- `outputs/figures/maternal_health_urban_rural.png`
- `outputs/figures/maternal_health_by_region.png`

## Reproducibility

The project uses an organised R workflow and `renv.lock` to record package dependencies.

To reproduce the analysis:

1. Obtain authorised access to KDHS 2022 microdata.
2. Place the required Stata datasets in their corresponding directories under `data/raw/kdhs/`.
3. Open the RStudio project.
4. Restore the recorded R package environment where available.
5. Execute the analysis scripts in their required dependency order.
6. Render the Quarto report.

The rendered report and exported outputs are available in the repository.

## Limitations

- The analysis uses selected variables from the KDHS Individual Recode dataset.
- The analytical sample is based on records with valid delivery-place information.
- Indicator denominators vary depending on valid responses and survey question routing.
- Some delivery-place categories are excluded from the binary facility-delivery comparison.
- Logistic regression identifies associations, not causal effects.
- Findings should be interpreted with reference to the survey design, indicator definitions and confidence intervals.

## References

Kenya National Bureau of Statistics (KNBS) and ICF. (2023). *Kenya Demographic and Health Survey 2022: Summary Report*. Nairobi, Kenya, and Rockville, Maryland, USA.

The DHS Program: https://dhsprogram.com/

## Author

**Gilbert Kakai**

Statistics | Data Analysis | Research & Information Management

Interested in public health analytics, statistical modelling, research and monitoring, evaluation and learning.
