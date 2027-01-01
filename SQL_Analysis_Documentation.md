# MySQL SQL Analysis

## Q1. Which regions have lower network availability and higher downtime?

### Business Objective
To identify regions experiencing lower network availability and higher average downtime.

### Key Findings
- West and North regions recorded an average network availability of 97.45%.
- West region had the highest average downtime.

### Business Insight
The West region requires closer monitoring because it has the highest average downtime. Regional performance should be reviewed to identify opportunities to improve network availability and reduce downtime.

### SQL Query
SELECT
    Region,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    SUM(Alarm_Count) AS Total_Alarms
FROM daily_performance
GROUP BY Region
ORDER BY Avg_Availability_Pct ASC;

### Query Output
Region	Avg Availability	Avg Downtime	Total Alarms
West	97.45	               36.85	      19,515
North	97.45	               36.79	      24,006
Central	97.47	               36.36	      15,840
East	97.64	               33.96	      12,115
South	97.84	               31.11	      14,537


## Q2. Which network sites have the lowest availability and highest downtime?

### Business Objective
To identify network sites experiencing the lowest availability and highest downtime.

### Key Findings
- SITE0067 (Jaipur) recorded the lowest availability of 94.07%.
- SITE0067 also recorded the highest downtime of 85.14 minutes.
- SITE0046 (Surat) recorded the second-lowest availability of 94.65%.
- Three of the top 10 sites belong to the Central region.

### Business Insight
SITE0067 in Jaipur requires immediate attention due to its lowest network availability and highest downtime. Other low-performing sites should also be monitored to improve network reliability.

### SQL Query
SELECT
    Site_ID,
    Region,
    City,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    SUM(Alarm_Count) AS Total_Alarms
FROM daily_performance
GROUP BY Site_ID, Region, City
ORDER BY Avg_Availability_Pct ASC,
         Avg_Downtime_Min DESC
LIMIT 10;

### Query Output
Site ID	    Region	City	Availability %	Downtime (min)	Alarms
SITE0067	North	Jaipur	94.07	         85.14	         975
SITE0046	West	Surat	94.65	         77.24	         873
SITE0119	Central	Nagpur	94.72	         76.11	         794
SITE0250	Central	Bhopal	94.75	         75.63	         820
SITE0184	Central	Raipur	94.89	         73.92	         804
SITE0125	North	Delhi	94.89	         73.69	         785
SITE0036	West	Pune	95.22	         68.62	         703
SITE0176	North	Delhi	95.24	         68.80	         741
SITE0071	West	Pune	95.34	         67.26	         694
SITE0143	East	Ranchi	95.71	         61.19	         607

### Q3. Which alarm types occur most frequently in the network?

### Business Objective
To identify the most frequently occurring alarm types across the network and understand which types contribute most to the overall alarm volume.

### Key Findings
- License Alarm recorded the highest number of alarms with 10,050 occurrences.
- Cell Unavailable was the second most frequent alarm type with 10,045 occurrences.
- Hardware Fault recorded 10,037 alarms.
- Transmission Failure and Link Down recorded 10,036 and 10,028 alarms, respectively.

### Business Insight
License Alarm, Cell Unavailable and Hardware Fault are the most frequently occurring alarm types in the network. These alarm categories should be monitored closely to identify recurring network issues and support preventive maintenance activities.

### SQL Query
SELECT
    Alarm_Type,
    COUNT(*) AS Total_Alarms
FROM alarm_log
GROUP BY Alarm_Type
ORDER BY Total_Alarms DESC
LIMIT 10;

### Query Output
Alarm Type	            Total Alarms
License Alarm	          10,050
Cell Unavailable	      10,045
Hardware Fault	          10,037
Transmission Failure	  10,036
Link Down	              10,028
Temperature High	      9,982
Power Failure	          9,956
High VSWR	              9,885

### Q4. What are the most common root causes of network alarms?

### Business Objective
To identify the most common root causes responsible for network alarms and understand which technical issues contribute most to alarm occurrences.

### Key Findings
- Power Issue was the most common root cause, accounting for 11,578 alarms.
- Backhaul Issue recorded 11,496 alarms.
- Configuration Issue recorded 11,434 alarms.
- Antenna/RET Issue recorded 11,431 alarms.
- Hardware Issue recorded 11,289 alarms among the displayed results.

