# Airline Operations MIS Reporting & Performance Analysis

## Project Overview
This project analyzes airline arrival operations using SQL and Power BI. It focuses on arrival volume, delayed arrivals, cancellations, diversions, delay reasons and performance trends across airlines, airports, months and years.

## Objective
- Measure overall airline arrival and delay performance.
- Compare delay and cancellation percentages across airlines and airports.
- Examine monthly and yearly operational trends.
- Break down delays by recorded reason.
- Build a multi-page Power BI report with interactive slicers.

## Dataset
- **File:** `Airline_Dataset.csv`
- **Rows in the supplied CSV:** 171,666
- **Columns:** 21
- **Time coverage:** 2013–2023
- **Data level:** Aggregated airline–airport–month records, not individual flight-level records.
- **Dataset Note:** The original dataset is larger than GitHub's standard 25 MB web upload limit. Therefore, the CSV file is not included in this repository. The SQL analysis file and Power BI dashboard are provided separately.

Important fields include `year`, `month`, `carrier`, `carrier_name`, `airport`, `airport_name`, `arr_flights`, `arr_del15`, `arr_cancelled`, `arr_diverted`, `arr_delay` and the delay-reason fields.

## Tools
- MySQL
- SQL
- Power BI Desktop
- DAX
- CSV dataset

## SQL Analysis
The SQL script `Airline_MIS_SQL_Analysis.sql` contains queries for:
1. Data overview and table structure.
2. Missing-value and duplicate checks.
3. Airline-wise performance and delay percentage.
4. Airport-wise performance.
5. Monthly and yearly trends.
6. Delay reason analysis.
7. Cancellation and diversion analysis.
8. Airline and airport rankings.
9. Top airports by delayed and cancelled arrivals.
10. Average delay duration by airline.
11. Airline-wise delay reasons.

## Overall Findings from the Supplied CSV
The following totals were calculated from the supplied `Airline_Dataset.csv` by summing the corresponding fields:

| Metric | Result |
|---|---:|
| Total arrivals | 62,146,805 |
| Delayed arrivals (15+ minutes) | 11,375,095 |
| Cancelled arrivals | 1,290,923 |
| Diverted arrivals | 148,007 |
| Delay percentage | 18.30% |
| Cancellation percentage | 2.08% |
| Diversion percentage | 0.24% |

The delay percentage is calculated as delayed arrivals divided by total arrivals. The cancellation and diversion percentages use total arrivals as the denominator.

## Key Findings

### Delay Reasons
The largest accumulated delay category in the supplied CSV was **late-aircraft delay**, followed by carrier delay and National Aviation System (NAS) delay.

| Delay reason | Total delay minutes |
|---|---:|
| Late aircraft | 283,144,335 |
| Carrier | 246,370,897 |
| NAS | 157,823,639 |
| Weather | 38,153,170 |
| Security | 1,265,591 |

### Airline Performance
- Southwest Airlines Co. had the highest total arrival volume in the supplied data.
- Frontier Airlines Inc. had the highest overall delay percentage among the listed carriers in this dataset (approximately 25.14%).
- Airline comparisons should consider both delay percentage and arrival volume.

### Airport Performance
- Atlanta Hartsfield-Jackson had the highest total arrival volume in the supplied data.
- Airport delay percentages can be misleading for airports with very small arrival counts. Rankings by percentage should therefore be interpreted together with arrival volume.

### Year-wise Trend
The year-wise delay percentage was lowest in 2020 (approximately 9.21%) and highest in 2014 (approximately 21.32%) within the supplied dataset. Year-to-year comparisons should be considered in the context of changes in flight volume.

## Power BI Report
The Power BI report contains three pages:

### 1. Executive Overview
Includes KPI cards and charts for airline-wise arrivals, monthly arrivals, monthly delay trend and the top airports by delayed flights.

### 2. Airline & Airport Analysis
Compares airline delay percentages, airline cancellation percentages, airport cancellation percentages and airports with high delay percentages.

### 3. Delay & Trend Analysis
Shows delay reasons, airline-wise delay reasons, year-wise delay trends and cancellation/diversion analysis.

The report includes slicers for **Year, Month, Airline Name and Airport**. The slicers were configured to filter the report pages.

## KPI Definitions
- **Total Arrivals:** Sum of `arr_flights`.
- **Total Delayed:** Sum of `arr_del15`.
- **Total Cancelled:** Sum of `arr_cancelled`.
- **Total Diverted:** Sum of `arr_diverted`.
- **Delay Percentage:** Total delayed divided by total arrivals, multiplied by 100.
- **Cancellation Percentage:** Total cancelled divided by total arrivals, multiplied by 100.
- **Diversion Percentage:** Total diverted divided by total arrivals, multiplied by 100.
- **Average Delay Minutes:** Total `arr_delay` divided by total `arr_del15`; this is average delay minutes per delayed arrival, not per all arrivals.
- **On-Time Percentage:** Calculated in the report as 100 minus the delay percentage. Here, delay refers to arrivals recorded as 15 minutes or more late.

## Data Quality Notes
- The supplied CSV contains 171,666 records and 21 columns.
- The composite key (`year`, `month`, `carrier`, `airport`) has no duplicate rows in the supplied CSV.
- The key fields `year`, `carrier` and `airport` have no missing values in the supplied CSV.
- Some delay-related numeric fields contain missing values. Aggregate sums skip missing values, as SQL `SUM` does.

## Conclusion
This project combines SQL analysis and Power BI reporting to examine airline operations over the 2013–2023 period. The analysis highlights overall arrival and delay performance, differences between airlines and airports, and the major recorded causes of delay. The Power BI report presents these measures across three pages with interactive Year, Month, Airline and Airport slicers.

## Project Files
- `Airline_Dataset.csv` – Source dataset.
- `Airline_MIS_SQL_Analysis.sql` – SQL analysis queries.
- `Airline_Operations_MIS_Report.pbix` – Power BI report.
- `README.md` – Project documentation.

## Important Interpretation Note
The dataset is aggregated at airline–airport–month level. The results describe grouped operational totals and should not be presented as analysis of individual flight records.
