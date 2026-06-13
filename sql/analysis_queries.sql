-- ============================================
-- Global Energy Analysis SQL Queries
-- Dataset: Our World in Data - Energy (2000-2022)
-- Author: Your Name
-- ============================================

-- Query 1: Top 10 countries by average renewables consumption (2000-2022)
SELECT 
    country,
    ROUND(AVG(renewables_consumption), 2) AS avg_renewables_TWh
FROM energy_data
WHERE year BETWEEN 2000 AND 2022
    AND renewables_consumption > 0
GROUP BY country
ORDER BY avg_renewables_TWh DESC
LIMIT 10;

-- Query 2: Year-over-year % change in global fossil fuel consumption
SELECT 
    year,
    ROUND(SUM(fossil_fuel_consumption), 2) AS total_fossil_TWh,
    ROUND(
        (SUM(fossil_fuel_consumption) - LAG(SUM(fossil_fuel_consumption)) 
        OVER (ORDER BY year)) 
        / LAG(SUM(fossil_fuel_consumption)) OVER (ORDER BY year) * 100
    , 2) AS yoy_change_pct
FROM energy_data
WHERE year BETWEEN 2000 AND 2022
GROUP BY year
ORDER BY year;

-- Query 3: Countries leading the clean energy transition (2022)
SELECT
    country,
    year,
    ROUND(fossil_fuel_consumption / primary_energy_consumption * 100, 1) AS fossil_share_pct,
    ROUND(renewables_consumption / primary_energy_consumption * 100, 1) AS renewables_share_pct
FROM energy_data
WHERE year = 2022
    AND primary_energy_consumption > 0
ORDER BY renewables_share_pct DESC
LIMIT 15;

-- Query 4: Global solar and wind growth (2000-2022)
SELECT
    year,
    ROUND(SUM(solar_consumption), 2) AS global_solar_TWh,
    ROUND(SUM(wind_consumption), 2) AS global_wind_TWh,
    ROUND(SUM(solar_consumption) + SUM(wind_consumption), 2) AS combined_TWh
FROM energy_data
WHERE year BETWEEN 2000 AND 2022
GROUP BY year
ORDER BY year;

-- Query 5: GDP vs energy intensity by country (2018)
-- energy_per_trillion_gdp = TWh consumed per trillion USD of GDP
SELECT
    country,
    ROUND(gdp / 1e12, 2) AS gdp_trillion_usd,
    ROUND(primary_energy_consumption, 2) AS energy_TWh,
    ROUND(primary_energy_consumption / (gdp / 1e12), 2) AS energy_per_trillion_gdp
FROM energy_data
WHERE year = 2018
    AND gdp > 0
    AND primary_energy_consumption > 0
ORDER BY gdp_trillion_usd DESC
LIMIT 20;
