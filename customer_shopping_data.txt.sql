customer_shopping_data


1. All transactions from "Kanyon"?

SELECT *
FROM customer_shopping_data
WHERE shopping_mall = 'Kanyon';

2. Purchases by customers aged over 50?

SELECT *
FROM customer_shopping_data
WHERE age > 50;

3. First 10 rows?

SELECT *
FROM customer_shopping_data
LIMIT 10;

4. Unique product categories?

SELECT DISTINCT category
FROM customer_shopping_data;

5. Price greater than 1000?

SELECT *
FROM customer_shopping_data
WHERE price > 1000;

6. Female customers buying Clothing?

SELECT *
FROM customer_shopping_data
WHERE gender = 'Female'
  AND category = 'Clothing';

7. Quantity between 2 and 5?

SELECT *
FROM customer_shopping_data
WHERE quantity BETWEEN 2 AND 5;

8. Total number of purchases per mall?

SELECT shopping_mall, COUNT(*) AS total_purchases
FROM customer_shopping_data
GROUP BY shopping_mall;

9. Average price per category?

SELECT category, AVG(price) AS avg_price
FROM customer_shopping_data
GROUP BY category;

10. Total revenue by payment method?

SELECT payment_method, SUM(price) AS total_revenue
FROM customer_shopping_data
GROUP BY payment_method;

11. Purchase count by gender?

SELECT gender, COUNT(*) AS purchase_count
FROM customer_shopping_data
GROUP BY gender;

12. Highest purchase price?

SELECT MAX(price) AS highest_price
FROM customer_shopping_data;

13. Transactions in 2022?

SELECT *
FROM customer_shopping_data
WHERE YEAR(STR_TO_DATE(invoice_date, '%d/%m/%Y')) = 2022;

14. Purchases per month?

SELECT MONTH(STR_TO_DATE(invoice_date, '%d/%m/%Y')) AS month,
       COUNT(*) AS total_purchases
FROM customer_shopping_data
GROUP BY month
ORDER BY month;

15. Average quantity per month?

SELECT MONTH(STR_TO_DATE(invoice_date, '%d/%m/%Y')) AS month,
       AVG(quantity) AS avg_quantity
FROM customer_shopping_data
GROUP BY month
ORDER BY month;

16. Customers buying both Clothing and Shoes?

SELECT customer_id
FROM customer_shopping_data
WHERE category IN ('Clothing', 'Shoes')
GROUP BY customer_id
HAVING COUNT(DISTINCT category) = 2;

17. Top 5 customers by spending?

SELECT customer_id, SUM(price) AS total_spent
FROM customer_shopping_data
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

18. Most popular mall for age 20–30?

SELECT shopping_mall, COUNT(*) AS purchase_count
FROM customer_shopping_data
WHERE age BETWEEN 20 AND 30
GROUP BY shopping_mall
ORDER BY purchase_count DESC
LIMIT 1;

19. Revenue per mall per year?

SELECT shopping_mall,
       YEAR(STR_TO_DATE(invoice_date, '%d/%m/%Y')) AS year,
       SUM(price) AS total_revenue
FROM customer_shopping_data
GROUP BY shopping_mall, year
ORDER BY year, total_revenue DESC;

20. Category with highest revenue?

SELECT category, SUM(price) AS total_revenue
FROM customer_shopping_data
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 1;

21. Top 3 payment methods by transactions?

SELECT payment_method, COUNT(*) AS total_transactions
FROM customer_shopping_data
GROUP BY payment_method
ORDER BY total_transactions DESC
LIMIT 3;

22. Average spending per customer?

SELECT customer_id, AVG(price) AS avg_spent
FROM customer_shopping_data
GROUP BY customer_id;


