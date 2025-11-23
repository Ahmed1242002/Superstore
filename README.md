# 🛍️ Shopping Performance Dashboard   
This project presents a complete end-to-end data analysis and visualization dashboard for **Shopping Performance**.  
It aims to analyze customers' behavior, sales trends, categories performance, and product insights using Power BI , SQL and  Python.

---
## 📌 **Project Overview**
The goal of this project is to understand:
- What categories and products perform best  
- Which customers generate the most revenue  
- How sales evolve over time  
- Key metrics that describe the shopping activity  
- Trends, patterns, and opportunities for business improvement  

The dashboard provides a clear view of total sales, customer behavior, category performance, and products insights.
## 🔧 **Preprocessing Steps**
Before building the dashboard, several cleaning and preparation steps were applied:

1. Removing duplicates  
2. Cleaning missing values  
3. Checking date formats and converting to datetime  
4. Creating calculated fields such as:
   - **Sales = Price × Quantity**
   - **AOV (Average Order Value)**
   - **Total_Profit**
5. Creating time-based columns:
   - Year  
   - Month  
   - Quarter  
6. Standardizing category and subcategory names  
7. Splitting categories into:
   - Main Category  
   - Sub Category  

--- 
## 📊 **KPIs Included**
The dashboard includes key performance indicators to summarize the business performance:

### 🟢 **1. Total Sales**  
Represents total revenue generated.

### 🔵 **2. Total Orders**  
Number of orders made.

### 🟣 **3. Average Order Value (AOV)**  
Measures average spending per order:  
**AOV = Total Sales ÷ Total Orders**

### 🟠 **4. Total Customers**  
Total number of unique customers.

### 🟡 **5. Total Profit**  
Total profit based on all transactions. 



--- 
# 📈 Dashboard Preview
## Home
![Home Page](/Images/Home.png)  
## Overview 
![Home Page](/Images/Overview.png)
## Profit Deep Dive  
![Home Page](/Images/Profit.png) 
## Customer Insights 
![Home Page](/Images/Customer.png) 

# 🔍 Key Insights Summary

1. Certain categories significantly outperform others, confirming strong product-market fit and high customer interest within specific segments.

2. Seasonal trends are clearly visible, with sales increasing during specific months, indicating predictable cycles that can be leveraged for targeted campaigns.

3. The Average Order Value (AOV) indicates strong purchasing behavior, especially among returning customers.

4. Several products show consistently low performance and limited demand, suggesting they may require promotion, repositioning, or removal.

5. Returning customers contribute a larger share of total sales, highlighting the importance of retention strategies over new customer acquisition alone.

6. Some products are generating negative profit due to excessive discounting, where discounts exceed profit margins.

7. A group of items show extremely low demand over the four-year period, in some cases being ordered only once while still incurring losses.

8. Certain customers receive high discount rates repeatedly, which has a measurable negative impact on overall profitability. 

# 📌 Recommendations to Improve Profitability

1. Discontinue Low-Demand & Negative-Profit Products
Remove or replace products that have very low order frequency and consistently produce negative profit. They add cost with no real return.

2. Optimize Discount Policies
Reduce excessive discounting—especially on low-margin products—ensuring discounts do not exceed product profit margins.

3. Revise Customer Discount Eligibility
Implement stricter discount rules or tier-based structures to prevent repeating large discounts for specific customers who frequently receive them.

4. Promote High-Margin & High-Demand Products
Allocate marketing and promotional efforts toward categories and products that demonstrate strong profitability and sales consistency.

5. Inventory Optimization
Improve demand forecasting to avoid stocking slow-moving items while ensuring adequate supply for high-demand products.

6. Leverage Seasonal Trends
Increase targeted ads and promotional campaigns during high-sales months to maximize revenue.

7. Enhance Customer Retention Programs
Since returning customers spend more, loyalty programs and personalized offers can significantly boost recurring profit.

8. Continuous Product-Level Profit Monitoring
Establish automated monthly reporting to flag:

- Products with negative profit

- Items where discount > margin

- Low-demand slow movers

## 👤 **Author**
**Ahmed Mahmoud**  
Email: Am4120362@gamil.com 
 
