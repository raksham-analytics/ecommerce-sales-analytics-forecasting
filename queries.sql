-- E-Commerce Sales Analytics (MySQL)
-- Table orders_synthetic was loaded from orders_synthetic.csv
-- using MySQL Workbench Table Data Import Wizard.

CREATE DATABASE ecommerce;
USE ecommerce;

-- 1. Check total rows (10,933 orders)
SELECT COUNT(*) FROM ecommerce.orders_synthetic;

-- 2. Convert order_date from text to DATE
ALTER TABLE ecommerce.orders_synthetic
MODIFY order_date DATE;

-- 3. Category-wise sales, profit and profit margin
SELECT category,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margin_pct
FROM ecommerce.orders_synthetic
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Month-wise sales trend (exported as monthly_sales.csv)
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(sales), 2) AS total_sales
FROM ecommerce.orders_synthetic
GROUP BY month
ORDER BY month;