### Business Insight
Power Issue, Backhaul Issue and Configuration Issue are the leading root causes of network alarms. These areas require regular monitoring and investigation to reduce recurring faults and improve network stability.

### SQL Query
SELECT
    Root_Cause,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Root_Cause IS NOT NULL
  AND TRIM(Root_Cause) <> ''
GROUP BY Root_Cause
ORDER BY Total_Alarms DESC
LIMIT 10;

### Query Output
Root Cause	           Total Alarms
Power Issue	             11,578
Backhaul Issue	         11,496
Configuration Issue	     11,434
Antenna/RET Issue	     11,431
Transmission Issue	     11,397
Environmental Issue	     11,394
Hardware Issue	         11,289

### Q5. Which severity level has the highest number of alarms?

### Business Objective
To analyse the distribution of network alarms across different severity levels and identify which severity category contributes the most to the overall alarm volume.

### Key Findings
- Minor alarms recorded the highest count of 44,090.
- Major alarms accounted for 28,000 alarms.
- Critical alarms recorded 7,929 occurrences.
- Minor alarms represent the largest category among the three severity levels.

### Business Insight
Most recorded alarms fall under the Minor severity category, while Critical alarms have the lowest count. However, Critical alarms still require priority attention because of their potential impact on network operations.

### SQL Query
SELECT
    Severity,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Severity IS NOT NULL
  AND TRIM(Severity) <> ''
GROUP BY Severity
ORDER BY Total_Alarms DESC;

### Query Output
Severity	Total Alarms
Minor	       44,090
Major	       28,000
Critical	   7,929

### Q6. How many alarms are still unresolved, and what is their status?

### Business Objective
To analyse alarms based on their current status and identify the number of resolved, in-progress and open alarms.

### Key Findings
- Resolved alarms accounted for 65,629 records.
- 8,147 alarms were in progress.
- 6,243 alarms were open.
- Resolved alarms represent the largest category among the three statuses.

### Business Insight
Although most alarms have been resolved, 14,390 alarms remain either in progress or open. These pending alarms should be monitored to ensure timely resolution and minimise their impact on network performance.

### SQL Query
SELECT
    Status,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Status IS NOT NULL
  AND TRIM(Status) <> ''
GROUP BY Status
ORDER BY Total_Alarms DESC;

### Query Output
Status	         Total Alarms
Resolved	       65,629
In Progress	       8,147
Open	           6,243

### Q7. Which alarm types take the longest time to resolve?

### Business Objective
To identify which alarm types require the longest average resolution time and understand where additional troubleshooting or maintenance efforts may be needed.

### Key Findings
- Power Failure alarms recorded the highest average resolution time of 15.96 hours, across 8,137 resolved alarms.
- Link Down alarms had an average resolution time of 15.87 hours.
- Cell Unavailable alarms had an average resolution time of 15.86 hours.
- License Alarm had the lowest average resolution time among the displayed results, at 15.75 hours.

### Business Insight
Power Failure alarms take the longest average time to resolve among the alarm types shown. Network operations teams can review troubleshooting procedures for power-related issues to identify opportunities to reduce resolution time.

### SQL Query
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
ORDER BY Avg_Resolution_Hours DESC;

### Query Output
Alarm Type	          Total Resolved Alarms	   Avg Resolution Hours
Power Failure	            8,137	                 15.96
Link Down	                8,273	                 15.87
Cell Unavailable	        8,275	                 15.86
Temperature High	        8,174	                 15.83
High VSWR	                8,112	                 15.80
Hardware Fault	            8,217	                 15.78
Transmission Failure	    8,257	                 15.77
License Alarm	            8,184	                 15.75

### Q8(a). Which assigned teams handle the most alarms?

### Business Objective
To analyse the distribution of network alarms across assigned teams and identify which teams handle the highest alarm volumes.

### Key Findings
- Site Engineering handled the highest number of alarms, with 20,061.
- Transmission Team handled 20,001 alarms.
- RAN Support handled 20,000 alarms.
- ASP Team handled the lowest number among the four teams, with 19,957 alarms.

