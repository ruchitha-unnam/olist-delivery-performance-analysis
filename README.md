# Olist Delivery Performance & Customer Satisfaction

Excel + MySQL + Power BI project on the public Olist Brazilian e-commerce dataset (99,441 orders, 2016-2018).

## Business question
How often are orders delivered later than promised, where does it happen, and does it hurt customer reviews?

## Tools
- Excel (Power Query): cleaning, delivery_days / is_late columns, KPI sheet, data quality log
- MySQL 8: 5-table joins, views, CTEs, window functions (RANK, LAG), CASE WHEN
- Power BI: 2-page dashboard, DAX columns and measures

## Key findings
- 6.77% of delivered orders (6,534 of 96,470) arrived after the estimated date; average delivery takes 12.5 days.
- Late delivery depends more on location than product: MA 17.4%, CE 13.8%, BA 12.2%, RJ 12.1%, PA 11.2% late.
- Late deliveries come in peaks: Nov-17 12.4% (Black Friday), Feb-18 14.1%, Mar-18 19.0%, then Apr-18 4.5%.
- Review score is 4.29 for on-time orders vs 2.27 for late orders, and falls as delay grows:
  late 1-3 days 3.29, 4-7 days 2.10, 8+ days 1.70.

## Dashboard
![Delivery Performance](images/page_1.png)
![Customer Satisfaction](images/page_2.png)
[PDF version of the dashboard](powerbi/olist_dashboard.pdf)

## Data quality notes
- 99,441 unique orders; 96,478 delivered, of which 8 have no delivery date.
- 2,965 orders have no delivery date (cancelled or undelivered); excluded from late %.
- Sep-16, Sep-18 and Oct-18 have very few orders, so monthly late % there is ignored.
- Late = delivered date after estimated delivery date (compared by calendar day).
- Totals match across Excel, SQL and Power BI.

## Folder structure
- data/: 5 source CSV files
- excel/: olist_orders_analysis.xlsx
- sql/: 01-08 query files, findings.md
- powerbi/: olist_dashboard.pbit (template, no data), olist_dashboard.pdf
- images/: dashboard screenshots

## Dataset
Brazilian E-Commerce Public Dataset by Olist: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## How to reproduce
1. Download the dataset from the link above, load the 5 CSV files into MySQL (database olist_db), then run the sql files in order.
2. Open excel/olist_orders_analysis.xlsx for the cleaned orders data and pivots.
3. Open powerbi/olist_dashboard.pbit in Power BI Desktop and connect it to the MySQL database olist_db.
