CREATE DATABASE IF NOT EXISTS food_delivery_db;
USE food_delivery_db;

-- 1. Total Orders, Total Sales & Average Delivery Time
SELECT 
    COUNT(Order_ID) AS total_orders,
    ROUND(SUM(Order_Value), 2) AS total_sales,
    ROUND(AVG(Delivery_Time_Mins), 1) AS avg_delivery_mins,
    ROUND(AVG(Customer_Rating), 2) AS avg_rating
FROM food_delivery_cleaned;

-- 2. City-wise Sales & Order Count
SELECT 
    City,
    COUNT(Order_ID) AS total_orders,
    ROUND(SUM(Order_Value), 2) AS city_sales
FROM food_delivery_cleaned
GROUP BY City
ORDER BY city_sales DESC;

-- 3. Order Status Breakdown (Delivered vs Cancelled %)
SELECT 
    Order_Status,
    COUNT(Order_ID) AS order_count,
    ROUND(COUNT(Order_ID) * 100.0 / (SELECT COUNT(*) FROM food_delivery_cleaned), 2) AS status_pct
FROM food_delivery_cleaned
GROUP BY Order_Status;

-- 4. Top Performing Restaurants by Rating & Revenue
SELECT 
    Restaurant_Name,
    COUNT(Order_ID) AS total_orders,
    ROUND(SUM(Order_Value), 2) AS total_revenue,
    ROUND(AVG(Customer_Rating), 2) AS avg_rating
FROM food_delivery_cleaned
GROUP BY Restaurant_Name
ORDER BY total_revenue DESC;