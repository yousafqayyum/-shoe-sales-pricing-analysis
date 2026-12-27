# Shoe Sales & Pricing Analysis

An analysis of 2018 shoe e-commerce sales, using Python (Pandas) for data cleaning, PostgreSQL for analysis, and Power BI for visualisation.

## Objective

Understand how shoe sales vary by province, gender, brand/product, season, price and discount, so pricing and promotion decisions can be based on evidence rather than guesswork.

## Dataset

- 272,049 e-commerce sales records from 2018, covering product, province, season, customer type, price, discount and number of sales.

## Tools

- **Python (Pandas)** — data quality checks and cleaning
- **PostgreSQL** — SQL analysis queries
- **Power BI** — dashboards by province, gender, brand, price and discount

## Data cleaning

- Removed 5,288 duplicate rows.
- Filled missing customer IDs with `Guest`, keeping guest checkouts in the analysis.
- Corrected price formats: prices were stored as text with comma decimal separators, so `Unit_Price`, `Discount`, `Discount_Def`, `Price_excluding_KDV` and `Total_cost` were converted to numbers.
- Loaded the cleaned data into PostgreSQL as the `shoes_sales_2018` table.

The cleaning script is at `src/data_cleaning.py`.

## SQL analysis

The queries in `sql/analysis_queries.sql` answer questions such as:

- Total sales by season
- Sales and revenue by discount level
- Orders and revenue by customer type
- Top 10 products by gender and season
- Top 10 province/product combinations
- Summer-season sales by province, discount, product and customer type

## Key findings

- Dashboards built by province, gender, brand, price and discount show clear sales trends and pricing patterns across customer segments.
- Season and discount level are central drivers of sales volume and revenue, which the SQL queries quantify by group.

## Author

Yousaf Qayyum — BS Economics, International Islamic University Islamabad. Aspiring Junior Data Analyst and Research Assistant.
