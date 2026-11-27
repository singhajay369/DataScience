create database project; 

-- TASK 1.1 --
SELECT * FROM orders;
DELETE t1
FROM orders t1
JOIN orders t2
ON t1.Order_ID = t2.Order_ID
AND t1.Customer_ID > t2.Customer_ID;
select * from orders;

-- TASK 1.2 --
UPDATE Routes r
JOIN (SELECT Route_ID, AVG(Traffic_Delay_Min) AS avg_delay
FROM Routes
WHERE Traffic_Delay_Min IS NOT NULL
GROUP BY Route_ID) t ON r.Route_ID = t.Route_ID
SET r.Traffic_Delay_Min = t.avg_delay
WHERE r.Traffic_Delay_Min IS NULL; 

-- task 1.3 -- 
ALTER TABLE Orders 
MODIFY Order_Date DATE,
MODIFY Expected_Delivery_Date DATE,
MODIFY Actual_Delivery_Date DATE; 

-- TASK 1.4 --
SELECT Order_ID, Order_Date, Actual_Delivery_Date
FROM Orders WHERE Actual_Delivery_Date < Order_Date; 

-- TASK 2.1 --
SELECT Order_ID, DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS Delay_Days FROM Orders;

-- TASK 2.2 --
SELECT o.Route_ID, AVG(DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date)) AS Avg_Delay_Days FROM Orders o
GROUP BY o.Route_ID ORDER BY Avg_Delay_Days DESC LIMIT 10;

-- TASK 2.3 --
SELECT Order_ID, Warehouse_ID, DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS Delay_Days,
RANK() OVER (PARTITION BY Warehouse_ID ORDER BY DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) DESC) AS Delay_Rank FROM Orders;

-- TASK 3.1 --
SELECT o.Route_ID,
AVG(DATEDIFF(o.Actual_Delivery_Date, o.Order_Date)) AS Avg_Delivery_Days,
AVG(r.Traffic_Delay_Min) AS Avg_Traffic_Delay,
(r.Distance_KM / r.Average_Travel_Time_Min) AS Efficiency_Ratio
FROM Orders o
JOIN Routes r ON o.Route_ID = r.Route_ID
GROUP BY o.Route_ID, r.Distance_KM, r.Average_Travel_Time_Min;

-- TASK 3.2 --
SELECT Route_ID, (Distance_KM / Average_Travel_Time_Min) AS Efficiency_Ratio
FROM Routes ORDER BY Efficiency_Ratio ASC LIMIT 3;

-- TASK 3.3 --
SELECT Route_ID, SUM(CASE WHEN Delivery_Status = 'Delayed' THEN 1 ELSE 0 END)*100.0 / COUNT(*) AS Delayed_Percentage
FROM Orders GROUP BY Route_ID HAVING Delayed_Percentage > 20;

-- TASK 3.4 --
SELECT o.Route_ID, SUM(CASE WHEN o.Delivery_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS Delayed_Percentage,
(r.Distance_KM / r.Average_Travel_Time_Min) AS Efficiency_Ratio FROM Orders o
JOIN Routes r ON o.Route_ID = r.Route_ID GROUP BY o.Route_ID, r.Distance_KM, r.Average_Travel_Time_Min
HAVING Delayed_Percentage > 20 OR Efficiency_Ratio < 0.5;

-- TASK 4.1 --
SELECT Warehouse_ID, AVG(Processing_Time_Min) AS Avg_Processing
FROM Warehouses GROUP BY Warehouse_ID
ORDER BY Avg_Processing DESC LIMIT 3;

-- TASK 4.2 --
SELECT o.Warehouse_ID, COUNT(*) AS Total_Shipments,
SUM(CASE WHEN o.Delivery_Status = 'Delayed' THEN 1 ELSE 0 END) AS Delayed_Shipments
FROM Orders o GROUP BY o.Warehouse_ID;

-- TASK 4.3 --
WITH avg_proc AS (SELECT AVG(Processing_Time_Min) AS Global_Avg
FROM Warehouses) SELECT w.Warehouse_ID, w.Processing_Time_Min
FROM Warehouses w, avg_proc a
WHERE w.Processing_Time_Min > a.Global_Avg;

-- TASK 4.4 --
SELECT o.Warehouse_ID, SUM(CASE WHEN Delivery_Status = 'On Time' THEN 1 ELSE 0 END)*100.0 / COUNT(*) AS OnTime_Percentage,
  RANK() OVER (ORDER BY SUM(CASE WHEN Delivery_Status = 'On Time' THEN 1 ELSE 0 END)*1.0/COUNT(*) DESC) AS Rank_OnTime
FROM Orders o GROUP BY o.Warehouse_ID;

-- TASK 5.1 --
SELECT Route_ID, Agent_ID, On_Time_Percentage,
RANK() OVER(PARTITION BY Route_ID ORDER BY On_Time_Percentage DESC) AS Agent_Rank FROM deliveryagents;

-- TASK 5.2 --
SELECT Agent_ID, Route_ID, On_Time_Percentage
FROM deliveryagents WHERE On_Time_Percentage < 80;

-- TASK 5.3 --
SELECT (SELECT AVG(Avg_Speed_KM_HR) FROM (SELECT Avg_Speed_KM_HR FROM deliveryagents ORDER BY On_Time_Percentage DESC LIMIT 5) t1) AS Top5_Avg_Speed,
(SELECT AVG(Avg_Speed_KM_HR) FROM (SELECT Avg_Speed_KM_HR FROM deliveryagents ORDER BY On_Time_Percentage ASC LIMIT 5) t2) AS Bottom5_Avg_Speed;

-- TASK 6.1 --
SELECT Order_ID,
max(Checkpoint) AS Last_Checkpoint,
MAX(Checkpoint_Time) AS Last_Checkpoint_Time
FROM shipmenttracking
GROUP BY Order_ID;

-- TASK 6.2 --
SELECT Delay_Reason, COUNT(*) AS Occurrences FROM shipmenttracking
WHERE Delay_Reason <> 'None' GROUP BY Delay_Reason ORDER BY Occurrences DESC;

-- TASK 6.3 --
SELECT Order_ID, COUNT(*) AS Delayed_Checkpoints FROM shipmenttracking
WHERE Delay_Reason <> 'None'GROUP BY Order_ID HAVING COUNT(*) > 2;

-- TASK 7.1 --
SELECT r.Start_Location, AVG(DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date)) AS Avg_Delay
FROM Orders o JOIN Routes r ON o.Route_ID = r.Route_ID GROUP BY r.Start_Location;

-- TASK 7.2 --
SELECT (SUM(CASE WHEN Delivery_Status = 'On Time' THEN 1 ELSE 0 END)*100.0 / COUNT(*)) AS OnTime_delivery_Percentage FROM Orders;

-- TASK 7.3 --
SELECT Route_ID, AVG(Traffic_Delay_Min) AS Avg_Traffic_Delay
FROM Routes GROUP BY Route_ID;




























































































































