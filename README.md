# NYC 311 Service Request Backlog & Resolution Dashboard

## Project question

Of requests opened in October 2026, which DSNY service categories had the largest backlog at month end, which took longest to close, and what should an operations manager investigate first? This public service request project demonstrates data cleaning, reporting, and checking that results agree across Excel, SQLite, and Tableau. It is not HR data.

## Data and filters

- Source: [NYC 311 Service Requests from 2020 to Present](https://data.nyc.gov/Social-Services/311-Service-Requests-from-2020-to-Present/erm2-nwe9)
- Scope: requests created from October 1 through October 31, 2026; Borough = QUEENS; Agency = DSNY.
- Extract: 6,895 records and six fields only: request ID, created date, closed date, agency, borough, and problem category. No addresses, coordinates, or free text are included.
- Month-end cutoff: November 1, 2026 at 00:00, exclusive.

## Metric definitions

- **Requests opened:** distinct October request IDs in the filtered extract.
- **October request backlog at month end:** October requests with no close timestamp or a close timestamp on or after November 1, 2026. This is the backlog of requests opened in October, not DSNY's entire backlog.
- **Average days to close:** elapsed days from creation to close, using only valid October requests closed before November 1. Show the number of eligible requests alongside the average.
- **Weekly incoming volume:** count of October requests grouped by Monday-starting week.

## Verified finding

SQLite reports 6,895 requests opened and 615 in the October request backlog at the cutoff. Tableau's sum of the `Month End Backlog` field also shows 615. Graffiti is the largest backlog category at 183 requests. It has a 5.66 day average close time among 54 valid requests closed before the cutoff.

## Recommendation

Investigate Graffiti first: review the oldest still-open October requests and check whether routing, assignment capacity, or repeat handoffs are contributing to its larger backlog and longer observed close time. The category averages alone do not identify the cause.

## Limitation

This is a single-month, single-agency, single-borough slice. Requests opened before October are excluded from the backlog measure, so the result cannot describe the agency's total open workload. The close-time average also excludes requests still open or closed on/after the cutoff.

## Project status and files

The Tableau backlog-by-category view is built and its 615 total has been checked against SQLite. The weekly line chart, KPI cards, full dashboard, and dashboard screenshot still need to be completed and cross-checked. This project is not complete or published.

- `NYC_311_Oct2026_Cleaned.csv` — filtered six-column extract.
- `NYC_311_Oct2026_Analysis.xlsx` — Excel cleaned data and pivot cross-check.
- `nyc_311_analysis.sql` — SQLite schema and analysis queries.
- `NYC_311_Oct2026.sqlite` — SQLite database.
- `NYC_311_Oct2026_Dashboard_Draft.twbx` — local Tableau draft.
