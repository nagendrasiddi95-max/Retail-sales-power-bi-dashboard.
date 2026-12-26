
USE retail_analytics;

SHOW TABLES;

SELECT COUNT(*) AS Total_Orders,
       COUNT(DISTINCT Customer_ID) AS Total_Customers,
       COUNT(DISTINCT Store_ID) AS Total_Stores
FROM orders;

SELECT Order_Status, COUNT(*) AS Total_Orders
FROM orders
GROUP BY Order_Status
ORDER BY Total_Orders DESC;

SELECT Sales_Channel, COUNT(*) AS Total_Orders
FROM orders
GROUP BY Sales_Channel
ORDER BY Total_Orders DESC;

SELECT
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Quantity * Unit_Price), 2) AS Gross_Revenue,
    ROUND(SUM(Quantity * Unit_Price * (1 - Discount_Percentage / 100)), 2) AS Net_Revenue,
    ROUND(AVG(Unit_Price), 2) AS Average_Unit_Price
FROM order_items;

SELECT
    DATE_FORMAT(o.Order_Date, '%Y-%m') AS Sales_Month,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Revenue
FROM orders o
JOIN order_items oi ON o.Order_ID = oi.Order_ID
GROUP BY Sales_Month
ORDER BY Sales_Month;

SELECT
    o.Sales_Channel,
    COUNT(DISTINCT o.Order_ID) AS Total_Orders,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Total_Revenue
FROM orders o
JOIN order_items oi ON o.Order_ID = oi.Order_ID
GROUP BY o.Sales_Channel
ORDER BY Total_Revenue DESC;

SELECT
    o.Store_ID,
    COUNT(DISTINCT o.Order_ID) AS Total_Orders,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Total_Revenue
FROM orders o
JOIN order_items oi ON o.Order_ID = oi.Order_ID
GROUP BY o.Store_ID
ORDER BY Total_Revenue DESC;

SELECT
    p.Product_ID,
    COUNT(DISTINCT oi.Order_ID) AS Total_Orders,
    SUM(oi.Quantity) AS Total_Quantity,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Total_Revenue
FROM order_items oi
JOIN products p ON oi.Product_ID = p.Product_ID
GROUP BY p.Product_ID
ORDER BY Total_Revenue DESC
LIMIT 10;

SELECT
    o.Customer_ID,
    COUNT(DISTINCT o.Order_ID) AS Total_Orders,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Total_Revenue
FROM orders o
JOIN order_items oi ON o.Order_ID = oi.Order_ID
GROUP BY o.Customer_ID
ORDER BY Total_Revenue DESC
LIMIT 10;

SELECT
    Return_Reason,
    COUNT(*) AS Total_Returns,
    SUM(Returned_Quantity) AS Total_Quantity_Returned
FROM returns
GROUP BY Return_Reason
ORDER BY Total_Returns DESC;

SELECT
    (SELECT SUM(Quantity) FROM order_items) AS Total_Units_Sold,
    (SELECT SUM(Returned_Quantity) FROM returns) AS Total_Units_Returned,
    ROUND(
        (SELECT SUM(Returned_Quantity) FROM returns) * 100.0 /
        (SELECT SUM(Quantity) FROM order_items), 2
    ) AS Return_Rate_Percentage;

SELECT
    Order_Status,
    COUNT(*) AS Total_Orders,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2) AS Percentage
FROM orders
GROUP BY Order_Status
ORDER BY Total_Orders DESC;

SELECT
    Payment_Method,
    COUNT(*) AS Total_Orders,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2) AS Order_Percentage
FROM orders
GROUP BY Payment_Method
ORDER BY Total_Orders DESC;

SELECT
    o.Payment_Method,
    COUNT(DISTINCT o.Order_ID) AS Total_Orders,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Total_Revenue
FROM orders o
JOIN order_items oi ON o.Order_ID = oi.Order_ID
GROUP BY o.Payment_Method
ORDER BY Total_Revenue DESC;

SELECT
    p.Category,
    SUM(oi.Quantity) AS Total_Quantity,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Total_Revenue
FROM order_items oi
JOIN products p ON oi.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Total_Revenue DESC;

SELECT
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Net_Revenue,
    ROUND(SUM(oi.Quantity * p.Unit_Cost), 2) AS Total_Cost,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)) - SUM(oi.Quantity * p.Unit_Cost), 2) AS Estimated_Profit,
    ROUND(
        (SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)) - SUM(oi.Quantity * p.Unit_Cost))
        * 100 / SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2
    ) AS Profit_Margin_Percentage
FROM order_items oi
JOIN products p ON oi.Product_ID = p.Product_ID;

SELECT
    p.Category,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)), 2) AS Revenue,
    ROUND(SUM(oi.Quantity * p.Unit_Cost), 2) AS Cost,
    ROUND(SUM(oi.Quantity * oi.Unit_Price * (1 - oi.Discount_Percentage / 100)) - SUM(oi.Quantity * p.Unit_Cost), 2) AS Profit
FROM order_items oi
JOIN products p ON oi.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Profit DESC;
