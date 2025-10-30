/* ===========================================================
   Project: Cafe Sales Analysis
   Author: Muhammad Akbar Khan
   Purpose: Perform basic exploratory data analysis (EDA)
   =========================================================== */


/* -----------------------------------------------------------
   1. View cleaned dataset
   ----------------------------------------------------------- */
SELECT *
FROM cafe_sales_cleaned
LIMIT 30;


/* -----------------------------------------------------------
   2. Total quantity sold per item
   ----------------------------------------------------------- */
SELECT item, SUM(quantity) AS total_quantity
FROM cafe_sales_cleaned
GROUP BY item
ORDER BY total_quantity DESC;


/* -----------------------------------------------------------
   3. Total revenue generated per item
   ----------------------------------------------------------- */
SELECT item, SUM(total_spent) AS total_revenue
FROM cafe_sales_cleaned
GROUP BY item
ORDER BY total_revenue DESC;


/* -----------------------------------------------------------
   4. Total revenue by location
   ----------------------------------------------------------- */
SELECT location, SUM(total_spent) AS revenue
FROM cafe_sales_cleaned
GROUP BY location
ORDER BY revenue DESC;


/* -----------------------------------------------------------
   5. Total quantity sold by location
   ----------------------------------------------------------- */
SELECT location, SUM(quantity) AS total_quantity
FROM cafe_sales_cleaned
GROUP BY location
ORDER BY total_quantity DESC;


/* -----------------------------------------------------------
   6. Total revenue by payment method
   ----------------------------------------------------------- */
SELECT payment_method, SUM(total_spent) AS revenue
FROM cafe_sales_cleaned
GROUP BY payment_method
ORDER BY revenue DESC;


/* -----------------------------------------------------------
   7. Total quantity sold by payment method
   ----------------------------------------------------------- */
SELECT payment_method, SUM(quantity) AS total_quantity
FROM cafe_sales_cleaned
GROUP BY payment_method
ORDER BY total_quantity DESC;


/* -----------------------------------------------------------
   8. Daily sales trend (total spent per day)
   ----------------------------------------------------------- */
SELECT transaction_date, SUM(total_spent) AS daily_revenue
FROM cafe_sales_cleaned
GROUP BY transaction_date
ORDER BY transaction_date;


/* -----------------------------------------------------------
   9. Top 20 item-location combinations by total revenue
   ----------------------------------------------------------- */
SELECT item, location, SUM(total_spent) AS total_revenue
FROM cafe_sales_cleaned
GROUP BY item, location
ORDER BY total_revenue DESC
LIMIT 20;


/* -----------------------------------------------------------
   10. Average transaction value by payment method
   ----------------------------------------------------------- */
SELECT payment_method, ROUND(AVG(total_spent), 2) AS avg_transaction_value
FROM cafe_sales_cleaned
GROUP BY payment_method
ORDER BY avg_transaction_value DESC;