### Business Insight
Alarm distribution is relatively balanced across all four teams. Site Engineering handles the highest alarm volume, but the difference between teams is small. Team workload can be monitored to maintain balanced resource allocation.

### SQL Query
SELECT
    Assigned_Team,
    COUNT(*) AS Total_Alarms
FROM alarm_log
WHERE Assigned_Team IS NOT NULL
    AND TRIM(Assigned_Team) <> ''
GROUP BY Assigned_Team
ORDER BY Total_Alarms DESC;

### Query Output
Assigned Team	       Total Alarms
Site Engineering	      20,061
Transmission Team	      20,001
RAN Support	              20,000
ASP Team	              19,957

### Q8(b). Which teams take the longest average time to resolve alarms?

### Business Objective
To compare the average alarm resolution time across assigned teams and identify which teams take longer to resolve alarms.

### Key Findings
- Transmission Team recorded the highest average resolution time of 15.92 hours, across 16,465 resolved alarms.
- ASP Team recorded an average resolution time of 15.84 hours.
- RAN Support also recorded an average resolution time of 15.84 hours.
- Site Engineering recorded the lowest average resolution time of 15.71 hours.

### Business Insight
Transmission Team has the highest average resolution time among the four teams. The team may review its troubleshooting and resolution processes to identify possible delays. Site Engineering has the lowest average resolution time in comparison.


### SQL Query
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

### Query Output
Assigned Team	     Total Resolved Alarms	Avg Resolution Hours
Transmission Team	          16,465	          15.92
ASP Team	                  16,299	          15.84
RAN Support	                  16,471	          15.84
Site Engineering	          16,394	          15.71

### Q9(a). Which dates have the lowest network availability?

### Business Objective
To identify the dates with the lowest average network availability and analyse their corresponding downtime and alarm volumes.

### Key Findings
- 03-04-2026 recorded the lowest average network availability of 97.46%.
- On this date, average downtime was 36.93 minutes, with 489 total alarms.
- 25-05-2026 and 15-01-2026 recorded the next-lowest availability of 97.47%.
- The displayed dates show average availability values ranging from 97.46% to 97.50%.

### Business Insight
03-04-2026 recorded the lowest average network availability among the displayed dates. These low-availability dates can be investigated further to identify recurring network issues and reduce downtime.

### SQL Query
SELECT
    Date,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min,
    SUM(Alarm_Count) AS Total_Alarms
FROM daily_performance
GROUP BY Date
ORDER BY Avg_Availability_Pct ASC
LIMIT 10;

### Query Output
Date	        Avg Availability %	Avg Downtime (Min)	Total Alarms
03-04-2026	         97.46	           36.93	           489
25-05-2026	         97.47	           36.53	           492
15-01-2026	         97.47	           36.53	           493
11-05-2026	         97.48	           36.75	           496
01-02-2026	         97.48	           35.67	           520
22-06-2026	         97.49	           36.18	           496
05-01-2026	         97.49	           36.09	           501
02-01-2026	         97.50	           35.50	           518
27-04-2026	         97.50	           36.46	           477
18-05-2026	         97.50	           36.06	           483

### Q9(b). On which dates were the highest numbers of network alarms recorded?

### Business Objective
To identify the dates with the highest network alarm volumes and examine their corresponding network availability and downtime.

### Key Findings
- 19-01-2026 and 01-05-2026 recorded the highest alarm volume, with 520 alarms each.
- 19-01-2026 had average availability of 97.53% and average downtime of 35.86 minutes.
- 01-05-2026 had average availability of 97.48% and average downtime of 35.67 minutes.
- The remaining displayed dates recorded between 513 and 519 alarms.

### Business Insight
The highest alarm volumes were recorded on 19-01-2026 and 01-05-2026. Monitoring these dates and reviewing their alarm patterns can help identify periods of increased network activity or recurring faults.

### SQL Query
SELECT
    Date,
    SUM(Alarm_Count) AS Total_Alarms,
    ROUND(AVG(Availability_Pct), 2) AS Avg_Availability_Pct,
    ROUND(AVG(Downtime_Min), 2) AS Avg_Downtime_Min
