

\# PL/SQL Design and Testing Documentation



\*\*Student:\*\* Malise Uwase Sangwa  

\*\*Student ID:\*\* 29195  

\*\*Group:\*\* B  

\*\*Project:\*\* Rwanda Fish Production and Sustainability Monitoring System



\## 1. Design Questions



\### 1.1 Business problems solved by the procedures and functions



The project uses PL/SQL to manage Rwanda's aquaculture production records.



\*\*Procedures\*\*



\- `ADD\_PRODUCTION\_RECORD`: Adds a new Rwanda aquaculture production record while checking business rules and preventing duplicate records.

\- `UPDATE\_PRODUCTION\_RECORD`: Updates an existing production record while validating the new value and checking whether the record exists.

\- `GET\_PRODUCTION\_SUMMARY`: Provides the number of records, total production and average production for a selected year.

\- `DELETE\_PRODUCTION\_RECORD`: Deletes a selected production record while checking that the record exists.

\- `BULK\_COLLECT\_PRODUCTION`: Retrieves multiple production records for a selected year using an explicit cursor and BULK COLLECT.



\*\*Functions\*\*



\- `GET\_TOTAL\_PRODUCTION`: Returns the total aquaculture production for a selected year.

\- `GET\_AVERAGE\_PRODUCTION`: Returns the average aquaculture production for a selected year.

\- `GET\_SPECIES\_PRODUCTION`: Returns the production quantity for a selected species and year.



\*\*Package\*\*



`FISH\_PRODUCTION\_PKG` groups commonly used production operations into one database package. It provides procedures for adding and updating records and functions for retrieving total and average production.



This logic belongs in the database because it protects data integrity, applies the same business rules to every application that accesses the database, and reduces repeated validation code in applications.





/### 1.2 Handling future column changes

The project uses `AQUACULTURE_PRODUCTION%ROWTYPE` in the BULK COLLECT procedure. This allows the collection record structure to follow changes to the table's columns.

The procedure and function parameters currently use explicitly declared Oracle data types. If the corresponding table column data types or sizes change, these declarations must also be reviewed and updated.

Using `%TYPE` for parameters that correspond to table columns would make the code more adaptable because their data types would automatically follow the referenced columns.

\### 1.3 Values that may change in the future



The project currently focuses on Rwanda, whose FAO country code is 646. Production values must not be negative.



Other values include species codes, production years, measure codes and status codes.



If these business rules change, they should be maintained through database configuration or lookup tables rather than duplicated throughout application code. The existing lookup tables include `COUNTRIES`, `SPECIES`, `MEASURES` and `STATUSES`.



\### 1.4 Oracle errors and user-friendly messages



The subprograms validate their inputs and use `RAISE\_APPLICATION\_ERROR` to return understandable messages.



Examples of tested errors include:



| Subprogram | Invalid input or condition | Error |
|---|---|---|
| ADD_PRODUCTION_RECORD | Country other than Rwanda | ORA-20001 |
| ADD_PRODUCTION_RECORD | Negative production value | ORA-20002 |
| ADD_PRODUCTION_RECORD | Duplicate production record | ORA-20003 |
| UPDATE_PRODUCTION_RECORD | Country other than Rwanda | ORA-20004 |
| UPDATE_PRODUCTION_RECORD | Negative production value | ORA-20005 |
| UPDATE_PRODUCTION_RECORD | Production record does not exist | ORA-20006 |
| GET_PRODUCTION_SUMMARY | Invalid production year | ORA-20007 |
| GET_PRODUCTION_SUMMARY | No production records found | ORA-20008 |
| DELETE_PRODUCTION_RECORD | Invalid country | ORA-20009 |
| DELETE_PRODUCTION_RECORD | Production record does not exist | ORA-20010 |
| GET_TOTAL_PRODUCTION | Invalid production year | ORA-20011 |
| GET_AVERAGE_PRODUCTION | Invalid production year | ORA-20012 |
| GET_SPECIES_PRODUCTION | Missing species code | ORA-20013 |
| GET_SPECIES_PRODUCTION | Invalid production year | ORA-20014 |
| BULK_COLLECT_PRODUCTION | Invalid production year | ORA-20015 |
| BULK_COLLECT_PRODUCTION | No production records found | ORA-20016 |




Other Oracle errors are handled through exception sections. The application can display the returned error message to the user.



\### 1.5 Where COMMIT should happen



COMMIT should normally happen in the program that calls the procedure, not automatically inside every procedure.



