# NYC Rental Market Analysis

An end-to-end data analysis project examining NYC rental market trends from 2015 to 2026, with a focus on the impact of COVID-19 on long-term rent levels.

**[View the Interactive Tableau Dashboard →](https://public.tableau.com/app/profile/nicholas.celotto/viz/NYCRentMarketAnalysis/Dashboard)**

---

## Key Findings

- **$3,258/month** — average NYC metro rent as of February 2026
- **+52.9% total growth** since 2015
- **+16.5% in 2022** — the largest single-year jump in the dataset, driven by post-COVID demand surging back to the city
- **+27.6% post-COVID premium** — average rents since June 2021 are 27.6% higher than pre-COVID averages
- The COVID rent dip was temporary — rents fully recovered within 18 months and stabilized at a permanently higher level

---

## Tools Used

| Tool | Purpose |
|---|---|
| Excel | Initial data exploration and filtering |
| Python (pandas) | Data cleaning and reshaping (wide → long format) |
| PostgreSQL | Database storage and SQL analysis |
| Tableau Public | Interactive dashboard and visualization |

---

## Data Source

**Zillow Observed Rent Index (ZORI): All Homes Plus Multifamily, Smoothed**

- Source: [Zillow Research Data](https://www.zillow.com/research/data/)
- Geographic level: Metro Statistical Area (MSA)
- Coverage: January 2015 – February 2026
- The ZORI measures asking rents weighted to reflect the rental housing stock, smoothed to reduce seasonal variation

---

## Project Workflow

### 1. Data Collection & Cleaning
Downloaded the Zillow ZORI dataset — a wide-format CSV with one row per metro area and one column per month (~139 date columns). Filtered to New York, NY and used Python (pandas) to unpivot the data from wide format to long format, producing one row per month. Added helper columns for year, month, and COVID period classification (Pre-COVID / COVID / Post-COVID).

**Period definitions:**
- Pre-COVID: before March 2020
- COVID: March 2020 – May 2021
- Post-COVID: June 2021 onward

### 2. SQL Analysis (PostgreSQL)
Loaded the cleaned CSV into a PostgreSQL database and wrote 5 queries to analyze the data:

1. **Average rent by year** — overall trend with min/max range per year
2. **Rent by period** — Pre-COVID vs COVID vs Post-COVID comparison
3. **Year-over-year % change** — using `LAG()` window function to identify the biggest single-year jumps
4. **Highest and lowest months** — using `RANK()` window function to rank all 134 months by rent level
5. **12-month rolling average** — using `ROWS BETWEEN 11 PRECEDING AND CURRENT ROW` to smooth seasonal variation and reveal the underlying trend

See [`queries.sql`](queries.sql) for the full annotated queries.

### 3. Tableau Dashboard
Built an interactive dashboard with four KPI cards and three charts:

**KPIs:** Current rent, total growth since 2015, biggest YoY jump, post-COVID premium

**Charts:**
- NYC Rent Trend (2015–2026) — line chart colored by period
- Year-over-Year % Change — bar chart showing annual growth rate
- Monthly Rent vs 12-Month Rolling Average — dual line showing raw vs smoothed trend

---

## Files

| File | Description |
|---|---|
| `queries.sql` | All 5 SQL queries with comments |
| `nyc_rent_clean.csv` | Cleaned long-format dataset used for analysis |
| `README.md` | This file |

---

## Author

**Nick Celotto**
[nickcelotto.com](https://nickcelotto.com) · [LinkedIn](https://www.linkedin.com/in/nickcelotto) · [GitHub](https://github.com/nickcelotto)
