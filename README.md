# Superstore Sales & Profit Analysis

End-to-end analysis of retail sales data (2014–2017) using **MySQL** for data exploration, cleaning, and analysis, and **Power BI** for the dashboard.

## Business Questions
- How is the business performing overall, and is it growing?
- Which products and states are losing money?
- How does discounting affect profit?
- Who are the most valuable customers, and who is becoming inactive?

## Dataset
- **Source:** Superstore sales dataset (9,994 rows, 21 columns)
- **Period:** January 2014 – December 2017
- **Scope:** 5,009 orders, 793 customers, 1,862 products, 3 categories, 17 sub-categories

## Tools
- MySQL (phpMyAdmin)
- Power BI

## Process
1. **Exploration:** checked structure, NULLs, duplicates, and invalid values (`01_data_exploration.sql`)
2. **Cleaning:** converted `Order Date` and `Ship Date` from VARCHAR to DATE (`02_data_cleaning.sql`)
3. **Analysis:** ran SQL queries for performance, trend, product, discount, region, customer, and shipping (`03_data_analysis.sql`)
4. **Visualization:** built a Power BI dashboard from the cleaned data

## Key Insights
- **Overall:** $2.30M in sales and $286.40K in profit, with a 12.47% profit margin.
- **Growth:** sales grew about 51% and profit about 89% from 2014 to 2017, despite a 2.83% sales dip in 2015.
- **Loss-making products:** Tables (-$17.7K), Bookcases (-$3.5K), and Supplies (-$1.2K) are the only sub-categories with losses.
- **Discounts:** every discount level of 30% or higher produces a negative total profit. Undiscounted sales earn the most profit ($321K).
- **Regions:** 10 states are loss-making, all with average discounts above 28%. Texas has the largest loss (-$25.7K).
- **Customers:** several high-spending customers have not purchased in over 300 days, such as Peter Fuller (835 days) and Bill Shonely (558 days).
- **Shipping:** Standard Class handles the most orders and averages 5.0 days, compared with 0 days for Same Day.

## Recommendations
- Review the discount policy, especially discounts of 30% or more.
- Investigate pricing and costs for Tables, Bookcases, and Supplies.
- Reassess discounting in loss-making states such as Texas, Ohio, and Pennsylvania.
- Run re-engagement campaigns for high-value customers who have become inactive.

## Dashboard
![Dashboard](dashboard/dashboard.png)
