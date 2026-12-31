
# Airline Operations MIS Dashboard using SQL and Power BI

## Project Overview
This project focuses on analysing airline operations data to understand flight arrivals, delays, cancellations, diversions, and overall airline and airport performance.

SQL was used for data analysis, and Power BI was used to create an interactive dashboard.

## Power BI Dashboard Preview

### 1. Executive Overview
![Executive Overview](images/Excecutive%20Overview.png)

### 2. Airline & Airport Analysis
![Airline and Airport Analysis](images/Airline%20%26Airport%20Analysis.png)

### 3. Delay & Trend Analysis
![Delay and Trend Analysis](images/Delay%20%26%20Trend%20Analysis.png)

## Dataset
- Dataset: Airline Operations Data
- Time Period: 2013–2023
- Records: 171,666
- Columns: 21
- Data includes airline, airport, monthly arrivals, delays, cancellations, and diversions.

## Tools and Technologies
- SQL
- MySQL
- Power BI
- DAX
- CSV

## SQL Analysis
The SQL analysis includes:
- Airline-wise performance analysis.
- Airport-wise arrival and delay analysis.
- Monthly and yearly delay trends.
- Cancellation and diversion analysis.
- Delay reasons analysis.
- Airline and airport performance rankings.
- Data quality checks.

## Power BI Dashboard

The dashboard contains three pages:

### 1. Executive Overview
- Total arrivals and delay KPIs.
- Airline-wise arrivals.
- Monthly arrivals.
- Monthly delay trends.
- Top airports by delayed flights.

### 2. Airline and Airport Analysis
- Airline delay percentage.
- Airline cancellation percentage.
- Airport cancellation percentage.
- Top airports by delay percentage.

### 3. Delay and Trend Analysis
- Delay reasons.
- Airline-wise delay reasons.
- Yearly delay trends.
- Cancellation and diversion analysis.

Interactive slicers are available for Year, Month, Airline Name, and Airport.

## Key Findings
- Total arrivals: 62.15 million.
- Delayed arrivals: 11.38 million.
- Cancelled arrivals: 1.29 million.
- Diverted arrivals: 148,007.
- Overall delay percentage: 18.30%.
- Overall cancellation percentage: 2.08%.
- Southwest Airlines recorded the highest arrival volume.
- Frontier Airlines had the highest delay percentage.
- Atlanta Hartsfield-Jackson recorded the highest arrival volume among airports.

## Project Files
- `Airline_MIS_SQL_Analysis.sql` – SQL queries used for analysis.
- `Airline_Operations_MIS_Report.pbix` – Interactive Power BI dashboard.

## Dataset Note
The original CSV dataset exceeds GitHub's standard 25 MB web upload limit. Therefore, the CSV file is not included in this repository. The SQL analysis file and Power BI dashboard are provided separately.

## Conclusion
This project demonstrates how SQL and Power BI can be used together to analyse airline operations, identify delay patterns, evaluate performance, and present meaningful insights through an interactive dashboard.

