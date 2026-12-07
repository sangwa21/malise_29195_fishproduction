
# Data Dictionary – Rwanda Fish Production and Sustainability Monitoring System

**Student:** Malise Uwase Sangwa  
**Student ID:** 29195  
**Project:** Rwanda Fish Production and Sustainability Monitoring System

## 1. Introduction

This data dictionary describes the proposed logical database structure for storing Rwanda's aquaculture production records from the FAO Aquaculture Quantity dataset.

The database will contain Rwanda records only, identified by country code 646.

The design contains seven related tables.

## 2. COUNTRIES

**Purpose:** Stores the country represented in the project.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| country_code (PK) | FAO/UN country code | Yes | Yes |
| country_name | Official country name | Yes | No |

Only Rwanda (code 646) will be stored.

## 3. SPECIES

**Purpose:** Stores species reference codes found in Rwanda's records.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| species_code (PK) | FAO species alpha-3 code | Yes | Yes |
| species_name | Official species description | Yes | No |

Only species codes found in the Rwanda dataset will be included. Official descriptions will be taken from FAO metadata.

## 4. FAO_AREAS

**Purpose:** Stores the FAO area codes found in Rwanda's records.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| area_code (PK) | FAO area code | Yes | Yes |
| area_name | Official area description | Yes | No |

The area description will be confirmed using FAO metadata. The code will not automatically be treated as a district.

## 5. ENVIRONMENTS

**Purpose:** Stores aquaculture environment reference codes.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| environment_code (PK) | Environment alpha-2 code | Yes | Yes |
| environment_name | Official environment description | Yes | No |

Only environment codes found in Rwanda's records will be included.

## 6. MEASURES

**Purpose:** Stores the measurement codes used in the dataset.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| measure_code (PK) | FAO measurement code | Yes | Yes |
| measure_name | Official measurement description | Yes | No |

Only measurement codes found in Rwanda's records will be included.

## 7. STATUSES

**Purpose:** Stores the status codes attached to production observations.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| status_code (PK) | FAO status code | Yes | Yes |
| status_description | Official status explanation | Yes | No |

Only status codes found in Rwanda's records will be included. Their meanings will be confirmed using FAO metadata.

## 8. AQUACULTURE_PRODUCTION

**Purpose:** Stores the actual yearly aquaculture production observations.

| Column | Meaning | Required | Unique |
|---|---|---|---|
| country_code (PK, FK) | References COUNTRIES | Yes | No |
| species_code (PK, FK) | References SPECIES | Yes | No |
| area_code (PK, FK) | References FAO_AREAS | Yes | No |
| environment_code (PK, FK) | References ENVIRONMENTS | Yes | No |
| measure_code (PK, FK) | References MEASURES | Yes | No |
| production_year (PK) | Year of the observation | Yes | No |
| production_value | Recorded production quantity | Yes | No |
| status_code (FK) | References STATUSES | Yes | No |

The six fields marked PK form a composite primary key. Together, they identify one production observation.

## 9. Relationships and Cardinality

| Parent table | Child table | Relationship |
|---|---|---|
| COUNTRIES | AQUACULTURE_PRODUCTION | One-to-many |
| SPECIES | AQUACULTURE_PRODUCTION | One-to-many |
| FAO_AREAS | AQUACULTURE_PRODUCTION | One-to-many |
| ENVIRONMENTS | AQUACULTURE_PRODUCTION | One-to-many |
| MEASURES | AQUACULTURE_PRODUCTION | One-to-many |
| STATUSES | AQUACULTURE_PRODUCTION | One-to-many |

Each production observation must reference one existing record in each lookup table. A lookup record may be referenced by many production observations.

## 10. Key and Constraint Summary

- Each lookup table has a primary key based on its code.
- AQUACULTURE_PRODUCTION has a composite primary key.
- Foreign keys connect production observations to the lookup tables.
- Required fields must not contain NULL values.
- Production values must not be negative.
- Production years must be valid years.
- Code descriptions must come from verified FAO metadata.

## 11. Notes

This is the logical data dictionary. Oracle data types, column sizes, and detailed constraint names will be specified during physical database design.

The composite key and uniqueness must be verified against the complete Rwanda-only dataset before implementation.

##  Raw Dataset to 3NF Table Mapping

The original FAO CSV contains eight columns. Each column is mapped to the following target table and column.

| Original CSV column | Target table | Target column |
|---|---|---|
| COUNTRY.UN_CODE | COUNTRIES | country_code |
| SPECIES.ALPHA_3_CODE | SPECIES | species_code |
| AREA.CODE | FAO_AREAS | area_code |
| ENVIRONMENT.ALPHA_2_CODE | ENVIRONMENTS | environment_code |
| MEASURE | MEASURES | measure_code |
| PERIOD | AQUACULTURE_PRODUCTION | production_year |
| VALUE | AQUACULTURE_PRODUCTION | production_value |
| STATUS | STATUSES and AQUACULTURE_PRODUCTION | status_code |

### Planned Data Type Conversions

| Original field | Planned logical type | Reason |
|---|---|---|
| COUNTRY.UN_CODE | Integer | Country code is numeric |
| SPECIES.ALPHA_3_CODE | Text | Species codes contain letters |
| AREA.CODE | Integer | Area code is numeric |
| ENVIRONMENT.ALPHA_2_CODE | Text | Environment code contains letters |
| MEASURE | Text | Measure code contains letters and underscores |
| PERIOD | Integer | Represents the production year |
| VALUE | Decimal | Represents production quantity |
| STATUS | Text | Represents a status code |

The original CSV will remain unchanged in `data/raw/`. Type conversion and cleaning will be performed during Phase IV.

Only Rwanda records (country code 646) will be loaded into the project database.

