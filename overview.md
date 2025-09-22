### **STEP 1;**

### **Business Context**

A mid-sized coffee shop chain operating across multiple regions manages customer purchases through its sales department in the food and beverage industry. The company offers a variety of products such as espresso drinks, pastries, and packaged beans, and wants to better understand customer buying behavior across regions and time.

### **Data Challenge**

Although the company collects daily transaction data, it struggles to identify which products are driving sales in different regions, how customer spending varies over time, and how to segment customers for targeted promotions. Without proper analysis, marketing efforts and inventory planning are based on guesswork rather than insights.

### **Expected Outcome**

Using PL/SQL window functions, the analysis will identify the **top-performing products per region/quarter** , track **monthly revenue growth trends** , measure **customer spending patterns by quartiles** , and calculate **3-month moving averages for demand forecasting** . These insights will support data-driven marketing campaigns, regional product prioritization, and optimized inventory planning.

### **STEP 6;**

**1. Descriptive – What happened?**

- **Top Customers by Revenue:** John Doe and Alice King are the highest-spending customers, contributing the largest share of total revenue. Eva Green and Carol White follow, while David Brown spends the least.
- **Sales Trends:** Store 101 consistently records the highest monthly sales, with noticeable peaks in January and March. Store 103 shows only a single transaction, resulting in a lower total.
- **Customer Segmentation:** Customers have been segmented into four quartiles. The top 25% of spenders (Quartile 1) generate nearly half of total revenue, indicating a concentration of spending among a few customers.
- **Month-over-Month Growth:** Some products, like “Blueberry Muffin,” experienced a decline in sales (-33.33%), while others remained stable. Overall, growth is uneven across stores and months.
- **Moving Average:** The 3-month moving average smooths short-term fluctuations, highlighting consistent performers like “Coffee Beans” and “Latte.”

---

**2. Diagnostic – Why?**

- **Customer Behavior:** The highest spenders may represent loyal or repeat buyers, while low-spending customers may be new or infrequent.
- **Store Performance:** Store 101’s high sales are likely due to location, product mix, or promotional campaigns. Store 103 underperforms due to fewer transactions.
- **Product Trends:** Sales decline for some products may be seasonal, influenced by regional preferences or stock availability. Products with steady growth likely meet consistent demand.
- **Quartile Concentration:** Revenue concentration in Quartile 1 suggests a small subset of customers drives business, emphasizing the importance of retaining these top spenders.

---

**3. Prescriptive – What next?**

- **Customer Strategy:** Launch targeted campaigns for Quartile 1 and 2 customers to increase loyalty and upsell products. Consider loyalty rewards for top spenders.
- **Store Operations:** Investigate underperforming stores (e.g., Store 103) to identify gaps in product availability, marketing, or service. Expand successful strategies from high-performing stores.
- **Product Management:** Promote underperforming products during peak seasons or bundle them with popular items. Monitor declining products for potential discontinuation or repositioning.
- **Trend Monitoring:** Continue using window functions to track cumulative revenue, month-over-month growth, and moving averages to guide timely business decisions.

### **STEP7;**

References

- Oracle. _Oracle Database SQL Language Reference_ . Oracle Documentation.
- Oracle. _Analytical Functions in SQL_ . Oracle Docs.
- Kimball, R., & Ross, M. _The Data Warehouse Toolkit_ . Wiley, 2021.
- Loney, K. _Oracle Database 12c SQL_ . McGraw-Hill, 2019.
- W3Schools. _SQL Window Functions Tutorial_ .
- DataCamp. _SQL Window Functions for Data Analysis_ .
- Tableau. _Using Window Functions for Analytics in SQL_ .
- Davenport, T., & Harris, J. _Competing on Analytics_ . Harvard Business Review Press, 2017.
- Microsoft Docs. _T-SQL Window Functions Reference_ .
- Oracle APEX. _Advanced Analytics with Oracle SQL Window Functions_ .
