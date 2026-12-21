CREATE DATABASE IF NOT EXISTS airline_mis;
USE airline_mis;
SELECT COUNT(*) FROM airline_data;
SELECT * FROM airline_data LIMIT 5;
DESCRIBE airline_data;
SHOW COLUMNS FROM airline_data;

-- Data Quality Check: Missing Values

SELECT
COUNT(*) AS total_rows,
COUNT(*) - COUNT(year) AS missing_year,
COUNT(*) - COUNT(carrier) AS missing_carrier,
COUNT(*) - COUNT(airport) AS missing_airport
FROM airline_data;

-- Data Quality Check: Missing Delay Values

SELECT
COUNT(*) - COUNT(arr_delay) AS missing_arr_delay,
COUNT(*) - COUNT(carrier_delay) AS missing_carrier_delay,
COUNT(*) - COUNT(weather_delay) AS missing_weather_delay,
COUNT(*) - COUNT(nas_delay) AS missing_nas_delay
FROM airline_data;

-- Duplicate Records Check

SELECT
COUNT(*) AS total_rows,
COUNT(DISTINCT year, month, carrier, airport) AS unique_records
FROM airline_data;

-- Airline-wise Performance Analysis
SELECT
    carrier_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    SUM(arr_cancelled) AS cancelled_flights
FROM airline_data
GROUP BY carrier_name
ORDER BY total_arrivals DESC;

-- Airline-wise Delay Percentage
SELECT
    carrier_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    ROUND(
        SUM(arr_del15) * 100.0 / SUM(arr_flights), 2
    ) AS delay_percentage
FROM airline_data
GROUP BY carrier_name
ORDER BY delay_percentage DESC;

-- Airport-wise Performance Analysis
SELECT
    airport_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    SUM(arr_cancelled) AS cancelled_flights
FROM airline_data
GROUP BY airport_name
ORDER BY total_arrivals DESC;
 
-- Monthly Trend Analysis
SELECT
    year,
    month,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    SUM(arr_cancelled) AS cancelled_flights
FROM airline_data
GROUP BY year, month
ORDER BY year, month;

-- Delay Reason Analysis
SELECT
    ROUND(SUM(carrier_delay), 2) AS carrier_delay,
    ROUND(SUM(weather_delay), 2) AS weather_delay,
    ROUND(SUM(nas_delay), 2) AS nas_delay,
    ROUND(SUM(security_delay), 2) AS security_delay,
    ROUND(SUM(late_aircraft_delay), 2) AS late_aircraft_delay
FROM airline_data;

-- Cancellation & Diversion Analysis
SELECT
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_cancelled) AS total_cancelled,
    SUM(arr_diverted) AS total_diverted,
    ROUND(SUM(arr_cancelled) * 100.0 / SUM(arr_flights), 2) AS cancellation_percentage,
    ROUND(SUM(arr_diverted) * 100.0 / SUM(arr_flights), 2) AS diversion_percentage
FROM airline_data;

-- Overall KPI Analysis
SELECT
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS total_delayed,
    SUM(arr_cancelled) AS total_cancelled,
    SUM(arr_diverted) AS total_diverted,
    ROUND(SUM(arr_del15) * 100.0 / SUM(arr_flights), 2) AS delay_percentage,
    ROUND(SUM(arr_cancelled) * 100.0 / SUM(arr_flights), 2) AS cancellation_percentage
FROM airline_data;

-- Airline-wise Monthly Trend Analysis
SELECT
    year,
    month,
    carrier_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    SUM(arr_cancelled) AS cancelled_flights
FROM airline_data
GROUP BY year, month, carrier_name
ORDER BY year, month, total_arrivals DESC;

-- Airport-wise Monthly Trend Analysis
SELECT
    year,
    month,
    airport_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    SUM(arr_cancelled) AS cancelled_flights
FROM airline_data
GROUP BY year, month, airport_name
ORDER BY year, month, total_arrivals DESC;

-- Top 10 Airports by Delay Percentage
SELECT
    airport_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    ROUND(
        SUM(arr_del15) * 100.0 / NULLIF(SUM(arr_flights), 0), 2
    ) AS delay_percentage
