USE sales_project;

-- 1. Count total orders
SELECT COUNT(*) AS total_orders
FROM mainsales2;

-- 2. Count total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 3. Count total products
SELECT COUNT(*) AS total_products
FROM products;

-- 4. Find total sales
SELECT SUM(Total_Sales) AS total_sales
FROM mainsales2;

-- 5. Find total profit
SELECT SUM(Profit) AS total_profit
FROM mainsales2;

-- 6. Find total cost
SELECT SUM(Total_Cost) AS total_cost
FROM mainsales2;

-- 7. Show all orders where profit is negative
SELECT *
FROM mainsales2
WHERE Profit < 0;

-- 8. Count loss orders
SELECT COUNT(*) AS loss_orders
FROM mainsales2
WHERE Profit < 0;

-- 9. Show all orders where Marketing_Cost is greater than 500
SELECT *
FROM mainsales2
WHERE Marketing_Cost > 500;

-- 10. Show all orders where Discount_Percent is greater than 20
SELECT *
FROM mainsales2
WHERE Discount_Percent > 20;

-- 11. Show all returned orders
SELECT *
FROM mainsales2
WHERE Order_Status = 'Returned';

-- 12. Show all COD orders
SELECT *
FROM mainsales2
WHERE Payment_Mode = 'COD';

-- 13. Show all online sales
SELECT *
FROM mainsales2
WHERE Sales_Channel = 'Online';

-- 14. Show orders from West region
SELECT *
FROM mainsales2
WHERE Region = 'West';

-- 15. Show orders where customer rating is less than 3
SELECT *
FROM mainsales2
WHERE Customer_Rating < 3;

-- 16. Show orders where return reason is not empty
SELECT *
FROM mainsales2
WHERE Return_Reason IS NOT NULL
  AND Return_Reason <> '';

-- 17. Total sales by region
SELECT 
    Region,
    SUM(Total_Sales) AS total_sales
FROM mainsales2
GROUP BY Region;

-- 18. Total profit by region
SELECT 
    Region,
    SUM(Profit) AS total_profit
FROM mainsales2
GROUP BY Region;

-- 19. Total sales by state
SELECT 
    State,
    SUM(Total_Sales) AS total_sales
FROM mainsales2
GROUP BY State;

-- 20. Total profit by city
SELECT 
    City,
    SUM(Profit) AS total_profit
FROM mainsales2
GROUP BY City;

-- 21. Total quantity sold by product
SELECT 
    Product_ID,
    SUM(Quantity) AS total_quantity
FROM mainsales2
GROUP BY Product_ID;

-- 22. Total orders by payment mode
SELECT 
    Payment_Mode,
    COUNT(Order_ID) AS total_orders
FROM mainsales2
GROUP BY Payment_Mode;

-- 23. Total orders by sales channel
SELECT 
    Sales_Channel,
    COUNT(Order_ID) AS total_orders
FROM mainsales2
GROUP BY Sales_Channel;

-- 24. Total orders by order status
SELECT 
    Order_Status,
    COUNT(Order_ID) AS total_orders
FROM mainsales2
GROUP BY Order_Status;

-- 25. Average customer rating by region
SELECT 
    Region,
    AVG(Customer_Rating) AS avg_rating
FROM mainsales2
GROUP BY Region;
-- 26. Show order details with customer name
SELECT 
    c.Customer_Name,
    ms.Order_ID,
    ms.Order_Date,
    ms.Customer_ID,
    ms.Product_ID,
    ms.Quantity,
    ms.Total_Sales,
    ms.Profit,
    ms.Order_Status
FROM mainsales2 ms
JOIN customers c
    ON c.Customer_ID = ms.Customer_ID;

-- 27. Show order details with product name
SELECT 
    p.Product_Name,
    ms.Order_ID,
    ms.Order_Date,
    ms.Customer_ID,
    ms.Product_ID,
    ms.Quantity,
    ms.Total_Sales,
    ms.Profit,
    ms.Order_Status
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID;

-- 28. Show order details with customer name and product name
SELECT 
    c.Customer_Name,
    p.Product_Name,
    ms.Order_ID,
    ms.Order_Date,
    ms.Customer_ID,
    ms.Product_ID,
    ms.Quantity,
    ms.Total_Sales,
    ms.Profit,
    ms.Order_Status
FROM mainsales2 ms
LEFT JOIN products p
    ON p.Product_ID = ms.Product_ID
LEFT JOIN customers c
    ON c.Customer_ID = ms.Customer_ID;

-- 29. Total sales by customer
SELECT 
    c.Customer_Name,
    SUM(ms.Total_Sales) AS total_sales
FROM mainsales2 ms
JOIN customers c
    ON c.Customer_ID = ms.Customer_ID
GROUP BY c.Customer_Name;

-- 30. Total profit by product
SELECT 
    p.Product_Name,
    SUM(ms.Profit) AS total_profit
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID
GROUP BY p.Product_Name;

-- 31. Total sales by product category
SELECT 
    p.Product_Category,
    SUM(ms.Total_Sales) AS total_sales
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID
GROUP BY p.Product_Category;

-- 32. Total profit by product category
SELECT 
    p.Product_Category,
    SUM(ms.Profit) AS total_profit
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID
GROUP BY p.Product_Category;

-- 33. Top 3 customers by total purchase
SELECT 
    c.Customer_Name,
    SUM(ms.Total_Sales) AS total_purchase
FROM mainsales2 ms
JOIN customers c
    ON c.Customer_ID = ms.Customer_ID
GROUP BY c.Customer_Name
ORDER BY total_purchase DESC
LIMIT 3;

-- 34. Products that generated highest profit
SELECT 
    p.Product_Name,
    SUM(ms.Profit) AS total_profit
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID
GROUP BY p.Product_Name
ORDER BY total_profit DESC;

#_window functon ______________________________________________________________________________________
-- 35. Rank all customers by total revenue
SELECT 
    c.Customer_Name,
    SUM(ms.Total_Sales) AS total_sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(ms.Total_Sales) DESC
    ) AS ranking
FROM mainsales2 ms
JOIN customers c
    ON c.Customer_ID = ms.Customer_ID
GROUP BY c.Customer_Name;

-- 36. Month-wise total sales and profit trend
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m') AS month,
    SUM(Total_Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM mainsales2
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY month;

-- 37. Rank products by total quantity sold
SELECT 
    p.Product_Name,
    SUM(ms.Quantity) AS total_quantity,
    DENSE_RANK() OVER (
        ORDER BY SUM(ms.Quantity) DESC
    ) AS ranking
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID
GROUP BY p.Product_Name;

-- 38. Rank customers by total sales within each region
SELECT 
    c.Customer_Name,
    ms.Region,
    SUM(ms.Total_Sales) AS total_sales,
    RANK() OVER (
        PARTITION BY ms.Region
        ORDER BY SUM(ms.Total_Sales) DESC
    ) AS ranking
FROM mainsales2 ms
JOIN customers c
    ON c.Customer_ID = ms.Customer_ID
GROUP BY c.Customer_Name, ms.Region;

-- 39. Rank products by total profit within each product category
SELECT 
    p.Product_Name,
    p.Product_Category,
    SUM(ms.Profit) AS total_profit,
    DENSE_RANK() OVER (
        PARTITION BY p.Product_Category
        ORDER BY SUM(ms.Profit) DESC
    ) AS ranking
FROM mainsales2 ms
JOIN products p
    ON p.Product_ID = ms.Product_ID
GROUP BY p.Product_Name, p.Product_Category;