---------------------------
-- Remove Duplicates
---------------------------

-- FACT TABLE
WITH Fact_CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Order_ID
               ORDER BY Order_Date
           ) AS rn
    FROM Fact_Superstore
)
DELETE FROM Fact_CTE WHERE rn > 1;


-- DIM CUSTOMERS
WITH Dim_Customers_CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Customer_ID
               ORDER BY Customer_Name
           ) AS rn
    FROM Dim_Customers
)
DELETE FROM Dim_Customers_CTE WHERE rn > 1;


-- DIM GEOGRAPHY
WITH Dim_Geography_CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY City, State
               ORDER BY City
           ) AS rn
    FROM Dim_Geography
)
DELETE FROM Dim_Geography_CTE WHERE rn > 1;


-- DIM ORDERS
WITH Dim_Orders_CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Order_ID
               ORDER BY Order_Date
           ) AS rn
    FROM Dim_Orders
)
DELETE FROM Dim_Orders_CTE WHERE rn > 1;


-- DIM PRODUCTS
WITH Dim_Products_CTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Product_ID
               ORDER BY Product_Name
           ) AS rn
    FROM Dim_Products
)
DELETE FROM Dim_Products_CTE WHERE rn > 1;


-- آ NUlls
SELECT *
FROM Fact_Superstore
WHERE Sales IS NOT NULL;

---------------------------
-- KPI Queries
---------------------------

-- Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM Fact_Superstore;

-- Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM Fact_Superstore;

-- Sales by Category
SELECT Category, SUM(Sales) AS Total_Sales
FROM Fact_Superstore
GROUP BY Category;

-- Profit by Sub-Category
SELECT Sub_Category, SUM(Profit) AS Total_Profit
FROM Fact_Superstore
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;

-- Customers receiving high discounts
SELECT Customer_Name, AVG(Discount) AS Avg_Discount
FROM Fact_Superstore
GROUP BY Customer_Name
HAVING AVG(Discount) > 0.30;

-- Low-demand products
SELECT Product_Name,
       COUNT(*) AS Order_Count,
       SUM(Profit) AS Total_Profit
FROM Fact_Superstore
GROUP BY Product_Name
HAVING COUNT(*) <= 2;
