# Kenya Public Health Data Analysis

## Maternal Healthcare in Kenya

**Evidence from the 2022 Kenya Demographic and Health Survey (KDHS)**

### Project Overview

This project examines maternal healthcare utilisation and access in Kenya using data from the 2022 Kenya Demographic and Health Survey (KDHS).

The analysis focuses on antenatal care, skilled birth attendance, facility delivery and postnatal care. It aims to describe national patterns and identify potential inequalities in access to maternal healthcare.

### Research Objectives

1. Examine antenatal care coverage and utilisation.
2. Assess skilled birth attendance and facility delivery.
3. Examine postnatal care coverage.
4. Explore differences in maternal healthcare access across population groups.
5. Present findings through statistical analysis and visualisations.

### Data Source

The primary data source is the **2022 Kenya Demographic and Health Survey**, conducted by the Kenya National Bureau of Statistics (KNBS) in collaboration with the DHS Program.

The KDHS 2022 Summary Report is used for the initial national baseline.

Individual-level microdata analysis will be incorporated after access approval from the DHS Program.

### Key National Indicators

The initial baseline includes:

- Skilled antenatal care coverage
- Four or more antenatal care visits
- First antenatal care visit during the first trimester
- Facility delivery
- Maternal postnatal care within two days
- Caesarean section

These figures are published national estimates, not independent estimates calculated from individual-level microdata.

### Tools and Technologies

- R
- RStudio
- Visual Studio Code
- Quarto
- Tidyverse
- Haven
- Survey
- Janitor
- ggplot2
- Git and GitHub

### Project Structure

```text
kenya-public-health-data-analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── documentation/
│   └── maternal_health_indicators.md
│
├── R/
│   ├── 01_inspect_kdhs_data.R
│   ├── 02_maternal_health_analysis.R
│   └── 03_maternal_baseline.R
│
├── outputs/
│   ├── figures/
│   └── tables/
│
├── reports/
│   └── maternal_health_analysis.qmd
│
├── README.md
└── .gitignore
```

### Current Progress

- [x] Project structure established
- [x] Maternal health indicators documented
- [x] National baseline dataset prepared
- [x] Initial visualisation generated
- [x] Quarto report created
- [ ] DHS microdata access approval
- [ ] Individual-level statistical analysis
- [ ] Subnational comparisons
- [ ] Final report and recommendations

### Data Protection

DHS microdata is subject to access and usage conditions. Restricted datasets will not be uploaded to this public repository.

### Author

Gilbert Kakai

Statistics | Data Analysis | Research & Information Management