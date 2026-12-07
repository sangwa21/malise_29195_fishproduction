
# Dataset Card

## 1. Dataset Information

- **Dataset name:** Aquaculture Quantity
- **File name:** Aquaculture_Quantity.csv
- **Source organization:** Food and Agriculture Organization of the United Nations (FAO)
- **Database:** FAO Fishery and Aquaculture Statistics (FishStat)
- **Source page:** https://www.fao.org/statistics/data-collection/fishery-and-aquaculture/en
- **Date collected:** 24 November 2026
- **Dataset release:** March 2026
- **File format:** CSV (Comma-Separated Values)
- **File size:** Approximately 4.8 MB
- **Number of records:** 107,419
- **Number of columns:** 8

## 2. Purpose of the Dataset

The dataset contains global aquaculture production quantity statistics. It provides information about production by country or area, species, FAO area, aquatic environment and year.

This project uses the dataset to study Rwanda's aquaculture production. Rwanda records are identified using country code 646.

## 3. Licence and Usage

The dataset was obtained from the FAO FishStat database.

According to the FAO Statistical Database Terms of Use, FAO corporate statistical database datasets are generally provided under the Creative Commons Attribution 4.0 International (CC BY 4.0) licence unless their specific metadata or webpage states otherwise.

FAO must be properly acknowledged when the data is used. Any third-party restrictions stated in the dataset metadata must also be respected.

Terms of use:
https://www.fao.org/contact-us/terms/db-terms-of-use/en

## 4. Dataset Structure

The CSV file contains the following columns:

| Column | Description |
|---|---|
| COUNTRY.UN_CODE | Country or area identification code |
| SPECIES.ALPHA_3_CODE | Species identification code |
| AREA.CODE | FAO area identification code |
| ENVIRONMENT.ALPHA_2_CODE | Aquatic environment identification code |
| MEASURE | Production measure code |
| PERIOD | Year of the production record |
| VALUE | Recorded aquaculture production quantity |
| STATUS | Status code associated with the record |

The codes are retained as provided by FAO. Their official descriptions should be obtained from FAO metadata rather than guessed.

## 5. Meaning of One Record

One row represents an aquaculture production quantity observation for a particular country or area, species, FAO area, aquatic environment, measure and year. The VALUE column contains the recorded quantity, while STATUS provides the associated status code.

## 6. Data Quality Assessment

The original dataset was inspected before cleaning.

| Quality check | Result |
|---|---:|
| Total records | 107,419 |
| Total columns | 8 |
| Missing values | 0 |
| Exact duplicate rows | 0 |
| Duplicate observation combinations | 0 |
| Zero production values | 30,585 |
| Negative production values | 0 |

Zero values have not been removed because they may carry meaning in the original statistics. Further checks, including code variations and data types, will be documented before cleaning.

**Important:** No cleaning or modification has been performed on the original raw dataset.

## 7. Rwanda Project Scope

The original dataset contains global aquaculture production records. This project focuses on Rwanda by filtering records with country code 646.

The Rwanda subset contains 146 records covering the years 1978 to 2024.

The original global dataset is preserved in its raw form. Data cleaning and transformation will be carried out in later project phases.

## 8. Limitations

- The dataset contains coded values that require official FAO metadata for full interpretation.
- It contains global statistics, not only Rwanda records.
- It provides aquaculture production quantities and does not represent capture fisheries.
- The dataset does not describe individual fish farms or their internal operations.

## 9. References

Food and Agriculture Organization of the United Nations. (2026). Global aquaculture production statistics. FAO FishStat. https://www.fao.org/fishery/en/collection/aquaculture

Food and Agriculture Organization of the United Nations. (n.d.). FAO Statistical Database Terms of Use. https://www.fao.org/contact-us/terms/db-terms-of-use/en
