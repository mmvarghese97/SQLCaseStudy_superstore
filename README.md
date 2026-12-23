# SQLCaseStudy_superstore
Superstore Sales: SQL Case Study

Analysis of customers, products and sales targets for a superstore, using PostgreSQL. The data covers 8,027 sales lines from 2020 to 2023, with 783 customers and 1,810 products.

Tools: PostgreSQL, pgAdmin

Questions answered
Who are the top 10 customers by sales?
How did actual sales compare with target for each category and year?
Which category has the best profit margin?
Which product sells most in each category, and which has never sold?
How many new customers joined in 2022?
How do customers split into Platinum, Gold, Silver and Bronze tiers?
What was each customer's most recent order?
Key findings
Technology missed its sales target every year. The gap was largest in 2023, with sales of about 296,000 against a target of 400,000.
Furniture improved the most against target. It missed in 2020 and 2021, then beat target in 2022 and nearly doubled it in 2023 (about 198,000 against 100,000).
Office Supplies has the best profit margin at 15.4%, followed by Technology (12.2%) and Furniture (8.0%).
Most customers are low spenders. 664 of 783 are in the Bronze tier (under 5,000), and only one reaches Platinum (15,000 or more).
78 new customers were acquired in 2022. I solved this two ways, with and without MIN, and got the same result.
SQL skills used
Window functions: RANK, FIRST_VALUE, running totals with ROWS BETWEEN
Common table expressions (CTEs) and nested subqueries
LEFT JOIN to find products with no sales
Customer segmentation with CASE
Rewriting a long UNION ALL query as a single join with CASE
