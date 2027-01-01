create database telecom_project;
use telecom_project;
show databases;

show tables;


select 'daily_performance' AS table_name,COUNT(*) AS total_rows from daily_performance
UNION ALL
SELECT 'alarm_log', COUNT(*) from alarm_log
union all
select 'site_master' ,count(*) from site_master
union all
select 'data_dictionary' ,count(*) from data_dictionary;


DESCRIBE daily_performance;
DESCRIBE alarm_log;
DESCRIBE site_master;
DESCRIBE data_dictionary;



-- ques1 Which regions have lower network availability and higher downtime?

SELECT
    Region,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    SUM(Alarm_Count) AS Total_Alarms
FROM daily_performance
GROUP BY Region
ORDER BY Avg_Availability_Pct ASC;


-- ques2 Which network sites have the lowest availability and highest downtime?”

SELECT
    Site_ID,
    Region,
    City,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    SUM(Alarm_Count) AS Total_Alarms
FROM daily_performance
GROUP BY Site_ID, Region,City
ORDER BY Avg_Availability_Pct ASC,
         Avg_Downtime_Min DESC
LIMIT 10;

-- Which alarm types and root causes are most common at network sites with poor performance?”


-- a) Which alarm types occur most frequently in the network
SELECT
    Alarm_Type,
    COUNT(*) AS Total_Alarms
FROM alarm_log
GROUP BY Alarm_Type
ORDER BY Total_Alarms DESC
LIMIT 10;

-- b) What are the most common root causes of network alarms?”
SELECT
    Root_Cause,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Root_Cause IS NOT NULL
  AND TRIM(Root_Cause) <> ''
GROUP BY Root_Cause
ORDER BY Total_Alarms DESC
LIMIT 10;

-- c) Which severity level has the highest number of alarms?”
SELECT
    Severity,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Severity IS NOT NULL
  AND TRIM(Severity) <> ''
GROUP BY Severity
ORDER BY Total_Alarms DESC;

-- d) How many alarms are still unresolved, and what is their status?”

SELECT
    Status,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Status IS NOT NULL
  AND TRIM(Status) <> ''
GROUP BY Status
ORDER BY Total_Alarms DESC;

-- Which alarm types take the longest time to resolve?”

SELECT
    Resolution_Time_Hours
FROM alarm_log
WHERE Resolution_Time_Hours IS NOT NULL
  AND TRIM(Resolution_Time_Hours) <> ''
LIMIT 10;

SELECT
    Alarm_Type,
    COUNT(*) AS Total_Resolved_Alarms,
    ROUND(
        AVG(CAST(Resolution_Time_Hours AS DECIMAL(10,2))),
        2
    ) AS Avg_Resolution_Hours
FROM alarm_log
WHERE Status = 'Resolved'
  AND Resolution_Time_Hours IS NOT NULL
  AND TRIM(Resolution_Time_Hours) <> ''
  AND TRIM(Resolution_Time_Hours) REGEXP '^[0-9]+([.][0-9]+)?$'
GROUP BY Alarm_Type
ORDER BY Avg_Resolution_Hours DESC
LIMIT 10;

-- Q8(a): Which assigned teams handle the most alarms?

SELECT
    Assigned_Team,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Assigned_Team IS NOT NULL
  AND TRIM(Assigned_Team) <> ''
GROUP BY Assigned_Team
ORDER BY Total_Alarms DESC;

-- Q8(b): Which teams take the longest average time to resolve alarms?

SELECT
    Assigned_Team,
    COUNT(*) AS Total_Resolved_Alarms,
    ROUND(
        AVG(CAST(Resolution_Time_Hours AS DECIMAL(10,2))),
        2
    ) AS Avg_Resolution_Hours
FROM alarm_log
WHERE Status = 'Resolved'
  AND Assigned_Team IS NOT NULL
  AND TRIM(Assigned_Team) <> ''
  AND Resolution_Time_Hours IS NOT NULL
  AND TRIM(Resolution_Time_Hours) <> ''
  AND TRIM(Resolution_Time_Hours) REGEXP '^[0-9]+([.][0-9]+)?$'
GROUP BY Assigned_Team
ORDER BY Avg_Resolution_Hours DESC;

-- Q9(a): Which dates have the lowest network availability?
SELECT
    Date,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    SUM(Alarm_Count) AS Total_Alarms
FROM daily_performance
GROUP BY Date
ORDER BY Avg_Availability_Pct ASC
LIMIT 10;

-- On which dates were the highest numbers of network alarms recorded?
SELECT
    Date,
    SUM(Alarm_Count) AS Total_Alarms,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min
FROM daily_performance
GROUP BY Date
ORDER BY Total_Alarms DESC
LIMIT 10;

-- Are sites with more alarms also experiencing higher downtime?
SELECT
    Site_ID,
    Region,
    City,
    SUM(Alarm_Count) AS Total_Alarms,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct
FROM daily_performance
GROUP BY Site_ID, Region, City
ORDER BY Total_Alarms DESC
LIMIT 10;

-- Which root causes are associated with the highest number of Critical and Major alarms?
SELECT
    Root_Cause,
    Severity,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Root_Cause IS NOT NULL
  AND TRIM(Root_Cause) <> ''
  AND Severity IN ('Critical', 'Major')
GROUP BY Root_Cause, Severity
ORDER BY Total_Alarms DESC;