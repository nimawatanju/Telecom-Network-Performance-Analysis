# Telecom Network Performance Analysis

**Created and developed by Nima Watanju.**
## Project Overview
This project focuses on analyzing telecom network performance, alarm management, site availability, and team performance using SQL and Power BI.

The objective is to identify network issues, monitor operational performance, and generate meaningful business insights through data analysis and interactive dashboards.

## Business Problem
Telecom network operators need to monitor network availability, downtime, alarms, and site performance. High alarm volumes, critical issues, and poor site availability can affect network reliability and customer experience.

This project analyzes network data to identify performance gaps, recurring alarm patterns, and operational issues to support better decision-making.

## Project Objectives
- Analyze telecom network performance.
- Identify critical and major alarms.
- Monitor site availability and downtime.
- Analyze alarm types and root causes.
- Evaluate team-wise alarm handling.
- Identify underperforming sites.
- Generate actionable business recommendations.

## Tools & Technologies
- Microsoft Excel
- Power Query
- MySQL
- MySQL Workbench
- Power BI
- DAX

## Dataset Overview
The project uses four datasets:
- Alarm Data
- Daily Network Performance
- Site Master
- Team Performance

**Dataset Size:**
- 80,019 alarm records
- 45,250 daily network performance records
- 250 telecom sites

## Project Workflow
1. Data cleaning and preparation using Power Query.
2. Loading cleaned datasets into MySQL.
3. SQL-based data analysis.
4. Data modeling in Power BI.
5. Creating DAX measures and KPIs.
6. Developing interactive Power BI dashboards.
7. Generating business insights and recommendations.

## Dashboard Pages

### Page 1: Network Performance Overview
- Total Alarms
- Critical Alarms
- Average Network Availability
- Average Downtime
- Average Resolution Time
- Network Availability by Region
- Daily Network Availability Trend

### Page 2: Alarm Analysis Dashboard
- Total and Critical Alarms
- Major Alarms
- Alarm Resolution Rate
- Alarm Trend Over Time
- Alarm Severity Distribution
- Alarm Types
- Top Root Causes
- Average Resolution Time
- Alarms by Region

### Page 3: Site & Team Performance Dashboard
- Total Sites
- Sites with ≥ 99% Availability
- Total Sites at Risk
- Average Downtime
- Worst Performing Sites
- Site Availability Trend
- Site Availability by Region
- Team Performance
- Team-wise Alarm Count
- Root Cause vs Severity

## SQL Analysis
SQL was used to answer 11 business questions covering:

- Regional network performance.
- Worst-performing network sites.
- Alarm type distribution.
- Root cause analysis.
- Alarm severity distribution.
- Alarm status analysis.
- Average resolution time by alarm type.
- Team-wise alarm handling and resolution performance.
- Daily network performance trends.
- Relationship between alarm volume and site downtime.
- Major and critical alarm root cause analysis.

## Business Insights

- **Regional Performance:** West and North recorded the lowest average network availability at 97.45%, while West had the highest average downtime of 36.85 minutes.
- **Site Performance:** SITE0067 in Jaipur recorded the lowest network availability at 94.07% and the highest average downtime of 85.14 minutes.
- **Alarm Root Causes:** Power Issue was the leading root cause with 11,578 alarms, followed by Backhaul with 11,496 alarms.
- **Alarm Severity:** Minor alarms accounted for 44,090 records, followed by Major alarms with 28,000 and Critical alarms with 7,929.
- **Alarm Status:** 65,629 alarms were resolved, while 14,390 remained either Open or In Progress.
- **Resolution Time:** Power Failure alarms had the highest average resolution time of 15.96 hours among the analyzed alarm types.
- **Team Performance:** Site Engineering handled the highest number of alarms (20,061), followed by Transmission Team (20,001).
- **Daily Performance:** 03-04-2026 recorded the lowest average daily network availability at 97.46%.
- **Site Alarm Volume:** SITE0067 recorded the highest alarm volume with 975 alarms among the top 10 sites analyzed.

## Recommendations

- Prioritize network improvement activities in West and North regions to address lower availability.
- Investigate SITE0067 and other underperforming sites to identify recurring network issues and reduce downtime.
- Focus on Power Issue and Backhaul root causes to reduce recurring alarms.
- Review Open and In Progress alarms regularly to improve alarm resolution and reduce pending cases.
- Investigate Power Failure alarms to identify opportunities to reduce average resolution time.
- Monitor team-wise workload and resolution performance to improve operational efficiency.
- Track daily network availability and downtime to identify performance degradation at an early stage.

## Conclusion
This project demonstrates an end-to-end data analytics workflow, from data cleaning and SQL analysis to data modeling, DAX calculations, and interactive Power BI dashboard development.

The analysis provides insights into network availability, alarm patterns, root causes, site performance, and team operations, helping identify areas that require operational attention and improvement.

## Dashboard Screenshots

### Network Performance
![Network Performance](screenshots/Network_Performance.png)

### Alarm Analysis
![Alarm Analysis](screenshots/Alarm_Analysis.png)

### Site & Team Performance
![Site & Team Performance](screenshots/Site_Team_Performance.png)

### About Project
![About Project](screenshots/About.png)  
