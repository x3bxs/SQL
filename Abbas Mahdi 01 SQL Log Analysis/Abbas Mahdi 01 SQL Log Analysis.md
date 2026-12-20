# 01 SQL Log Analysis

## Overview
Learn SQL basics by querying fake lab login events in SQLite. No real login data.

## Duration
Total about 2 to 3 hours. Already done: folders, DB Browser install, database, table, insert, first 2 queries.
Completed Dec 20, 2026: clean 12 rows, failed by user, failed by IP, after hours, success after failures. Left: save queries.sql locally, upload screenshots and files to GitHub.

## Steps left
1. DELETE FROM login_events; then Write Changes. 5 min. Screenshot after.
2. Insert the 12 lab rows once only, Write Changes. 10 min. Screenshot 03 insert data.png
3. Rerun failed by user query. Expect admin 5, mike 2. 10 min. Screenshot 04 failed by user.png
4. Rerun failed by IP query. Expect 45.10.2.5 count 7. 5 min. Screenshot 05 failed by ip.png
5. After hours query. 10 min. Screenshot 06 after hours.png
6. Success after failures query. 10 min. Screenshot 07 success after failures.png
7. Save queries.sql, write findings. 15 min.

## Screenshots
## Screenshots
![Winter Projects folders](01 SQL Log Analysis/screenshots/00_-_Winter_Project_SQL.png)
![Create table](01 SQL Log Analysis/screenshots/01-_Table.png)
![Insert 12 rows](01 SQL Log Analysis/screenshots/02_-_New_Data.png)
![Failed by user](01 SQL Log Analysis/screenshots/03_-_Failed_by_user.png)
![Failed by IP](01 SQL Log Analysis/screenshots/04-_Failed_by_IP.png)
![After hours](01 SQL Log Analysis/screenshots/05_-_After_Hours.png)
![Success after failures](01 SQL Log Analysis/screenshots/07_-_Success_After_Failer.png)

## Findings
Admin had 5 failed logins and mike had 2. Source IP 45.10.2.5 had all 7 failed logins. Eight events were after hours, 10pm to before 6am. Mike had a success at 02:12 after 2 failures, which should be reviewed in a real SOC because it can mean a guessed password or a normal user who mistyped.

## Resume bullet
Built a SQLite log analysis lab and used SQL SELECT, WHERE, GROUP BY, and ORDER BY to find failed login patterns by user, source IP, and time.
