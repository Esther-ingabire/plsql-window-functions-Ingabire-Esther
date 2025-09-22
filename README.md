# Database Development with PL/SQL (INSY 8311)

## Student Information

- **Name:** Ingabire Esther
- **Student ID:** 27202
- **Institution:** AUCA (Adventist University of Central Africa)
- **Course:** Database Development with PL/SQL (INSY 8311)
- **Instructor:** Eric Maniraguha

## Project Overview

This repository contains PL/SQL code and database development exercises completed as part of the Database Development with PL/SQL course. The project demonstrates advanced SQL techniques including window functions, analytical queries, and data analysis patterns.

## Business Scenario

**Business Problem:** Coffee shop chain lacks data-driven insights to identify profitable customers, optimize regional inventory, and target marketing campaigns effectively.

### Business Context
A mid-sized coffee shop chain operating across multiple regions manages customer purchases through its sales department in the food and beverage industry. The company offers a variety of products such as espresso drinks, pastries, and packaged beans, and wants to better understand customer buying behavior across regions and time.

### Data Challenge
Although the company collects daily transaction data, it struggles to identify which products are driving sales in different regions, how customer spending varies over time, and how to segment customers for targeted promotions. Without proper analysis, marketing efforts and inventory planning are based on guesswork rather than insights.

### Expected Outcome
Using PL/SQL window functions, the analysis will identify the top-performing products per region/quarter, track monthly revenue growth trends, measure customer spending patterns by quartiles, and calculate 3-month moving averages for demand forecasting. These insights will support data-driven marketing campaigns, regional product prioritization, and optimized inventory planning.

## Analysis Insights

### 1. Descriptive – What happened?
- **Top Customers by Revenue:** John Doe and Alice King are the highest-spending customers, contributing the largest share of total revenue. Eva Green and Carol White follow, while David Brown spends the least.
- **Sales Trends:** Store 101 consistently records the highest monthly sales, with noticeable peaks in January and March. Store 103 shows only a single transaction, resulting in a lower total.
- **Customer Segmentation:** Customers have been segmented into four quartiles. The top 25% of spenders (Quartile 1) generate nearly half of total revenue, indicating a concentration of spending among a few customers.
- **Month-over-Month Growth:** Some products, like "Blueberry Muffin," experienced a decline in sales (-33.33%), while others remained stable. Overall, growth is uneven across stores and months.

### 2. Diagnostic – Why?
- **Customer Behavior:** The highest spenders may represent loyal or repeat buyers, while low-spending customers may be new or infrequent.
- **Store Performance:** Store 101's high sales are likely due to location, product mix, or promotional campaigns. Store 103 underperforms due to fewer transactions.
- **Product Trends:** Sales decline for some products may be seasonal, influenced by regional preferences or stock availability. Products with steady growth likely meet consistent demand.
- **Quartile Concentration:** Revenue concentration in Quartile 1 suggests a small subset of customers drives business, emphasizing the importance of retaining these top spenders.

### 3. Prescriptive – What next?
- **Customer Strategy:** Launch targeted campaigns for Quartile 1 and 2 customers to increase loyalty and upsell products. Consider loyalty rewards for top spenders.
- **Store Operations:** Investigate underperforming stores (e.g., Store 103) to identify gaps in product availability, marketing, or service. Expand successful strategies from high-performing stores.
- **Product Management:** Promote underperforming products during peak seasons or bundle them with popular items. Monitor declining products for potential discontinuation or repositioning.
- **Trend Monitoring:** Continue using window functions to track cumulative revenue, month-over-month growth, and moving averages to guide timely business decisions.

## Repository Contents

### SQL Files

- `table_create.sql` - Database schema creation for customers, products, and transactions tables
- `data_insertion.sql` - Sample data insertion scripts
- `window_function_queries.sql` - Advanced window function implementations including:
  - Customer ranking by revenue using ROW_NUMBER(), RANK(), DENSE_RANK(), and PERCENT_RANK()
  - Running totals and moving averages for sales trend analysis
  - Month-over-month growth calculations with LAG() and LEAD() functions
  - Customer segmentation using NTILE() and CUME_DIST()
