# Rwanda Fish Production Dashboard

## 1. Project Overview

The Rwanda Fish Production Dashboard is a data visualization application developed using Python and Streamlit.

It presents Rwanda's aquaculture production data from 1978 to 2024. The application retrieves records directly from the project's Oracle Database 21c PDB.

The dashboard helps users explore production records, compare fish species, examine annual production patterns, and export filtered data.

## 2. Technology Used

- Python 3.13
- Streamlit 1.68.0
- Oracle Database 21c XE
- python-oracledb 26.2.0
- pandas 3.1.2
- Plotly 7.2.0

## 3. Database Connection

The dashboard connects to:

- Database: Oracle Database 21c XE
- PDB: `GROUPB_29195_MALISE_FISH_DB`
- Database service: `groupb_29195_malise_fish_db`
- Database user: `FISH_READONLY`
- Source table: `SANGWA_ADMIN.AQUACULTURE_PRODUCTION`

The dashboard uses a read-only database account to retrieve production records.

Database credentials are stored locally in `.streamlit/secrets.toml` and are not included in the public repository.

## 4. Dashboard Features

### Production Overview
Displays total production, number of production records, number of fish species, and years covered.

### Interactive Filters
Users can filter records by production year and fish species.

### Annual Production Chart
Displays changes in Rwanda's recorded aquaculture production over time.

### Species Production Chart
Compares recorded production values among the available fish species.

### Key Production Insights
Displays the top-producing species, highest production year, lowest production year, and percentage change between the first and last selected years.

### CSV Export
Allows users to download filtered production records for further analysis.

## 5. Running the Application

1. Install Python 3.13.
2. Install the required packages:

   `python -m pip install streamlit==1.68.0 oracledb==26.2.0 pandas==3.1.2 plotly==7.2.0`

3. Create `.streamlit/secrets.toml` with the required Oracle connection settings.
4. Ensure Oracle Database is running and the PDB is available.
5. Open a terminal and navigate to the `innovation` folder.
6. Start the application:

   `python -m streamlit run app.py`

7. Open the local Streamlit address displayed in the terminal, normally `http://localhost:8501`.

## 6. Security

The dashboard uses the `FISH_READONLY` Oracle account rather than an administrator account.

This account is intended for reading production records. Database credentials are kept outside the application source code.

Business rules, database constraints, procedures, and triggers remain implemented in Oracle PL/SQL.

## 7. Data Source and Scope

The application uses the project's Rwanda-filtered FAO aquaculture production dataset.

The dataset contains 146 production records covering 1978–2024 and five fish species.

The dashboard focuses on Rwanda. It does not compare Rwanda with other countries.

The current dataset measures recorded aquaculture production. It does not independently measure fish-stock health or environmental sustainability indicators.

## 8. Limitations and Future Improvements

- Add more sustainability indicators when reliable data becomes available.
- Improve production forecasting using historical records.
- Add automated reporting.
- Improve dashboard accessibility and visualization options.

## 9. Developer

**Student:** Malise Uwase Sangwa

**Student ID:** 29195

**Group:** B

**Project:** Rwanda Fish Production and Sustainability Monitoring System