This allows the calling program to decide whether all related operations should be saved or rolled back together.



The project demonstrates COMMIT, ROLLBACK, SAVEPOINT and ROLLBACK TO SAVEPOINT. Procedures use savepoints and rollback handling to protect changes when errors occur.



\### 1.6 Meaning of the analytical window functions



The project contains four analytical queries:



1\. \*\*RANK():\*\* Ranks species by production within each year. This helps identify the leading species.

2\. \*\*DENSE\_RANK():\*\* Ranks annual production totals. This helps compare stronger and weaker production years without skipping rank numbers after ties.

3\. \*\*LAG():\*\* Compares production with the previous year. This helps identify increases or decreases in production.

4\. \*\*Running SUM():\*\* Calculates cumulative production over the years. This helps monitor long-term production growth.



These results can support planning, production monitoring and decisions about aquaculture development.



\### 1.7 Proving that database objects compiled successfully



The project uses Oracle's `USER\_OBJECTS` data dictionary view to check object names, object types and compilation status.



The final verification returned 10 rows, and every object showed `VALID`.



The objects include five standalone procedures, three functions, one package specification and one package body.



/### 1.8 Naming conventions

The project uses descriptive uppercase names with underscores.

- Procedures: action-oriented names, such as `ADD_PRODUCTION_RECORD`.
- Functions: descriptive names, such as `GET_TOTAL_PRODUCTION`.
- Packages: descriptive grouped names, such as `FISH_PRODUCTION_PKG`.
- Cursors: names beginning with `CUR_`, where applicable.
- Exceptions: descriptive names beginning with `EX_`, where applicable.
- Parameters: names beginning with `P_`.
- Local variables: names beginning with `L_`.
- Constants: names beginning with `C_`.

Consistent naming makes the code easier to read, understand, maintain and debug.


\## 2. Testing Questions



\### 2.1 Normal inputs



The following normal operations were tested successfully:



| Object | Test | Expected result | Actual result |

|---|---|---|---|

| ADD\_PRODUCTION\_RECORD | Add valid Rwanda record | Record inserted | Successful |

| UPDATE\_PRODUCTION\_RECORD | Update existing record | Record updated | Successful |

| GET\_PRODUCTION\_SUMMARY | Summary for 2024 | 5 records, total 8392, average 1678.4 | Successful |

| DELETE\_PRODUCTION\_RECORD | Delete temporary record | Record deleted | Successful |

| GET\_TOTAL\_PRODUCTION | 2024 | 8392 | Successful |

| GET\_AVERAGE\_PRODUCTION | 2024 | 1678.4 | Successful |

| GET\_SPECIES\_PRODUCTION | FCP, 2024 | 10 | Successful |

| BULK\_COLLECT\_PRODUCTION | Retrieve 2024 records | 5 records retrieved | Successful |

| FISH\_PRODUCTION\_PKG | Total production, 2024 | 8392 | Successful |

| FISH\_PRODUCTION\_PKG | Average production, 2024 | 1678.4 | Successful |



\### 2.2 Edge cases



The project tested records that did not exist, missing production data for a requested year, and temporary records that were inserted and subsequently deleted.



The original 2024 FCP production value was restored and verified as 10.



\### 2.3 Invalid inputs



The following invalid inputs were tested:



\- A country code other than Rwanda.

\- Negative production values.

\- A production year outside the available range.

\- An update for a record that does not exist.

\- A species/year combination without a matching production record.



The relevant subprograms raised application errors as expected.



\### 2.4 Recording test results



Test scripts and test results are stored in the project's `tests/` folder. Each test should record its input, expected result, actual result and PASS or FAIL status.



\### 2.5 Proving failed transactions leave data unchanged



The project tested transaction control using SAVEPOINT, ROLLBACK TO SAVEPOINT, ROLLBACK and COMMIT.



A production value was temporarily changed to 999 and restored using ROLLBACK TO SAVEPOINT. Another uncommitted change to 888 was undone using ROLLBACK.



A committed test change to 777 was subsequently restored to 10 and committed. A final SELECT confirmed that the original value was 10.



This demonstrates that the transaction tests did not leave the production record changed.



\## 3. Project Scope



This project monitors aquaculture production in Rwanda using FAO data filtered to country code 646.



The dataset contains 146 Rwanda records covering 1978–2024.



The system uses Oracle Database 21c XE and PL/SQL for data management, validation, reporting and analysis.
