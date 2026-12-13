# Rwanda Fish Production and Sustainability Monitoring System

## Student Information

- **Student:** Malise Uwase Sangwa
- **Student ID:** 29195
- **Group:** B
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Lecturer:** Eric Maniraguha
- **Database:** Oracle Database 21c XE
- **PDB:** `GROUPB_29195_MALISE_FISH_DB`
- **Schema:** `SANGWA_ADMIN`

---

## 1. Project Background

Aquaculture contributes to food supply and livelihoods in Rwanda. Production statistics can help users understand changes over time and support planning.

However, production information can be difficult to explore when it is stored in large data files or static tables. Filtering, comparing and reporting records manually can take time.

This project develops an Oracle database system that organizes available Rwanda aquaculture production records and makes them easier to query, analyze and explore through an interactive dashboard.

## 2. Problem Statement

There is a need for an organized way to store and analyze available Rwanda aquaculture production records so that users can retrieve information, compare production over time and generate useful reports.

## 3. Project Aim

To develop a database-driven system using Oracle SQL and PL/SQL to store, manage and analyze available Rwanda aquaculture production data.

## 4. Project Objectives

The specific objectives are to:

1. Acquire and prepare Rwanda aquaculture production data from FAO FishStat.
2. Design and implement a normalized relational database.
3. Use SQL and PL/SQL to manage, validate and analyze production records.
4. Apply database security and auditing controls.
5. Develop an interactive dashboard connected to the Oracle database.
6. Present production information through charts, summaries and downloadable reports.

## 5. Data Source and Dataset

The project uses the **FAO FishStat Global Aquaculture Production – Aquaculture Quantity** dataset.

