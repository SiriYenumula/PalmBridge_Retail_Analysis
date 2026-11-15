# PalmBridge Retail Co. — E-Commerce Sales and Profitability Analysis

An end-to-end data analysis project (Python, SQL, Power BI) on a synthetic US e-commerce dataset covering January 2022 to December 2024.

## Project Overview

PalmBridge Retail Co. is a fictional US online retailer. It generated **$1.61M in sales but only -$121 in profit** (-0.01% margin). This project cleans the data, finds out why profit is almost zero, and recommends how to fix it.

> The dataset is synthetic and created for learning and portfolio purposes. It does not represent a real company, customer or transaction.

## Business Questions

- Which categories and sub-categories lose money?
- Are discounts affecting profitability?
- Which regions and customer segments perform best?
- How did sales and profit change from 2022 to 2024?

## Tools and Technologies

| Area | Tools |
|---|---|
| Data cleaning and analysis | Python (pandas, numpy, matplotlib, seaborn), Google Colab |
| Database | MySQL |
| Dashboard | Power BI, DAX |
| Version control | Git, GitHub |

## Project Structure

```
PalmBridge_Retail_Analysis/
├── data/
│   ├── raw/palmbridge_raw_data.csv
│   └── processed/palmbridge_cleaned.csv
├── notebooks/            # cleaning and exploratory analysis (Colab)
├── sql/
│   ├── 01_create_table.sql
│   └── palmbridge_analysis.sql
├── powerbi/palmbridge.pbix
├── images/dashboard_screenshots/
├── README.md
└── requirements.txt
```

## Data Cleaning

The raw file had 501 rows and 14 columns. After cleaning it has **495 rows and 22 columns**, with no missing values and no duplicates.

| Issue found | Rows | Fix | Reason |
|---|---|---|---|
| Duplicate record (ORD-1010) | 1 | Removed | Prevents double counting |
| Missing order date | 5 | Rows dropped | A date cannot be estimated safely |
| Missing shipping cost | 4 | Filled with the median of the same category | Shipping cost varies strongly by category |
| Inconsistent segment text (e.g. "CORPORATE", "home office") | 8 | Standardized to 3 values | Correct grouping |
| Negative quantity | 3 | Converted to positive | Sales were positive, so it looks like a sign error |
| Dates stored as text | All | Converted to datetime | Enables time analysis |
| Column names with spaces and hyphens | All | Lowercase with underscores | Safe in Python, SQL and Power BI |

**Features added (8):** year, month, month_name, quarter, weekday, shipping_days, profit_status, discount_category.

Negative profits and large orders were kept on purpose, because they are genuine data.

## Key Findings

- **Profit is near zero because gains and losses cancel out.** The 263 profitable orders earned +$126,285 and the 232 loss-making orders (46.9%) lost -$126,405.
- **Discounts are the main cause.** No order without a discount lost money. Orders discounted 11–30% lost money 87.5% of the time, and all orders above 30% lost money. The correlation between discount and profit is -0.72.

| Discount level | Orders | Profit | Margin |
|---|---|---|---|
| No discount | 172 | +$98,064 | 17.6% |
| Low (up to 10%) | 97 | +$22,244 | 6.6% |
| Medium (11–30%) | 168 | -$53,557 | -10.2% |
| High (above 30%) | 58 | -$66,872 | -34.1% |

- **Three sub-categories drive the losses.** All 79 orders with a 30%+ discount are Tables, Printers or Desks. They lost **$83,289**, which cancels out the **+$83,168** earned on all other orders.
- **Furniture** loses money in all 5 regions (-$47,227, margin -9.8%), while **Office Supplies** is profitable in all 5 (+$57,601, margin 11.0%). Technology is the largest category (37% of sales) but also loses money (-$10,494).
- **Corporate** is the only loss-making customer segment (-$14,443, margin -3.0%). It receives the highest average discount (14.1%), and its Furniture margin is -15.5%.
- **Sales are flat** ($529K, $515K and $566K in 2022 to 2024) and profit never rises above a 1.2% margin. Q4 is the only clearly profitable quarter (+2.7%).
- **Shipping is not the main problem.** It is $11.3K in total, or 0.7% of sales.

## SQL Analysis

`sql/palmbridge_analysis.sql` contains 16 queries covering sales and profit by category, region, segment and sub-category, discount bands, loss-making orders, yearly and quarterly trends, and the 5 worst orders. The SQL results match the Python and Power BI totals (sales $1,610,886.59, profit -$120.65, 495 orders, 232 loss-making).

## Power BI Dashboard

A 6-page interactive dashboard with DAX measures (Total Sales, Total Profit, Profit Margin, Total Orders, Average Order Value, Average Discount, Loss-Making Orders and others) and a date table.

| Page | Focus |
|---|---|
| 1. Executive Overview | KPIs, sales and profit by year, sales by region |
| 2. Category and Sub-Category | Profit by category, top and loss-making sub-categories |
| 3. Regional Performance | Profit, orders, margin by region, region × category matrix |
| 4. Customer Segment | Segment sales, profit, discounts, segment × category margin |
| 5. Discount and Profit | Discount distribution, discount bands, discount vs profit scatter |
| 6. Time-Based Analysis | Monthly and quarterly trends, weekday margin |

![Executive Overview](images/dashboard_screenshots/page1_executive_overview.png)
![Category Analysis](images/dashboard_screenshots/page2_category_analysis.png)
![Regional Performance](images/dashboard_screenshots/page3_regional_performance.png)
![Customer Segment](images/dashboard_screenshots/page4_customer_segment.png)
![Discount and Profit](images/dashboard_screenshots/page5_discount_profit.png)
![Time Analysis](images/dashboard_screenshots/page6_time_analysis.png)

## Business Recommendations

1. Cap discounts at 20% or less on Tables, Printers and Desks.
2. Stop blanket discounting on Furniture.
3. Require approval for discounts above 10%, where average profit turns negative.
4. Promote high-margin sub-categories such as Labels, Pens & Art, Binders and Accessories.
5. Review Corporate pricing and discounts.
6. Track profit margin every month, not only sales.

These are estimates from past data. Higher prices or lower discounts may also reduce order volume, so changes should be tested first.

## How to Run

1. Run the notebook in `notebooks/` (upload the raw CSV to Colab).
2. In MySQL, run `sql/01_create_table.sql`, import `data/processed/palmbridge_cleaned.csv` into `palmbridge_cleaned`, then run `sql/palmbridge_analysis.sql`.
3. Open `powerbi/palmbridge.pbix` in Power BI Desktop.

## Limitations

- The dataset is synthetic, so findings illustrate analysis methods and are not real business performance.
- It has only 495 orders (about 100 per region), so small regional differences may be random.
- There are no customer or product columns, so analysis was done at segment and sub-category level.
- There is no cost column, and the file does not say how profit was calculated.
- Correlation shows that discounts and losses occur together. It does not prove that discounts alone cause the losses.
- The pattern that only three sub-categories receive 30%+ discounts probably reflects how the data was generated.

## Conclusion

PalmBridge earns almost no profit because the profit on full-price and lightly discounted orders is cancelled out by heavy discounting on Tables, Printers and Desks. Controlling discounts in these sub-categories and focusing on higher-margin products such as Office Supplies is the clearest route to profitability.
