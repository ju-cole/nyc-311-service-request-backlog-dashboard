# NYC 311 Service Request Backlog & Resolution Dashboard

## Question

For NYC Department of Sanitation requests opened in Queens during October 2026, which problem categories had the largest backlog at month-end, how long did valid closed requests take, and what should an operations manager investigate first?

This public service-request analysis demonstrates transferable skills in data cleaning, reporting, and checking that metrics agree across Excel, SQLite, and Tableau. It uses no HR data.

## Dataset and scope

- Source: [NYC 311 Service Requests from 2020 to Present](https://data.nyc.gov/Social-Services/311-Service-Requests-from-2020-to-Present/erm2-nwe9)
- Filters: created October 1–31, 2026; borough Queens; agency DSNY
- Included fields: request ID, created date, closed date, agency, borough, and problem category
- The portfolio extract excludes addresses, coordinates, and free-text fields.

## Metric definitions

- **Requests opened:** distinct request IDs created during October 2026.
- **Month-end backlog:** October cohort requests with no close timestamp or a close timestamp on or after November 1, 2026 at 00:00. This is the backlog of October requests, not DSNY’s entire backlog.
- **Average days to close:** mean elapsed days from creation to closure for valid requests closed before the exclusive November 1 cutoff. Open requests and invalid negative durations are excluded; the count included is shown.
- **Weekly requests opened:** distinct request IDs grouped by Monday week start.

## Verified findings

The dashboard shows **6,895** October requests and **615** still open at the cutoff. **6,280** valid requests closed before the cutoff, averaging **2.14 days** to close. The weekly totals shown (743, 1,563, 1,430, 1,603, and 1,556) sum to 6,895. Graffiti has the largest category backlog at **183** requests.

## Recommendation

Investigate the Graffiti queue first because it has the largest October cohort backlog. Review staffing, assignment age, and closure flow for that category, then compare with Dirty Condition and Illegal Dumping.

## Limitation

This is one month, one borough, and one agency. Month-end backlog measures only requests opened in October; it does not represent all requests DSNY had open on November 1. The average excludes requests still open at the cutoff and those closed at or after it.

## Dashboard

![NYC 311 October 2026 dashboard](NYC_311_Oct2026_Dashboard.png)

## Project files

- `NYC_311_Oct2026_Cleaned.csv` — filtered six-field extract
- `NYC_311_Oct2026_Analysis.xlsx` — Excel cleaning checks and pivot cross-check
- `NYC_311_Oct2026.sqlite` — SQLite analysis database
- `nyc_311_analysis.sql` — documented queries
- `NYC_311_Oct2026_Dashboard.png` — dashboard screenshot
- `NYC_311_Oct2026_Dashboard_Draft.twbx` — Tableau workbook draft

