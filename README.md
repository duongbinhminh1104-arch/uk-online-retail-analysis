# UK Online Retail Analysis (SQL + Python)

Analysis of ~1 million transactions (Dec 2009 – Dec 2011) from a UK-based online gift retailer,
to understand sales trends, product performance and customer value.

## Business questions
1. How do revenue and orders change by month?
2. Which products and countries drive revenue?
3. What share of invoices is cancelled?
4. How many customers buy more than once?
5. Which customer segments are most valuable?

## Tools
Python (pandas, matplotlib), SQL (SQLite: CTEs, window functions), Google Colab

## Data cleaning
Removed duplicates, non-product lines (postage, adjustments), zero prices, cancelled invoices,
rows without a customer ID (~27% of rows) and bulk orders that were cancelled in full.
The customer analysis covers 776,859 sales lines.

## Key findings
- £16.8m revenue from 36,639 orders by 5,862 customers (average order value £458).
- Strong seasonality: revenue peaks in November (about £1.14m in both 2010 and 2011),
  around 1.7 times the average month; September to November brings 36–38% of annual revenue.
- The UK accounts for 83.5% of revenue; the largest overseas markets are EIRE (3.6%) and the Netherlands (3.3%).
- 15.9% of invoices are cancellations.
- 72% of customers ordered more than once.
- "Champions" are 25% of customers but generate 71% of revenue;
  "At risk" customers (14%) still represent about £1.6m of past revenue.

## Charts
![Monthly revenue](images/monthly_revenue.png)
![Top 10 products](images/top_products.png)
![Cohort retention](images/cohort_retention.png)

## Recommendations
- Plan stock and staffing for the September–November peak.
- Launch a loyalty offer for Champions and a win-back campaign for At-risk customers before the autumn.
- Review cancelled bulk orders: two cancelled orders worth ~£246k were inflating the product ranking.

## Limitations
- December 2011 covers only 9 days and is excluded from the monthly trend.
- The December 2009 cohort includes customers who bought before the data starts.
- Customers without an ID are excluded from the customer analysis.

## Data source
Online Retail II, UCI Machine Learning Repository (CC BY 4.0).