- **Source:** [FAO Fishery and Aquaculture Statistics](https://www.fao.org/fishery/en/collection/aquaculture)
- **Dataset release used:** March 2026 release
- **Country:** Rwanda
- **Country code:** 646
- **Year coverage:** 1978–2024
- **Rwanda records:** 146
- **Species represented:** 5
- **Dataset selection:** Rwanda-filtered aquaculture production quantity records.

The selected records contain information such as country, species, FAO area, environment, measure, year, production quantity and status.

The dataset is a selected set of aquaculture quantity records. It does not represent every fish production activity in Rwanda.

**Dataset documentation:** [data/dataset_card.md](data/dataset_card.md)

The dataset card documents the source, selection, fields, preparation, record count and applicable source licence or usage terms. Users should refer to the FAO source and dataset card for the applicable terms of use.

## 6. Business Process Analysis
## 6. Business Process Analysis

The business process is titled **Aquaculture Production Data Collection, Validation, Storage and Reporting**.

It explains how Rwanda's aquaculture production data moves from the FAO source through data preparation and validation, Oracle database storage, PL/SQL processing, and finally to the Streamlit analytics dashboard.

The process involves five actors: FAO Data Source, System Administrator, Oracle Database, Data Analyst, and Management/Dashboard User.

**Business Process Diagram:** [View the updated diagram](docs/business_process/Aquaculture_Business_Process.png)

**Editable Diagram:** [Download the Draw.io file](docs/business_process/Aqualculture_process.drawio)

**Explanation:** [Read the business process explanation](docs/business_process/Aquaculture_Business_Process_Explanation.pdf)

## 7. Database Design

The system uses Oracle Database 21c XE with a dedicated Pluggable Database.

**PDB:** `GROUPB_29195_MALISE_FISH_DB`

**Schema:** `SANGWA_ADMIN`

The relational database contains seven normalized tables:

| Table | Purpose |
|---|---|
| COUNTRIES | Stores country information. |
| SPECIES | Stores fish species information. |
| FAO_AREAS | Stores FAO area information. |
| ENVIRONMENTS | Stores environment categories. |
| MEASURES | Stores production measure information. |
| STATUSES | Stores record status information. |
| AQUACULTURE_PRODUCTION | Stores production records, including year and quantity, and references the lookup tables. |

Primary keys, foreign keys and relational constraints help maintain data integrity and reduce unnecessary repetition.

**Database design documentation:**

- ERD, normalization and data dictionary: `docs/design/`
- Normalization documentation: `docs/design/normalization.md`

## 8. SQL and PL/SQL Implementation

The project uses SQL and PL/SQL to manage and analyze the production records.

Implemented database features include:

- SQL queries, filtering and joins.
- Stored procedures.
- Stored functions.
- PL/SQL packages.
- Explicit and implicit cursors.
- Records and collections.
- BULK COLLECT.
- Exception handling.
- Transaction control.
- Analytical queries and SQL window functions.
- Database triggers.
- Auditing and access control.

These features support reusable database operations, data processing, reporting and controlled database activity.

### Triggers and Auditing

Database triggers support selected database rules and auditing activities. Audit logging provides a way to review recorded database actions.

The project includes test scripts for checking selected permitted and restricted operations and reviewing audit evidence.

### Security and Access Control

The dashboard uses a separate database account named `FISH_READONLY`.

This account is intended for reading the required database information rather than making changes to production records. Access restrictions and database permissions help protect the stored information.

Security demonstration evidence is available in the project tests and related SQL scripts.

## 9. Project Innovation: Interactive Dashboard

The original proposal considered an Oracle APEX dashboard. During implementation, Python Streamlit was selected to create the interactive reporting application.

The dashboard connects to the actual Oracle PDB using Python's `oracledb` library and the separate read-only database account.

### Dashboard Features

- Production overview and KPI summaries.
- Annual production charts.
- Production comparisons by fish species.
- Year and species filters.
- Key production insights.
- CSV export of filtered records.

The dashboard is used for presentation and exploration, while the main data storage, database operations and security controls remain in Oracle.

**Application documentation and source code:** `innovation/`

See the `innovation/README.md` file for setup instructions and the screenshots folder for application evidence.

## 10. Data Pipeline

The data pipeline describes how information moves from the original FAO dataset to the final dashboard reports.

The main stages are:

1. FAO FishStat data source.
2. Data acquisition.
3. Rwanda data filtering.
4. Data preparation and validation.
5. Relational database design.
6. Oracle data loading.
7. SQL and PL/SQL processing.
8. Security and access control.
9. Streamlit reporting and data export.

**Pipeline documentation and diagram:** `docs/pipeline/`

The pipeline diagram is also included in the project presentation.

## 11. How to Run the Project

The project uses Oracle Database 21c XE, Oracle SQL Developer or SQL*Plus, Python and Streamlit.

### A. Database Setup

1. Install and start Oracle Database 21c XE.
2. Open SQL Developer or SQL*Plus.
3. Connect using an account with permission to create and configure the project database.
4. Navigate to `database/setup/`.
5. Execute the setup scripts in numerical order, beginning with `01_create_pdb.sql` and ending with `05_verify.sql`.
6. Connect to the project PDB: `GROUPB_29195_MALISE_FISH_DB`.
7. Use the project schema `SANGWA_ADMIN` for the database implementation.
8. Execute the remaining database and schema scripts in their documented order.

### B. Database Objects and Data

1. Follow the SQL scripts in the database and PL/SQL folders.
2. Create the required tables and relational constraints.
3. Load the prepared Rwanda production records.
4. Execute the procedures, functions, packages and analytical queries.
5. Create and test the database triggers and auditing features.
6. Configure and test the `FISH_READONLY` account.
7. Run the verification and test scripts.

### C. Run the Dashboard

1. Navigate to the `innovation/` folder.
2. Follow the installation and configuration instructions in `innovation/README.md`.
3. Install the Python dependencies listed in the project's requirements file, if provided.
4. Configure the Oracle connection details using the local Streamlit secrets configuration described in the innovation documentation.
5. Start the application using:

   ```bash
   streamlit run app.py
   ```

6. Open the local application address displayed in the terminal.
7. Explore the dashboard using the year and species filters, charts, insights and CSV export.

**Important:** Database credentials and local connection secrets must be configured on the machine running the application. They must not be committed to GitHub.

## 12. Challenges and Solutions

### Database Connection and Configuration

**Challenge:** Connecting the Python application to the Oracle database required correct service details and connection settings.

**Solution:** The application was configured to connect to the project PDB using Python's `oracledb` library.

### Database Permissions

**Challenge:** The dashboard initially encountered a database table access permission issue.

**Solution:** A separate read-only database account was configured with the required SELECT permissions.

### Data Organization

**Challenge:** The original dataset needed preparation and a structured relational design.

**Solution:** Data preparation, normalized tables, primary keys, foreign keys and integrity constraints were used to organize the records.

### Dashboard Development

**Challenge:** Connecting Oracle data to the dashboard and displaying the results correctly required testing.

**Solution:** The application was tested using database records, interactive filters, charts and CSV exports.

## 13. Results and Limitations

### Project Results

The implemented project provides:

- An Oracle database with seven normalized tables.
- 146 Rwanda aquaculture production records.
- Five represented fish species.
- SQL and PL/SQL database components.
- Database triggers, auditing and access controls.
- A Streamlit dashboard connected to Oracle.
- Interactive production summaries, charts and CSV export.

### Limitations

- The project uses available FAO aquaculture production quantity records.
- It does not provide complete coverage of all capture fisheries and fish production activities in Rwanda.
- It does not include live sensor feeds.
- It does not directly measure water quality or environmental sustainability.
- Results are limited by the coverage and availability of the selected source data.

## 14. Future Work

Possible improvements include:

1. Integrating additional verified Rwanda fisheries and aquaculture data sources.
2. Adding reliable water-quality and environmental indicators.
3. Improving scheduled data updates.
4. Expanding reporting and dashboard features.
5. Exploring production forecasting when sufficient reliable historical data is available.

The term sustainability describes the wider motivation of this project. Direct measurement of environmental sustainability is not claimed as a completed feature.

## 15. Repository Structure

The repository is organized into the following main project areas:

```text
malise_29195_fishproduction/
│
├── README.md
├── data/
│   ├── raw/
│   ├── processed/
│   └── dataset_card.md
│
├── database/
│   ├── setup/
│   ├── schema/
│   └── scripts/
│
├── docs/
│   ├── business_process/
│   ├── design/
│   ├── pipeline/
│   ├── presentation/
│   ├── proposal/
│   └── research/
│
├── plsql/
│   ├── procedures/
│   ├── functions/
│   ├── packages/
│   ├── analytics/
│   └── triggers/
│
├── queries/
├── tests/
├── trace/
├── screenshots/
│
└── innovation/
    ├── app.py
    ├── README.md
    └── screenshots/
```

The folders contain the database scripts, PL/SQL implementation, documentation, testing evidence and dashboard application.

## 16. Research References

Food and Agriculture Organization of the United Nations. (2026). *Global aquaculture production (1950–2024): FishStat database*. https://www.fao.org/fishery/en/collection/aquaculture

Food and Agriculture Organization of the United Nations. (2026, March 31). *Global production: March 2026 update*. https://www.fao.org/statistics/events/events-detail/global-production.-march-2026-update/en

Ministry of Agriculture and Animal Resources. (2025). *Annual report 2024/2025*. Government of Rwanda. https://www.minagri.gov.rw/

Niyibizi, L., Vidakovic, A., Norman Haldén, A., Tabaro, S. R., & Lundh, T. (2023). Aquaculture and aquafeed in Rwanda: Current status and perspectives. *Journal of Applied Aquaculture, 35*(3), 743–764. https://doi.org/10.1080/10454438.2021.2024315

Mwimba, R., Tabaro, S. R., & Syaghalirwa, N. (2024). Current status of Cyprinids abundance and diversity and their potential for aquaculture production in Rwanda. *Rwanda Journal of Agricultural Sciences, 3*(1), 20–37.

Oracle. (2021). *Oracle Database 21c documentation*. https://docs.oracle.com/en/database/oracle/oracle-database/21/

Streamlit. (n.d.). *Streamlit documentation*. https://docs.streamlit.io/

---

**Project:** Rwanda Fish Production and Sustainability Monitoring System  
**Student:** Malise Uwase Sangwa  
**Student ID:** 29195  
**Course:** INSY 8311 – Database Development with PL/SQL