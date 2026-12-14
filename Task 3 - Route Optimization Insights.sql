use logistics_report;
--  For each route, calculate:  
-- ○ Average delivery time (in days).  
-- ○ Average traffic delay. 
-- ○ Distance-to-time efficiency ratio: Distance_KM / Average_Travel_Time_Min.
select o.Route_ID,avg(datediff(o.Actual_Delivery_Date,o.Order_Date)) as avg_delivery_time, avg(r.Traffic_Delay_Min) as delayed_delivery, AVG(r.Distance_KM / r.Average_Travel_Time_Min) AS efficiency_ratio
FROM Orders o
JOIN Routes r ON o.Route_ID = r.Route_ID
GROUP BY o.Route_ID;
--  Identify 3 routes with the worst efficiency ratio.
SELECT 
    Orders.Route_ID,
    AVG(Routes.Distance_KM / Routes.Average_Travel_Time_Min) AS efficiency_ratio
FROM Orders
JOIN Routes 
ON Orders.Route_ID = Routes.Route_ID
GROUP BY Orders.Route_ID
ORDER BY efficiency_ratio ASC
LIMIT 3;
--  Find routes with >20% delayed shipments.
SELECT 
    Route_ID,
    AVG(Actual_Delivery_Date > Expected_Delivery_Date) * 100 AS delay_percentage
FROM Orders
GROUP BY Route_ID
HAVING delay_percentage > 20
order by delay_percentage desc;
-- Recommend potential routes for optimization.
-- The routes at the top: R015, R017, R020 and R007 are the routes with highest need for optimization