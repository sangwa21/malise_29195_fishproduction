\# Data Pipeline Documentation



\## 1. Overview

The data pipeline explains how Rwanda's aquaculture production data moves from its original source into the database and finally to the Streamlit analytics dashboard.



\## 2. Data Source

The project uses aquaculture production data from the FAO FishStat database. The dataset is filtered to include Rwanda's production records.



\## 3. Data Processing

The raw dataset is cleaned and filtered to retain relevant information, including production year, species, production value, and status.



The processed dataset is saved as:



`data/processed/Rwanda\_Aquaculture.csv`



\## 4. Database Loading

The processed data is loaded into the Oracle Database 21c XE system. The database stores production records and related information in structured tables.



\## 5. PL/SQL Processing

PL/SQL procedures, functions, packages, and triggers support database operations and enforce the project's business rules.



\## 6. Analytics Dashboard

The Streamlit dashboard connects to the Oracle database and retrieves actual production records. Users can filter the information, view charts and insights, and download records as a CSV file.



\## 7. Data Flow Summary
