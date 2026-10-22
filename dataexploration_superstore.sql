-- list top ten customers by total sales amount, show customer id, full name and total sales
SELECT 
	c.id,
	firstname || ' ' || lastname as full_name,
	SUM(price) as total_sales
FROM customer c
INNER JOIN sales s
ON c.id = s.customerid
GROUP BY c.id,full_name
ORDER BY total_sales desc
LIMIT 10;

--TOTAL sales per month for year 2023
SELECT EXTRACT(month from orderdate) as  month,SUM(price) as total_sales
FROM sales
where to_char(orderdate,'yyyy')::int = 2023
GROUP BY month
ORDER BY month ;

-- find products that have never been sold

SELECT * 
FROM products p
LEFT JOIN sales s
on p.productid = s.productid 
where s.productid is null;

-- how many new customers acquired in 2022 without using min function 

SELECT COUNT(*)
FROM
(
SELECT customerid,count(*)
FROM
(
SELECT 
	customerid,orderdate,first_value(orderdate) OVER (partition by customerid ORDER BY orderdate) as first_order
FROM sales
GROUP BY customerid,orderdate
ORDER BY customerid,orderdate
)
where to_char(first_order,'yyyy')::int = 2022 
GROUP BY customerid
);
-- how many new customers acquired in 2022 with min function

SELECT COUNT(*)
FROM
(
SELECT 
	customerid,MIN(orderdate)
FROM sales
GROUP BY customerid
HAVING to_char(min(orderdate),'yyyy')::int = 2022
);

--calculate profit margin for each category

SELECT 
category,ROUND((SUM(profit)/sum(s.price))*100,2) as profit_margin
from products p
INNER JOIN sales s
ON p.productid = s.productid
GROUP BY category;

-- for each category show date-wise sales and a running total of sales over time

WITH category_sales
AS
(
SELECT category,orderdate,sum(s.price) as pr
from products p
INNER JOIN sales s
ON p.productid = s.productid
GROUP BY category,orderdate
ORDER BY category,orderdate
)
SELECT *,SUM(pr) OVER (PARTITION BY category ORDER BY orderdate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as  running_total
FROM category_sales;

-- get most recent order for every customer

WITH cte as
(SELECT customerid,MAX(orderdate) as order_date
FROM sales 
GROUP BY customerid
ORDER BY customerid
)
SELECT DISTINCT s.customerid,s.orderid,s.orderdate
FROM sales s
INNER JOIN cte c
ON s.customerid = c.customerid
WHERE orderdate = order_date
ORDER BY customerid;

--classify customers based on their total sale. show customerid,name, totalsale

with customer_totals as 
(
SELECT c.id,c.firstname || ' ' || c.lastname as full_name, sum(price) as total_sales
FROM customer c 
INNER JOIN sales s
On c.id = s.customerid
GROUP BY c.id,full_name
)

SELECT *,
CASE 
WHEN total_sales >= 15000 then 'Platinum'
WHEN total_sales >= 10000 then 'Gold'
WHEN total_sales >= 5000 then 'Silver'
ELSE 'Bronze'
END as customer_category
FROM customer_totals;

-- for each category find product with highest total sales
SELECT 
	*
	
FROM(
SELECT category,productname,SUM(s.price) as product_sales,RANK() OVER (PARTITION BY category ORDER BY sum(s.price) desc) as rnk
from products p
INNER JOIN sales s
ON p.productid = s.productid
GROUP BY category,productname)
where rnk = 1;

-- actual vs target sales by category and year
SELECT *
FROM targetsales;

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2020 as target_sales FROM targetsales where category = 'Furniture' )
from products p
INNER JOIN sales s
	ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2020 and category = 'Furniture'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2021 as target_sales FROM targetsales where category = 'Furniture' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2021 and category = 'Furniture'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2022 as target_sales FROM targetsales where category = 'Furniture' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2022 and category = 'Furniture'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL 

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2023 as target_sales FROM targetsales where category = 'Furniture' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2023 and category = 'Furniture'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2020 as target_sales FROM targetsales where category = 'Office Supplies' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2020 and category = 'Office Supplies'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2021 as target_sales FROM targetsales where category = 'Office Supplies' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2021 and category = 'Office Supplies'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2022 as target_sales FROM targetsales where category = 'Office Supplies' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2022 and category = 'Office Supplies'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL 

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2023 as target_sales FROM targetsales where category = 'Office Supplies' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2023 and category = 'Office Supplies'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2020 as target_sales FROM targetsales where category = 'Technology' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2020 and category = 'Technology'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2021 as target_sales FROM targetsales where category = 'Technology' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2021 and category = 'Technology'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2022 as target_sales FROM targetsales where category = 'Technology' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2022 and category = 'Technology'
GROUP BY category,EXTRACT(year FROM orderdate)

UNION ALL 

SELECT 
	category,
	EXTRACT(year FROM orderdate) as year,
	sum(s.price) as actual_sales,
	(SELECT sales_2023 as target_sales FROM targetsales where category = 'Technology' )
from products p
INNER JOIN sales s
ON p.productid = s.productid
WHERE EXTRACT(year FROM orderdate) = 2023 and category = 'Technology'
GROUP BY category,EXTRACT(year FROM orderdate)
ORDER BY year ;

--- easier way

SELECT
    p.category,
    EXTRACT(YEAR FROM s.orderdate) AS year,
    SUM(s.price) AS actual_sales,
    CASE
        WHEN EXTRACT(YEAR FROM s.orderdate) = 2020 THEN t.sales_2020
        WHEN EXTRACT(YEAR FROM s.orderdate) = 2021 THEN t.sales_2021
        WHEN EXTRACT(YEAR FROM s.orderdate) = 2022 THEN t.sales_2022
        WHEN EXTRACT(YEAR FROM s.orderdate) = 2023 THEN t.sales_2023
    END AS target_sales
FROM products p
INNER JOIN sales s
ON p.productid = s.productid
INNER JOIN targetsales t
ON p.category = t.category
GROUP BY
    p.category,
    EXTRACT(YEAR FROM s.orderdate),
    t.sales_2020,
    t.sales_2021,
    t.sales_2022,
    t.sales_2023
ORDER BY
    p.category,
    year;


