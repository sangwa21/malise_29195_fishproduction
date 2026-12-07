
# Logical Entity Relationship Diagram

```mermaid
erDiagram
    COUNTRIES ||--o{ AQUACULTURE_PRODUCTION : contains
    SPECIES ||--o{ AQUACULTURE_PRODUCTION : identifies
    FAO_AREAS ||--o{ AQUACULTURE_PRODUCTION : locates
    ENVIRONMENTS ||--o{ AQUACULTURE_PRODUCTION : classifies
    MEASURES ||--o{ AQUACULTURE_PRODUCTION : measures
    STATUSES ||--o{ AQUACULTURE_PRODUCTION : records

    COUNTRIES {
        int country_code PK
        string country_name
    }

    SPECIES {
        string species_code PK
        string species_name
    }

    FAO_AREAS {
        int area_code PK
        string area_name
    }

    ENVIRONMENTS {
        string environment_code PK
        string environment_name
    }

    MEASURES {
        string measure_code PK
        string measure_name
    }

    STATUSES {
        string status_code PK
        string status_description
    }

    AQUACULTURE_PRODUCTION {
        int country_code PK, FK
        string species_code PK, FK
        int area_code PK, FK
        string environment_code PK, FK
        string measure_code PK, FK
        int production_year PK
        decimal production_value
        string status_code FK
    }
```
