# SQL Log Analysis

## Overview
I built a small SQLite lab with fake login events and used SQL to find suspicious login patterns. No real login data was used.

## Tools
SQLite, DB Browser for SQLite

## What I did
1. Created a login_events table with time, username, source IP, status, and computer.
2. Inserted 12 fake lab login rows.
3. Queried failed logins by user and by source IP.
4. Queried after hours logins from 10pm to before 6am.
5. Queried successful logins by users who also had failures.

## Screenshots
![Winter Projects folders](screenshots/00_-_Winter_Project_SQL.png)
![Create table](screenshots/01-_Table.png)
![Insert 12 rows](screenshots/02_-_New_Data.png)
![Failed by user](screenshots/03_-_Failed_by_user.png)
![Failed by IP](screenshots/04-_Failed_by_IP.png)
![After hours](screenshots/05_-_After_Hours.png)
![Success after failures](screenshots/07_-_Success_After_Failer.png)

## Findings
Admin had 5 failed logins and mike had 2. Source IP 45.10.2.5 had all 7 failed logins. Eight events were after hours. Mike succeeded at 02:12 after 2 failures.

## Lessons learned
GROUP BY turns many log rows into counts by user or IP. WHERE filters before grouping. A success after failures is worth reviewing because it can be normal mistyping or a guessed password.
