use logistics_report;
-- Calculate delivery delay (in days) for each order 
SELECT 
    Order_ID,
    Order_Date,
    Actual_Delivery_Date,
    DATEDIFF(Actual_Delivery_Date, Order_Date) AS Delivery_Delay_Days
FROM Orders;
ALTER TABLE Orders
ADD COLUMN Delivery_Delay_Days INT;
UPDATE Orders
SET Delivery_Delay_Days = DATEDIFF(Actual_Delivery_Date, Order_Date);
-- Find Top 10 delayed routes based on average delay days.
SELECT 
    Route_ID,
    AVG(Delivery_Delay_Days) AS avg_delay_days
FROM Orders
GROUP BY Route_ID
ORDER BY avg_delay_days DESC
LIMIT 10;
--  Use window functions to rank all orders by delay within each warehouse. 
SELECT 
    Order_ID,
    Warehouse_ID,
    Delivery_Delay_Days,
    RANK() OVER (
        PARTITION BY Warehouse_ID 
        ORDER BY Delivery_Delay_Days DESC
    ) AS delay_rank
FROM Orders;
