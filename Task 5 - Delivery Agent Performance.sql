--  Rank agents (per route) by on-time delivery percentage  
use logistics_report;
SELECT 
    Agent_ID,
    Route_ID,
    On_Time_Percentage,
    RANK() OVER (
        PARTITION BY Route_ID
        ORDER BY On_Time_Percentage DESC
    ) AS agent_rank
FROM DeliveryAgents;
-- Find agents with on-time % < 80%.
SELECT 
    Agent_ID,
    On_Time_Percentage
FROM DeliveryAgents
WHERE On_Time_Percentage < 80
order by On_Time_Percentage desc;
--  Compare average speed of top 5 vs bottom 5 agents using subqueries. 
-- top 5 speed
SELECT AVG(Avg_Speed_KM_HR) AS avg_speed_top_5
FROM (
    SELECT Avg_Speed_KM_HR
    FROM DeliveryAgents
    ORDER BY On_Time_Percentage DESC
    LIMIT 5
) AS top_agents;
-- top 5 bottom
SELECT AVG(Avg_Speed_KM_HR) AS avg_speed_bottom_5
FROM (
    SELECT Avg_Speed_KM_HR
    FROM DeliveryAgents
    ORDER BY On_Time_Percentage ASC
    LIMIT 5
) AS bottom_agents;
