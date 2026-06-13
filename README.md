# 🌍 Global Energy Consumption Analysis (ETL + Dashboard)

## Executive Summary
Analyzed 30+ years of global energy data across 200+ countries to identify renewable energy growth trends. Built a full ETL pipeline and visualizations revealing that solar energy grew 1,000x between 2000–2022, while COVID-19 caused the largest single-year drop in fossil fuel consumption in modern history (-5.35% in 2020).

## Business Problem
Energy companies and policymakers need to track the global shift from fossil fuels to renewables to make investment and infrastructure decisions. This project answers: Which countries are leading the energy transition, and how has the global energy mix shifted over the past two decades?

## Tools & Technologies
`Python` `Pandas` `SQLite` `SQL` `Matplotlib` `Seaborn` `Jupyter Notebook`

## Key Findings
- Solar energy grew from 3 TWh (2000) to 3,399 TWh (2022) — a 1,000x increase in 22 years
- COVID-19 caused a -5.35% drop in global fossil fuel consumption in 2020, the largest on record
- Iceland (84.1%), Norway (71.6%), and Sweden (53.3%) are the only top economies above 50% renewables
- Russia burns 2.5x more energy per unit of GDP than Germany, reflecting heavy industry vs services-based economies

## Visualizations

### Solar & Wind Growth (2000–2022)
![Solar Wind Growth](dashboard/solar_wind_growth.png)

### Renewables Share by Country (2022)
![Renewables Share](dashboard/renewables_share_2022.png)

### Global Fossil Fuel Consumption Trend
![Fossil Fuel Trend](dashboard/fossil_fuel_trend.png)

## Methodology
1. **Extract** — Loaded raw CSV (Our World in Data, 200+ countries, 1990–2022)
2. **Transform** — Removed regional aggregations, filtered nulls, engineered features
3. **Load** — Saved cleaned data to CSV and SQLite database
4. **Analyze** — Wrote 5 SQL queries using aggregations, window functions, and derived metrics
5. **Visualize** — Built 3 publication-quality charts with annotated insights

## How to Run
1. Clone repo: `git clone https://github.com/akshayjegy/energy-etl-dashboard.git`
2. Install dependencies: `pip install -r requirements.txt`
3. Run: `jupyter notebook notebooks/etl_pipeline.ipynb`

## Data Source
Our World in Data — Energy Dataset (via Kaggle)

## Next Steps
- Connect Power BI for interactive dashboard
- Automate pipeline with Apache Airflow
- Add ML forecasting for 2030 renewable energy projections
