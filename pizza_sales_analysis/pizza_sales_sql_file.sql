CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    pizza_size CHAR(1),
    pizza_category VARCHAR(50),
    pizza_ingredients TEXT,
    pizza_name VARCHAR(100)
);


select * from pizza_sales  ;


-- Problem Statement 1:
-- Calculate the total revenue generated from all pizza sales.

SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;


-- Problem Statement 2:
-- Calculate the average order value (AOV).

SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS avg_order_value
FROM pizza_sales;


-- Problem Statement 3:
-- Calculate the total quantity of pizzas sold.

SELECT SUM(quantity) AS total_qty_sold
FROM pizza_sales;


-- Problem Statement 4:
-- Find the total number of unique orders placed.

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;


-- Problem Statement 5:
-- Calculate the average quantity of pizzas sold per order.

SELECT SUM(quantity) / COUNT(DISTINCT order_id) AS avg_qty_perorder
FROM pizza_sales;


-- Problem Statement 6:
-- Analyze the daily order trend by finding the number of orders placed on each day of the week.

SELECT 
    TO_CHAR(order_date, 'Day') AS day,
    COUNT(DISTINCT order_id) AS orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date, 'Day')
ORDER BY day;


-- Problem Statement 7:
-- Analyze the hourly order trend by finding the number of orders placed during each hour of the day.

SELECT 
    DATE_PART('hour', order_time) AS hour,
    COUNT(DISTINCT order_id) AS orders
FROM pizza_sales
GROUP BY DATE_PART('hour', order_time);


-- Problem Statement 8:
-- Calculate the percentage contribution of each pizza category to total revenue in January.

SELECT 
    pizza_category,
    ROUND(
        SUM(total_price) * 100.00 /
        (SELECT SUM(total_price)
         FROM pizza_sales
         WHERE DATE_PART('month', order_date) = 1),2
    ) AS percentage
FROM pizza_sales
WHERE DATE_PART('month', order_date) = 1
GROUP BY pizza_category;


-- Problem Statement 9:
-- Calculate the percentage contribution of each pizza size to total revenue in the first quarter.

SELECT 
    pizza_size,
    ROUND(
        SUM(total_price) * 100.00 /
        (SELECT SUM(total_price)
         FROM pizza_sales
         WHERE DATE_PART('quarter', order_date) = 1),2
    ) AS percentage
FROM pizza_sales
WHERE DATE_PART('quarter', order_date) = 1
GROUP BY pizza_size;


-- Problem Statement 10:
-- Find the total quantity of pizzas sold for each pizza category.

SELECT 
    pizza_category,
    SUM(quantity) AS total_sales
FROM pizza_sales
GROUP BY pizza_category;


-- Problem Statement 11:
-- Identify the top 5 best-selling pizzas based on total quantity sold.

SELECT 
    pizza_name,
    SUM(quantity) AS total_sales
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_sales DESC
LIMIT 5;








