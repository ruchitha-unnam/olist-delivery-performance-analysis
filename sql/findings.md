# Olist Delivery Performance: Findings

## Excel
- 99,441 orders; 96,470 delivered orders with a measured delivery date.
- Late orders 6,534 (6.77%); avg delivery 12.5 days; avg delay on late orders 10.6 days.
- Worst months for late %: Mar-18 (18.96%), Feb-18 (14.13%). Sep-16 (100%) is ignored: very few orders.

## SQL (MySQL, 5 tables joined)
- KPIs match Excel: 96,470 / 6,534 / 6.77% / 12.50 days.
- Worst states by late %: MA 17.43, CE 13.76, BA 12.16, RJ 12.11, PA 11.21.
- Categories vary little: audio 11.78% (348 orders), bebes 8.05% (2,809 orders), eletronicos 7.63%.
  Late delivery depends more on state than on product category.
- Review score: on time 4.29 vs late 2.27.
- By delay: on time 4.29, late 1-3 days 3.29, late 4-7 days 2.10, late 8+ days 1.70.
- Monthly late %: Nov-17 12.40 (Black Friday), Feb-18 14.13, Mar-18 18.96 (peak), then Apr-18 4.50.
  Late deliveries come in peaks, not steadily.

## Power BI (olist_dashboard.pbix)
- Page 1 Delivery Performance: KPI cards, monthly late % trend, late % by state, state filter.
- Page 2 Customer Satisfaction: review score by delivery delay, review score by month, state table.
- Data model: 5 tables, 4 relationships; DAX columns (delivery_days, delay_days, is_late, Delivery Band) and measures (Late %, Orders Measured, Avg Delivery Days, Avg Review Score).
- Totals match Excel and SQL: 99,441 orders, 96,470 measured, 6,534 late (6.77%), avg delivery 12.5 days.
- Review score falls from 4.29 (on time) to 3.29 / 2.10 / 1.70 as lateness grows.
