# Food Delivery Operations & Sales Analysis (Python & MySQL)

## Project Overview
An end-to-end data cleaning and exploratory analysis project on **15,250+ food delivery orders** using **Python (Pandas)** and **MySQL**. The objective was to clean messy operational logs, handle delivery time outliers, and analyze city-wise sales, order completion rates, and restaurant performance.

---

## Tech Stack
* **Data Cleaning & Outlier Detection:** Python (Pandas)
* **Database & Business Queries:** MySQL (GROUP BY, Aggregations, CASE)

---

## Step 1: Data Cleaning & Preprocessing (Python)
* **Duplicate Removal:** Removed **250 duplicate order records**, leaving **15,000 unique orders**.
* **Text Standardization:** Cleaned inconsistent city names (extra spaces and mixed casing) across **Indore, Bhopal, Pune, Mumbai, and Delhi**.
* **Type Conversion:** Stripped ' mins' text suffixes from 'Delivery_Time_Mins' and converted the column to numeric format.
* **Missing Value Imputation:** Filled missing values in 'Delivery_Time_Mins' and 'Customer_Rating' using the median.
* **IQR Outlier Removal:** Detected and removed extreme delivery delay outliers (240 mins) using the Interquartile Range (IQR) method, resulting in **14,999 valid orders**.

---

## Step 2: Key Business Insights (Verified via MySQL)
* **Order Completion Rate:** **87.97%** of orders were successfully delivered, while **12.03%** were cancelled.
* **Top Revenue Cities:** **Delhi (2,025,037.52)** led overall sales, followed closely by **Bhopal (1,998,937.98)** and **Mumbai (1,993,561.72)**.
* **Operational Efficiency:** Analyzed delivery times across time slots and tracked top-performing restaurants by order volume and customer rating.

---

## Repository Files
* Food_Delivery_Data15k.ipynb — Jupyter Notebook for data cleaning and IQR outlier detection.
* Queries.sql — MySQL queries for business metrics.
* Food_Delivery_Dirty_15k.csv — Raw dataset.
* Food_Delivery_Cleaned_15k.csv — Final cleaned dataset (14,999 rows).
