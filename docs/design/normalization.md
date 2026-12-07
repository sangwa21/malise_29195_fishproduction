
# Data Normalization – Rwanda Fish Production and Sustainability Monitoring System

**Student:** Malise Uwase Sangwa  
**Student ID:** 29195  
**Project:** Rwanda Fish Production and Sustainability Monitoring System

## 1. Introduction

This document explains how the FAO Aquaculture Quantity dataset is organized and how it will be transformed into a normalized relational database.

The project focuses only on Rwanda's aquaculture production records. Rwanda is identified by country code 646 in the dataset.

## 2. Unnormalized Form (UNF)

The original dataset contains the following fields:

- COUNTRY.UN_CODE
- SPECIES.ALPHA_3_CODE
- AREA.CODE
- ENVIRONMENT.ALPHA_2_CODE
- MEASURE
- PERIOD
- VALUE
- STATUS

Example records:

| Country | Species | Area | Environment | Measure | Year | Value | Status |
|---|---|---|---|---|---|---|---|
| 646 | FCP | 1 | IN | Q_tlw | 1983 | 3 | A |
| 646 | FCP | 1 | IN | Q_tlw | 1985 | 4 | A |
| 646 | TLN | 1 | IN | Q_tlw | 1978 | 18 | A |

The original dataset is already flat, but it is treated as the starting point for normalization.

## 3. First Normal Form (1NF)

The dataset satisfies 1NF because:

- Each column contains a single value in every row.
- There are no repeating groups.
- Each row represents one aquaculture production observation.

Therefore, no structural split is required at this stage. The original eight fields remain in one table.

## 4. Second Normal Form (2NF)

The proposed composite key for a production observation consists of:

- Country code
- Species code
- Area code
- Environment code
- Measure code
- Year

The production quantity (VALUE) and status (STATUS) depend on the complete combination of these key fields.

The observation table therefore keeps the quantity and status together with the complete observation key.

This design avoids treating a production quantity as if it depended on only one part of the composite key.

## 5. Third Normal Form (3NF)

To reduce repeated descriptive information and separate reference data from production observations, the database will use the following related tables:

| Table | Purpose |
|---|---|
| COUNTRIES | Stores Rwanda's country code and official name |
| SPECIES | Stores species codes and their official descriptions |
| FAO_AREAS | Stores area codes and their official descriptions |
| ENVIRONMENTS | Stores environment codes and their descriptions |
| MEASURES | Stores measurement codes and their descriptions |
| STATUSES | Stores FAO status codes and their descriptions |
| AQUACULTURE_PRODUCTION | Stores yearly production observations and references the lookup tables |

Only codes found in Rwanda's filtered records will be included in these tables. No production records from other countries will be loaded.

The AQUACULTURE_PRODUCTION table will use foreign keys to connect each observation to its corresponding reference records.

This separation reduces repeated descriptive data and makes reference information easier to maintain.

## 6. Functional Dependencies

The proposed observation key is:

(COUNTRY_CODE, SPECIES_CODE, AREA_CODE, ENVIRONMENT_CODE, MEASURE_CODE, YEAR)

The production quantity and status depend on the complete observation key.

Each lookup table uses its own code as its primary key, with its official description depending on that code.

The proposed key must be verified against the Rwanda-only dataset before implementation.

## 7. Conclusion

The original dataset already satisfies the basic structure of 1NF. The proposed logical design separates reference information from production observations to create a more organized relational database in 3NF.

The final database will contain Rwanda's aquaculture production records only.

## 2NF Verification Using Rwanda Records

The original Rwanda dataset has no repeating groups, and each field contains one value. Its proposed composite primary key is:

(country_code, species_code, area_code, environment_code, measure_code, production_year)

The non-key attributes production_value and status_code depend on the complete composite key. There are no partial dependencies identified. Therefore, the original observation structure already satisfies 2NF, and no additional split is required at this stage.

Example records:

| Country | Species | Area | Environment | Measure | Year | Value | Status |
|---|---|---|---|---|---|---|---|
| 646 | FCP | 1 | IN | Q_tlw | 1983 | 3 | A |
| 646 | FCP | 1 | IN | Q_tlw | 1985 | 4 | A |
| 646 | FCP | 1 | IN | Q_tlw | 1986 | 10 | I |

## 3NF Decomposition Using Rwanda Records

To achieve the logical 3NF design, reference codes are stored in separate tables. The production table stores the codes as foreign keys instead of repeating their descriptive information.

The following examples show the production records after decomposition:

| Country code | Species code | Area code | Environment code | Measure code | Year | Value | Status code |
|---|---|---|---|---|---|---|---|
| 646 | FCP | 1 | IN | Q_tlw | 1983 | 3 | A |
| 646 | FCP | 1 | IN | Q_tlw | 1985 | 4 | A |
| 646 | FCP | 1 | IN | Q_tlw | 1986 | 10 | I |

The corresponding reference records include:

| Table | Example records |
|---|---|
| COUNTRIES | 646 |
| SPECIES | FCP |
| FAO_AREAS | 1 |
| ENVIRONMENTS | IN |
| MEASURES | Q_tlw |
| STATUSES | A, I |

The official descriptions of these codes will be obtained from FAO metadata rather than guessed.

This decomposition separates reference information from production observations and reduces repeated descriptive data.