FROM airline_data
GROUP BY airport_name
HAVING SUM(arr_flights) > 0
ORDER BY delay_percentage DESC
LIMIT 10;

-- Top 10 Airports by Delayed Flights
SELECT
    airport_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    ROUND(
        SUM(arr_del15) * 100.0 / SUM(arr_flights), 2
    ) AS delay_percentage
FROM airline_data
GROUP BY airport_name
ORDER BY delayed_arrivals DESC
LIMIT 10;

-- Airline-wise Cancellation Percentage

SELECT
    carrier_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_cancelled) AS cancelled_flights,
    ROUND(
        SUM(arr_cancelled) * 100.0 /
        NULLIF(SUM(arr_flights), 0), 2
    ) AS cancellation_percentage
FROM airline_data
GROUP BY carrier_name
ORDER BY cancellation_percentage DESC;

-- Average Delay Duration by Airline

SELECT
    carrier_name,
    SUM(arr_del15) AS delayed_flights,
    ROUND(
        SUM(arr_delay) / NULLIF(SUM(arr_del15), 0), 2
    ) AS avg_delay_minutes
FROM airline_data
GROUP BY carrier_name
ORDER BY avg_delay_minutes DESC;

-- Airline-wise Delay Reasons

SELECT
    carrier_name,
    ROUND(SUM(carrier_delay), 2) AS carrier_delay,
    ROUND(SUM(weather_delay), 2) AS weather_delay,
    ROUND(SUM(nas_delay), 2) AS nas_delay,
    ROUND(SUM(security_delay), 2) AS security_delay,
    ROUND(SUM(late_aircraft_delay), 2) AS late_aircraft_delay
FROM airline_data
GROUP BY carrier_name
ORDER BY carrier_delay DESC;

-- Airport-wise Cancellation Percentage

SELECT
    airport_name,
    SUM(arr_flights) AS total_arrivals,
    SUM(arr_cancelled) AS cancelled_flights,
    ROUND(
        SUM(arr_cancelled) * 100.0 /
        NULLIF(SUM(arr_flights), 0), 2
    ) AS cancellation_percentage
FROM airline_data
GROUP BY airport_name
ORDER BY cancellation_percentage DESC;

-- Top 10 Airports by Cancellation

SELECT
    airport_name,
    SUM(arr_cancelled) AS cancelled_flights,
    SUM(arr_flights) AS total_arrivals,
    ROUND(
        SUM(arr_cancelled) * 100.0 /
        NULLIF(SUM(arr_flights), 0), 2
    ) AS cancellation_percentage
FROM airline_data
GROUP BY airport_name
ORDER BY cancelled_flights DESC
LIMIT 10;

-- Year-wise Performance Analysis
DESCRIBE airline_data;
SELECT
    year,
SUM(arr_flights) AS total_arrivals,
    SUM(arr_del15) AS delayed_arrivals,
    SUM(arr_cancelled) AS cancelled_flights,
     ROUND(
        SUM(arr_del15) * 100.0 /
        NULLIF(SUM(arr_flights), 0), 2
    ) AS delay_percentage
    FROM airline_data
    GROUP BY year
    ORDER BY year;
    
    -- Airline Ranking Analysis
    SELECT
    carrier_name,
    SUM(arr_flights) AS total_arrivals,
    RANK() OVER (ORDER BY SUM(arr_flights) DESC) AS airline_rank
    FROM airline_data
    GROUP BY carrier_name
    ORDER BY airline_rank;
    
    -- Best & Worst Performing Airlines
    
   -- Best Performing Airline

SELECT
    carrier_name,
    SUM(arr_flights) AS total_arrivals
FROM airline_data
GROUP BY carrier_name
ORDER BY total_arrivals DESC
LIMIT 1;


-- Worst Performing Airline

SELECT
    carrier_name,
    SUM(arr_flights) AS total_arrivals
FROM airline_data
GROUP BY carrier_name
ORDER BY total_arrivals ASC
LIMIT 1;

-- Airport Ranking Analysis

SELECT
    airport_name,
    SUM(arr_flights) AS total_arrivals,
    RANK() OVER (ORDER BY SUM(arr_flights) DESC) AS airport_rank
FROM airline_data
GROUP BY airport_name
ORDER BY airport_rank;
    