FROM daily_performance
GROUP BY Date
ORDER BY Total_Alarms DESC
LIMIT 10;

### Query Output

Date	       Total Alarms	Avg Availability %	Avg Downtime (Min)
19-01-2026	       520	         97.53	             35.86
01-05-2026	       520	         97.48	             35.67
24-06-2026	       519	         97.55	             35.68
29-03-2026	       519	         97.52	             35.73
04-03-2026	       519	         97.52	             35.40
02-01-2026	       518	         97.50	             35.50
03-03-2026	       517	         97.59	             34.39
12-04-2026	       515	         97.54	             35.58
27-06-2026	       514	         97.59	             34.55
20-01-2026	       513	         97.52	             35.69

### Q10. Are sites with more alarms also experiencing higher downtime?

### Business Objective
To analyse alarm volumes, average downtime and network availability across sites and identify sites with high alarm counts and poor network performance.

### Key Findings
- SITE0067 in Jaipur recorded the highest alarm count of 975, with average downtime of 85.14 minutes and availability of 94.07%.
- SITE0046 in Surat recorded 873 alarms and average downtime of 77.24 minutes.
- SITE0250 in Bhopal recorded 820 alarms and average downtime of 75.63 minutes.
- SITE0184 in Raipur recorded 804 alarms and average downtime of 73.92 minutes.
- All 10 sites displayed have average downtime above 59 minutes.

### Business Insight
The results show that several sites with high alarm volumes also have high average downtime. SITE0067 in Jaipur stands out with the highest alarm count and downtime, along with the lowest availability among the displayed sites. These sites should be prioritised for further investigation.

Note: This query displays the 10 sites with the highest alarm counts. It helps identify patterns in these sites but does not by itself establish a statistical correlation across all sites.

### SQL Query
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

### Query Output
Site ID	     Region	      City	      Total Alarms	Avg Downtime (Min)	Avg Availability %
SITE0067	 North	     Jaipur	        975	            85.14	            94.07
SITE0046	 West	     Surat	        873	            77.24	            94.65
SITE0250	 Central	 Bhopal	        820	            75.63	            94.75
SITE0184	 Central	 Raipur	        804	            73.92	            94.89
SITE0119	 Central	 Nagpur	        794	            76.11	            94.72
SITE0125	 North	     Delhi	        785	            73.69	            94.89
SITE0176	 North	     Delhi	        741	            68.80	            95.24
SITE0036	 West	     Pune	        703	            68.62	            95.22
SITE0071	 West	     Pune	        694	            67.26	            95.34
SITE0066	 East	     Bhubaneswar	655	            59.82	            95.81

### Q11. Which root causes are associated with the highest number of Critical and Major alarms?

### Business Objective
To identify the root causes contributing to the highest number of Critical and Major alarms and understand which technical issues require greater attention.

### Key Findings
- Power Issue recorded the highest number of Major alarms, with 4,059.
- Configuration Issue recorded 4,046 Major alarms.
- Transmission Issue accounted for 4,023 Major alarms.
- Antenna/RET Issue recorded the highest number of Critical alarms, with 1,185.
- Power Issue was the second-highest Critical alarm root cause, with 1,168 alarms.

### Business Insight
Power Issue, Configuration Issue and Transmission Issue are the leading contributors to Major alarms. For Critical alarms, Antenna/RET Issue has the highest count. Network operations teams should prioritise investigation of these root causes to help reduce high-severity network incidents.

### SQL Query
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

### Query Output
Root Cause	             Severity	Total Alarms
Power Issue	               Major	    4,059
Configuration Issue	       Major	    4,046
Transmission Issue	       Major	    4,023
Environmental Issue	       Major	    4,007
Antenna/RET Issue	       Major	    3,966
Hardware Issue	           Major	    3,950
Backhaul Issue	           Major	    3,949
Antenna/RET Issue	       Critical	    1,185
Power Issue	               Critical     1,168
Hardware Issue	           Critical	    1,146
Transmission Issue	       Critical	    1,136
Environmental Issue	       Critical	    1,136
Backhaul Issue	           Critical	    1,082
Configuration Issue	       Critical	    1,076