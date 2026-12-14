--  For each order, list the last checkpoint and time.
use logistics_report;
SELECT 
    Order_ID,
    MAX(Checkpoint_Time) AS last_checkpoint_time
FROM shipmenttrackingtable
GROUP BY Order_ID;
-- Find the most common delay reasons (excluding None).
SELECT 
    Delay_Reason,
    COUNT(*) AS frequency
FROM shipmenttrackingtable
WHERE Delay_Reason IS NOT NULL
AND Delay_Reason <> 'None'
GROUP BY Delay_Reason
ORDER BY frequency DESC;
--  Identify orders with >2 delayed checkpoints
SELECT 
    Order_ID,
    COUNT(*) AS delayed_checkpoints
FROM shipmenttrackingtable
WHERE Delay_Reason IS NOT NULL
AND Delay_Reason <> 'None'
GROUP BY Order_ID
HAVING delayed_checkpoints > 2
order by delayed_checkpoints desc;