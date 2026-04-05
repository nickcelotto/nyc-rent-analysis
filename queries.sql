-- ============================================================
-- NYC Rental Market Analysis — SQL Queries
-- Database: PostgreSQL
-- Data Source: Zillow Observed Rent Index (ZORI), All Homes Smoothed
-- Author: Nick Celotto
-- ============================================================


-- ============================================================
-- QUERY 1: Average, Min, and Max Rent by Year
-- Shows the overall rent trend year over year.
-- Reveals the COVID dip in 2020 and the post-COVID surge in 2022.
-- ============================================================

SELECT 
    year,
    ROUND(AVG(rent), 2)  AS avg_rent,
    ROUND(MIN(rent), 2)  AS min_rent,
    ROUND(MAX(rent), 2)  AS max_rent
FROM rent_data
GROUP BY year
ORDER BY year;


-- ============================================================
-- QUERY 2: Average Rent by COVID Period
-- Compares rent across three eras: Pre-COVID, COVID, Post-COVID.
-- Key finding: Post-COVID average is 27% higher than Pre-COVID.
-- ============================================================

SELECT
    period,
    COUNT(*)                        AS months,
    ROUND(AVG(rent), 2)             AS avg_rent,
    ROUND(MIN(rent), 2)             AS lowest_rent,
    ROUND(MAX(rent), 2)             AS highest_rent,
    ROUND(MAX(rent) - MIN(rent), 2) AS rent_range
FROM rent_data
GROUP BY period
ORDER BY avg_rent;


-- ============================================================
-- QUERY 3: Year-over-Year Dollar and Percent Change
-- Uses the LAG() window function to compare each year's average
-- rent against the prior year.
-- Key finding: 2022 saw the largest single-year jump at +16.5%
-- (+$399/month), driven by post-COVID demand returning to NYC.
-- ============================================================

SELECT
    year,
    ROUND(AVG(rent), 2) AS avg_rent,
    ROUND(AVG(rent) - LAG(AVG(rent)) OVER (ORDER BY year), 2) AS dollar_change,
    ROUND(
        ((AVG(rent) - LAG(AVG(rent)) OVER (ORDER BY year)) 
        / LAG(AVG(rent)) OVER (ORDER BY year)) * 100
    , 2) AS pct_change
FROM rent_data
GROUP BY year
ORDER BY year;


-- ============================================================
-- QUERY 4: Highest and Lowest Rent Months on Record
-- Uses RANK() window function to rank every month by rent level.
-- Key finding: Top 5 highest months all occurred in 2025.
-- Bottom 5 lowest months all occurred in 2015.
-- ============================================================

SELECT
    date,
    year,
    month,
    period,
    rent,
    RANK() OVER (ORDER BY rent DESC) AS rank_highest,
    RANK() OVER (ORDER BY rent ASC)  AS rank_lowest
FROM rent_data
ORDER BY rent DESC;


-- ============================================================
-- QUERY 5: Monthly Rent with 12-Month Rolling Average
-- Uses a window function with ROWS BETWEEN to calculate a
-- trailing 12-month average for each data point.
-- The rolling average smooths out seasonal variation and reveals
-- the true underlying trend — the same technique used in
-- financial and real estate market analysis.
-- ============================================================

SELECT
    date,
    year,
    month,
    period,
    rent,
    ROUND(
        AVG(rent) OVER (
            ORDER BY date
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW
        )
    , 2) AS rolling_12m_avg
FROM rent_data
ORDER BY date;
