# Business Registration Data Quality & Reporting Readiness

***Dede Folly Djindo, Independent portfolio case study***

## Overview

This project assesses the reporting readiness of Iowa retail sales and retail use business registration records. In a simulated stakeholder scenario, a reporting team needs dependable information for operational reporting, business-level analysis, industry classification and geographic reporting. My objective was to identify where the data could support those activities and where additional verification was needed.

The analysis uses a preserved November 29, 2026 snapshot of the public **Retail Sales and Retail Use Business Registrations** dataset, containing **381,470 registration records and 18 original fields**. It is a focused case study derived from my broader Business Registration Intelligence Dashboard project.

## Approach

I began with a data audit and manual cleaning review, preserving the original source and retaining every registration record. Eight validation flags assessed permit identifier repetition, consolidated identifier availability, status and cancellation date consistency, industry classification, county geography, registration county availability, state/region code format and date chronology.

I developed an Excel executive dashboard with supporting KPI and exception analyses. I then imported the original CSV into MySQL and ran independent queries to reconcile record counts, missing values, geographic classifications, repeated identifiers and date exceptions. The SQL results matched the corresponding Excel findings.

## Key findings

| Reporting limitation | Affected records | Share of all records |
| --- | ---: | ---: |
| Missing consolidated identifiers | 157,188 | 41.21% |
| Unavailable or zero-coded registration county | 116,245 | 30.47% |
| Unavailable county information | 101,037 | 26.49% |
| Missing industry classification | 70,856 | 18.57% |

Registration status and cancellation date consistency was **99.94%**, industry classification completeness was **81.43%**, and county geographic completeness was **68.18%**. Of 132,452 inactive records, 212 lacked cancellation dates. The analysis also identified 512 records with repeated permit identifiers across 256 identifier groups and 1,436 records with an issue or cancellation date after the snapshot.

The major limitations affect how confidently the data can support business-level linkage and sector or county reporting. Exception categories can overlap. Repeated permit identifiers do not establish duplicate businesses, and dates after the snapshot are not necessarily errors. The state/region format check measures conformity to a two-letter format, not geographic validity.

## Business recommendations

- Confirm identifier definitions and investigate repeated permit groups before making business-level reporting or deduplication decisions.
- Validate county codes against authoritative geographic mappings; recover missing county names only when supported by those mappings.
- Investigate gaps in industry classification and establish a documented review process.
- Introduce recurring validation checks and an exception log to monitor status consistency, cancellation dates and snapshot-date exceptions across future data refreshes.

## Responsible use of AI

I used AI assistance to support SQL query drafting, quality assurance and documentation. I executed the queries in MySQL Workbench and reconciled the results with the Excel analysis and original data. When an initial date conversion produced unexpected results, I inspected the stored values, revised the query to use the consistent ISO date strings, and reran it. This helped me verify the results rather than accept an untested output.

## Project files

| File | Description |
| --- | --- |
| [Executive case study](Business_Registration_Data_Quality_Executive_Case_Study.pdf) | Three-page report covering the business context, findings, recommendations and validation approach. |
| [Excel executive dashboard](Business_Registration_Data_Quality_and_Reporting_Readiness.xlsx) | Executive dashboard, KPI analysis and exception analysis. |
| [SQL validation queries](Business_Registration_Data_Quality_Validation.sql) | MySQL queries used to reconcile the analytical findings. |

**Tools:** Microsoft Excel, MySQL Community Server 8.4 and MySQL Workbench.

The SQL script contains analytical queries, not the database setup or import commands. To reproduce the analysis, use the same November 29, 2026 source snapshot, create the business_registration_case_study schema and registration_records table with the original 18 fields stored as text, import the CSV without modifying its values, and execute the validation script. The live dataset may have changed since the preserved snapshot. Source records and database credentials are not included in this portfolio package.

## Data source and disclosure

State of Iowa, Tax Research Bureau: [Retail Sales and Retail Use Business Registrations](https://catalog.data.gov/dataset/retail-sales-and-retail-use-business-registrations).

This is an independent portfolio case study using public data and a simulated stakeholder scenario. It does not represent work performed on behalf of Accenture, the State of Iowa or another client. Recommendations are proposed, not implemented, and no operational improvements are claimed.

2026 Dede Folly Djindo. Original analysis, documentation and presentation.
