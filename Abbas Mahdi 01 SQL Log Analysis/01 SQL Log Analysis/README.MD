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

### 00 Winter Projects folders
Created separate folders for SQL, Vulnerability Scan, PowerShell Toolkit, and Wazuh so each project stays organized.
![Winter Projects folders](screenshots/00_-_Winter_Project_SQL.png)

----------------------------------------------------------------

### 01 Create table
Created the login_events table with event time, username, source IP, status, and computer columns.
![Create table](screenshots/01-_Table.png)

----------------------------------------------------------------

### 02 Insert new data
Inserted 12 fake lab login rows. The result shows 12 rows affected, which confirms the clean data set.
![Insert 12 rows](screenshots/02_-_New_Data.png)

----------------------------------------------------------------

### 03 Failed by user
Grouped failed logins by username. Admin had 5 failures and mike had 2.
![Failed by user](screenshots/03_-_Failed_by_user.png)

----------------------------------------------------------------

### 04 Failed by IP
Grouped failed logins by source IP. IP 45.10.2.5 had all 7 failures.
![Failed by IP](screenshots/04-_Failed_by_IP.png)

----------------------------------------------------------------

### 05 After hours
Filtered logins from 10pm to before 6am. Eight events were after hours.
![After hours](screenshots/05_-_After_Hours.png)

----------------------------------------------------------------

### 07 Success after failures
Found successful logins by users who also had failures. Mike succeeded at 02:12 after 2 failures.
![Success after failures](screenshots/07_-_Success_After_Failer.png)

## Findings
Admin had 5 failed logins and mike had 2. Source IP 45.10.2.5 had all 7 failed logins. Eight events were after hours. Mike succeeded at 02:12 after 2 failures.

## Lessons learned
GROUP BY turns many log rows into counts by user or IP. WHERE filters before grouping. A success after failures is worth reviewing because it can be normal mistyping or a guessed password.