- `scripts.sql` - Additional SQL scripts and queries
- `success_criteria.sql` - Project validation and testing queries

### Documentation

- `ER_Diagram.md` - Entity Relationship Diagram with Mermaid syntax
- `overview.md` - Project overview and documentation

### Screenshots

- Database table structures and query results
- ER Diagram visualization
- Query execution examples

## Key Features Demonstrated

### Window Functions

- **Ranking Functions:** ROW_NUMBER(), RANK(), DENSE_RANK(), PERCENT_RANK()
- **Analytical Functions:** LAG(), LEAD(), NTILE(), CUME_DIST()
- **Aggregate Functions:** SUM(), AVG(), MIN(), MAX() with OVER clause
- **Frame Specifications:** ROWS vs RANGE window frames

### Key Findings

**Customer Insights:**
- Top 25% of customers (Quartile 1) generate nearly half of total revenue
- John Doe and Alice King are highest-spending customers
- Revenue concentration among few customers indicates loyalty program opportunity

**Store Performance:**
- Store 101 consistently outperforms with highest monthly sales
- Store 103 significantly underperforms with minimal transactions
- Clear performance gaps between locations

**Sales Trends:**
- Month-over-month growth varies significantly by product
- Some products like "Blueberry Muffin" declined 33.33%
- 3-month moving averages reveal consistent vs volatile performers

**Segmentation Results:**
- Clear quartile-based customer tiers for targeted marketing
- Cumulative distribution shows spending concentration patterns
- Ranking functions identify VIP customer candidates

### Business Use Cases

- Customer loyalty program identification
- Sales trend analysis and forecasting
- Store performance comparison
- Customer segmentation for targeted marketing

## Database Schema

The project implements a three-table relational database:

### Tables:

- **`customers`** - Customer information (customer_id, name, region, email, join_date)
- **`products`** - Product catalog (product_id, name, category, price)
- **`transactions`** - Sales transactions (transaction_id, customer_id, product_id, store_id, sale_date, quantity, amount)

### Relationships:

- One-to-Many: CUSTOMERS → TRANSACTIONS
- One-to-Many: PRODUCTS → TRANSACTIONS
- Foreign Keys: transactions.customer_id → customers.customer_id, transactions.product_id → products.product_id

## Technical Highlights

- Complex window frame specifications (UNBOUNDED PRECEDING, CURRENT ROW)
- Moving averages for trend smoothing
- Growth percentage calculations with null handling
- Quartile-based customer segmentation

## Learning Objectives Achieved

- Advanced SQL query optimization
- Window function mastery
- Business intelligence reporting
- Data analysis and interpretation
- Performance considerations for analytical queries

## References

- Oracle. _Oracle Database SQL Language Reference_. Oracle Documentation.
- Oracle. _Analytical Functions in SQL_. Oracle Docs.
- Kimball, R., & Ross, M. _The Data Warehouse Toolkit_. Wiley, 2021.
- Loney, K. _Oracle Database 12c SQL_. McGraw-Hill, 2019.
- W3Schools. _SQL Window Functions Tutorial_.
- DataCamp. _SQL Window Functions for Data Analysis_.
- Tableau. _Using Window Functions for Analytics in SQL_.
- Davenport, T., & Harris, J. _Competing on Analytics_. Harvard Business Review Press, 2017.
- Microsoft Docs. _T-SQL Window Functions Reference_.
- Oracle APEX. _Advanced Analytics with Oracle SQL Window Functions_.

## Academic Integrity

All sources were properly cited. Implementations and analysis represent original work.

---

_This project is part of the academic coursework at AUCA under the guidance of Instructor Eric Maniraguha._
