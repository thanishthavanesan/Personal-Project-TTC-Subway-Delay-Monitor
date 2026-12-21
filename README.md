# TTC Subway Delay Monitor (Since 2025)

Interactive Power BI report and SQLite validation for TTC subway delays (Jan 2025 – Oct 2026) using City of Toronto Open Data.

- **Total Delay Minutes:** `131,842`
- **Total Delay Hours:** `2,197.37`
- **Total Incidents Occurred:** `17,296`

## Screenshots
<img width="1524" height="856" alt="TTC Subway Delay Monitor - Dashboard Overview" src="https://github.com/user-attachments/assets/4053e516-3ece-4500-bb22-076060e098ec" />

<img width="1531" height="852" alt="TTC Subway Delay Monitor - Filtered View 1" src="https://github.com/user-attachments/assets/874dd302-460c-4b83-a9d5-e00a54f01872" />

<img width="1528" height="867" alt="TTC Subway Delay Monitor - Filtered View 2" src="https://github.com/user-attachments/assets/5e234328-9a83-4a11-96ab-733b411c781d" />

<img width="1536" height="868" alt="TTC Subway Delay Monitor - Additional View" src="https://github.com/user-attachments/assets/fad9449d-f099-4cf4-ac0d-9af7cc1df563" />

## SQL Validation (`sql/queries.sql`)
Used SQLite to independently validate the raw City of Toronto CSV before visualizing in Power BI:
- **Total Incident & Delay Check:** Filtered to `min_delay > 0` using `COUNT(*)` and `SUM(min_delay)` to confirm **17,296** incidents and **131,842** total delay minutes (**2,197.37** hours)—matching the Power BI KPI cards exactly.
- **Top 10 Delayed Stations:** Grouped by `station`, ordered by `total_minutes DESC`, and limited to the top 10 to verify the highest-delay stations shown in the bar chart.

## Notes
- Filtered out zero-minute delay records (`min_delay > 0`) and excluded blank/non-subway surface routes (e.g., `504 KING`) via the `Line` slicer.
- Core KPIs in Power BI match the SQLite aggregation queries in `sql/queries.sql` exactly.

## Repository Files
- `powerbi/ttc_delays_since_2025.pbix`
- `sql/queries.sql`

