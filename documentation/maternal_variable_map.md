# KDHS 2022 Maternal Health Variable Map

## Dataset
Kenya Demographic and Health Survey 2022  
Primary maternal module: REC41.dta (Maternity)

## Variables for analysis

| Indicator | Variable | Description |
|---|---|---|
| ANC provider | m2a, m2b | Doctor; nurse/midwife/clinical officer |
| Skilled birth assistance | m3a, m3b | Doctor; nurse/midwife/clinical officer |
| First ANC timing | m13 | Month of first antenatal check |
| Number of ANC visits | m14 | Number of antenatal visits |
| Place of delivery | m15 | Place of delivery |
| Caesarean delivery | m17 | Delivery by caesarean section |
| Maternal check before discharge | m62 | Mother's health checked before discharge |
| Timing of check before discharge | m63 | Time of maternal health check |
| Maternal check after discharge/home delivery | m66 | Mother's health checked after discharge or home delivery |
| Timing of check after discharge | m67 | Time of maternal health check |

## Population and survey design variables

To be confirmed in the relevant women's recode file:

- v005: Women's sample weight
- v021: Primary sampling unit
- v022: Sample strata
- v025: Urban/rural residence
- v106: Education level
- v190: Wealth quintile
- v024: Region

## Data preparation notes

- Confirm variable labels and value codes from the downloaded files.
- Identify the correct birth or pregnancy reference period for each indicator.
- Check the relationship between REC41 and the women's recode file before merging.
- Apply survey weights and account for clustering and stratification.
- Do not publish restricted microdata.

## Source

World Bank Microdata Library: Kenya Demographic and Health Survey 2022, REC41 data dictionary.