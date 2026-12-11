# \# Rwanda Fish Production and Sustainability Monitoring System

#

# \## Student Information

#

# \- \*\*Name:\*\* Malise Uwase Sangwa

# \- \*\*Student ID:\*\* 29195

# \- \*\*Group:\*\* B

# \- \*\*Course:\*\* INSY 8311 â€“ Database Development with PL/SQL

# \- \*\*Lecturer:\*\* Eric Maniraguha

#

# \## 1. Project Background

#

# Rwanda's aquaculture sector contributes to the country's fish production. Analyzing production data over time can help identify trends, changes, and unusual variations that may support better planning and fisheries management.

#

# This project develops an Oracle PL/SQL database system to organize, manage, and analyze Rwanda's aquaculture production records.

#

# \## 2. Problem Statement

#

# Fish production information needs to be properly organized and analyzed to make it easier to understand production trends, changes, and possible unusual variations over time.

#

# \## 3. Project Aim

#

# To develop an Oracle PL/SQL database system that stores, manages, and analyzes fish production data in Rwanda.

#

# \## 4. Project Objectives

#

# \- Store Rwanda's fish production data in a structured database.

# \- Analyze production trends over different years.

# \- Identify unusual changes in production.

# \- Generate useful reports using PL/SQL.

# \- Present results through an interactive, database-connected dashboard.

#

# \## 5. Data Source

#

# The project uses the FAO FishStat global aquaculture and fisheries production statistics.

#

# \*\*Source:\*\* https://www.fao.org/statistics/data-collection/fishery-and-aquaculture/en

#

# \- Rwanda country code: 646

# \- Dataset period: 1978â€“2024

# \- Number of Rwanda production records: 146

# \- Number of fish species: 5

#

# The project uses Rwanda-filtered aquaculture production records.

#

# More information about the dataset is provided in `data/dataset\\\_card.md`.

#

# \## 6. Database Design

#

# The project uses Oracle Database 21c XE and a dedicated Pluggable Database (PDB).

#

# \*\*PDB:\*\* `GROUPB\\\_29195\\\_MALISE\\\_FISH\\\_DB`

#

# The normalized database contains the following tables:

#

# \- COUNTRIES

# \- SPECIES

# \- FAO\_AREAS

# \- ENVIRONMENTS

# \- MEASURES

# \- STATUSES

# \- AQUACULTURE\_PRODUCTION

#

# The design uses primary keys, foreign keys, and relational constraints to maintain data integrity.

#

# See `docs/design/` for the ERD, normalization documentation, and data dictionary.



\## Phase I: Business Process Analysis



The business process is titled \*\*Aquaculture Production Data Collection, Validation, Storage and Reporting\*\*.



It explains how Rwanda's aquaculture production data moves from the FAO source through data preparation and validation, Oracle database storage, PL/SQL processing, and finally to the Streamlit analytics dashboard.



The process includes five actors: FAO Data Source, System Administrator, Oracle Database, Data Analyst, and Management/Dashboard User.



\*\*Business Process Diagram:\*\* \[View the editable Canva diagram](https://canva.link/7zr3pyg390pq36t)



\*\*Deliverables:\*\*

\- `docs/business\_process/Aquaculture\_Business\_Process.pdf`

\- `docs/business\_process/Aquaculture\_Business\_Process\_Explanation.pdf`

#

# \## 7. Project Innovation

#

# The original proposal included an Oracle APEX dashboard. During development, Python Streamlit was selected instead to provide a practical, interactive analytics dashboard connected to the Oracle PDB.

#

# The dashboard provides:

#

# \- Production overview and KPIs.

# \- Annual production charts.

# \- Production comparison by fish species.

# \- Year and species filters.

# \- Key production insights.

# \- CSV export of filtered production records.

#

# The application connects to the actual Oracle database using Python's `oracledb` library and a read-only database account.

#

# Business rules and database security controls remain implemented in Oracle PL/SQL.

#

# See the `innovation/` folder for the application, setup instructions, and screenshots.

#

# \## 8. SQL and PL/SQL Features

#

# The project includes:

#

# \- SQL queries and joins.

# \- Stored procedures and functions.

# \- Explicit and implicit cursors.

# \- Records and collections.

# \- Exception handling.

# \- Transaction control.

# \- Analytical queries and window functions.

# \- Database triggers.

# \- Auditing and access control.

#

# \## 9. Data Pipeline

#

# The project's data pipeline shows how Rwanda's aquaculture production data moves from the FAO FishStat source through data preparation, database design, Oracle data loading, PL/SQL processing, security controls, and finally to the Streamlit analytics dashboard.

#

# The pipeline includes nine stages, from the original dataset to the final production reports, charts, insights, and downloadable results.

#

# \*\*Data Pipeline Diagram:\*\* \[View the Data Pipeline Diagram](https://canva.link/eyka3tar1iumpzs)

#

# See `docs/pipeline/README.md` for the pipeline explanation.

#

# \## 10. Challenges and Solutions

#

# \### Database connection and configuration

#

# Connecting the Python application to Oracle required correct database service details and connection settings.

#

# \*\*Solution:\*\* The application was configured to connect to the project PDB using the `oracledb` Python library.

#

# \### Database permissions

#

# The dashboard encountered a table access permission issue.

#

# \*\*Solution:\*\* A read-only database account was configured with SELECT access to the production table.

#

# \### Data organization

#

# The original dataset required preparation and a normalized relational database design.

#

# \*\*Solution:\*\* Data preparation, staging, relational tables, and integrity constraints were used to organize the records.

#

# \### Application development

#

# Connecting the dashboard to Oracle and displaying production data correctly required testing and troubleshooting.

#

# \*\*Solution:\*\* The application was tested using real database records, interactive filters, charts, and CSV exports.

#

# \## 11. Future Work

#

# Future improvements may include:

#

# \- Integrating additional environmental and sustainability indicators.

# \- Adding reliable water-quality information.

# \- Improving production forecasting using historical data.

# \- Introducing additional reporting features.

# \- Expanding the system when more reliable Rwanda production data becomes available.

#

# These improvements could help users understand fish production alongside broader sustainability indicators.

#

# \## 12. Repository Structure

#

# ```text

# malise\_29195\_fishproduction/

# |

# |-- README.md

# |-- data/

# |   |-- raw/

# |   |-- processed/

# |   |-- dataset\_card.md

# |

# |-- database/

# |   |-- schema/

# |   |-- scripts/

# |   |-- setup/

# |

# |-- docs/

# |   |-- design/

# |   |-- pipeline/

# |   |-- presentation/

# |   |-- proposal/

# |   |-- research/

# |

# |-- innovation/

# |   |-- app.py

# |   |-- README.md

# |   |-- .gitignore

# |   |-- .streamlit/

# |   |-- screenshots/

# |

# |-- plsql/

# |   |-- analytics/

# |   |-- functions/

# |   |-- packages/

# |   |-- procedures/

# |   |-- Triggers/

# |   |-- README.md

# |

# |-- queries/

# |-- screenshots/

# |-- tests/

# |   |-- scripts/

# |-- trace/

# ```

#

# \## 13. Research References

#

# See `docs/research/research\\\_log.md` for the research sources and notes used in this project.

#

# The FAO dataset source is provided in Section 5.
