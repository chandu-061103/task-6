
---

## **Customer Shopping Data – MySQL Practice**

### **Overview**

This repository contains a dataset of customer shopping transactions and a set of **22 MySQL practice questions** with solutions.
The purpose is to help learners strengthen their SQL skills by working on real-world e-commerce data.

---

### **Dataset Information**

The dataset used is **`customer_shopping_data.csv`**, which includes the following columns:

| Column Name      | Description                                           |
| ---------------- | ----------------------------------------------------- |
| `invoice_no`     | Unique transaction number                             |
| `customer_id`    | Unique customer identifier                            |
| `gender`         | Gender of the customer (Male/Female)                  |
| `age`            | Customer age                                          |
| `category`       | Product category (e.g., Clothing, Shoes, Books)       |
| `quantity`       | Number of items purchased                             |
| `price`          | Total price of the transaction                        |
| `payment_method` | Mode of payment (Credit Card, Debit Card, Cash, etc.) |
| `invoice_date`   | Date of transaction (DD/MM/YYYY)                      |
| `shopping_mall`  | Mall where purchase was made                          |

---

### **Practice Questions**

The repository contains **22 SQL queries** covering:

* Basic retrieval and filtering
* Aggregations & grouping
* Date functions
* Subqueries & advanced filtering
* Ranking & top-N queries

**Question Topics Include:**

1. Filtering by mall, customer age, and category
2. Aggregating sales by mall, category, and payment method
3. Finding top customers and popular malls
4. Analyzing sales trends by month and year
5. Identifying categories with the highest revenue

---

### **Usage**

1. Import the dataset into MySQL:

   ```sql
   CREATE DATABASE shopping_db;
   USE shopping_db;

   -- Create the table structure
   CREATE TABLE customer_shopping_data (
       invoice_no VARCHAR(20),
       customer_id VARCHAR(20),
       gender VARCHAR(10),
       age INT,
       category VARCHAR(50),
       quantity INT,
       price DECIMAL(10,2),
       payment_method VARCHAR(20),
       invoice_date VARCHAR(20),
       shopping_mall VARCHAR(50)
   );

   -- Load CSV data (update path as needed)
   LOAD DATA INFILE '/path/to/customer_shopping_data.csv'
   INTO TABLE customer_shopping_data
   FIELDS TERMINATED BY ','
   IGNORE 1 ROWS;
   ```

2. Run the queries provided in the file **`mysql_practice_solutions.sql`**.

---

### **Learning Goals**

By completing these exercises, you will:

* Gain hands-on experience with MySQL queries
* Practice data filtering, sorting, and grouping
* Learn to apply date and aggregation functions
* Perform revenue and customer analysis

---

