USE logistics_report;
-- Step 1: Identify duplicate Order_IDs
SELECT Order_ID, COUNT(*) AS duplicate_count
FROM Orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Order_ID) AS unique_order_ids
FROM Orders;
-- Step 2: Check for null values in traffic_delay
select Traffic_Delay_Min as delay 
from routes
where Traffic_Delay_Min is null;
-- Zero null values were returned
-- Step 3: Convert all date columns into YYYY-MM-DD format using SQL functions.
describe orders;
SET SQL_SAFE_UPDATES = 0;
update Orders
SET 
    Order_Date = STR_TO_DATE(Order_Date, '%d-%m-%Y'),
    Expected_Delivery_Date = STR_TO_DATE(Expected_Delivery_Date, '%d-%m-%Y'),
    Actual_Delivery_Date = STR_TO_DATE(Actual_Delivery_Date, '%d-%m-%Y');
-- Change column types to DATE
ALTER TABLE Orders
MODIFY Order_Date DATE,
MODIFY Expected_Delivery_Date DATE,
MODIFY Actual_Delivery_Date DATE;
-- checking if the actual delivery date is ever before the order date
SELECT *
FROM Orders
WHERE Actual_Delivery_Date < Order_Date; -- none of the rows were returned so theres no discrepancy in the date order and they are in the correct order



