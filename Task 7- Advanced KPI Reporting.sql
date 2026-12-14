use logistics_report;
-- Average Delivery Delay per Region (Start_Location).
SELECT 
    Routes.Start_Location,
    AVG(DATEDIFF(Orders.Actual_Delivery_Date, Orders.Order_Date)) AS avg_delay_days
FROM Orders
JOIN Routes
ON Orders.Route_ID = Routes.Route_ID
GROUP BY Routes.Start_Location;
-- On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) * 100.
SELECT
    AVG(Actual_Delivery_Date <= Expected_Delivery_Date) * 100 AS on_time_percentage
FROM Orders;
-- Average Traffic Delay per Route.
SELECT 
    Route_ID,
    AVG(Traffic_Delay_Min) AS avg_traffic_delay
FROM Routes
GROUP BY Route_ID
order by avg_traffic_delay;
