use logistics_report;
--  Find the top 3 warehouses with the highest average processing time.
select Warehouse_ID,Processing_Time_Min from warehouses
ORDER BY Processing_Time_Min DESC
limit 3;
-- W010,W009 AND W007 are the slowest warehouses with processing times
-- Calculate total vs. delayed shipments for each warehouse.
SELECT 
    Warehouse_ID,
    COUNT(*) AS total_shipments,
    SUM(Actual_Delivery_Date > Expected_Delivery_Date) AS delayed_shipments
FROM Orders
GROUP BY Warehouse_ID;
-- Use CTEs to find bottleneck warehouses where processing time > global average.
WITH avg_time AS (
    SELECT AVG(Processing_Time_Min) AS avg_processing_time
    FROM Warehouses
)
SELECT 
    Warehouse_ID,
    Processing_Time_Min
FROM Warehouses, avg_time
WHERE Processing_Time_Min > avg_processing_time;
-- warehouse with more processing time than the global CTEs are 001,007,008
-- Rank warehouses based on on-time delivery percentage.  
SELECT 
    Warehouse_ID,
    AVG(Actual_Delivery_Date <= Expected_Delivery_Date) * 100 AS on_time_percentage,
    RANK() OVER (
        ORDER BY AVG(Actual_Delivery_Date <= Expected_Delivery_Date) DESC
    ) AS warehouse_rank
FROM Orders
GROUP BY Warehouse_ID;
-- 008, 006, 002 and 004 are the warehouses with the highest reliability

