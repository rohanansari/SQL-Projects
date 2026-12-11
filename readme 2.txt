# ?? Project 47: Cricket League Match Analytics

## ?? Project Summary

This project focuses on analyzing a fictional T20 Cricket League consisting of 8 teams and 160 players. Using SQL, the analysis explores team standings, player batting performance, bowling performance, and match data quality.

The main objective is to generate meaningful insights from cricket match data and help management understand team and player performance.

## ?? Project Objectives

- Analyze wins and winning percentages of all teams.
- Identify the top 10 run scorers.
- Find players with the highest batting strike rates.
- Identify bowlers with the best bowling economy.
- Detect and handle invalid match records.
- Identify the highest run scorer in each match.

## ??? Database Overview

The project contains four tables:

| Table Name | Records | Description |
|---|---:|---|
| teams | 8 | Team information |
| players | 160 | Player details |
| matches | 56 | Match information |
| performances | 1,500 | Player match performances |

## ??? Tools & Technologies

- MySQL Workbench
- SQL
- GitHub

## ?? SQL Analysis

The project includes six SQL problems:

1. **Wins per Team and Win Percentage:** Calculate total wins, matches played, and winning percentages.
2. **Top 10 Run Scorers:** Identify players with the highest total runs.
3. **Strike Rate Leaders:** Calculate batting strike rates for players who faced at least 100 balls.
4. **Best Bowling Economy:** Identify bowlers with the lowest economy rates, considering at least 10 overs.
5. **Data Quality Analysis:** Find invalid matches where both team IDs are identical.
6. **Player of the Match Proxy:** Identify the highest run scorer in each match using ROW_NUMBER().

## ?? Business Insights

- Team win percentages help management evaluate overall team performance.
- Top run scorers and strike rate leaders help identify productive batsmen.
- Bowling economy helps evaluate bowlers who control the opposition's scoring.
- Data quality checks help maintain accurate match statistics.
- Match-wise top scorers highlight individual batting contributions.

## ?? Project Files

- `queries.sql` – SQL queries for all six problems.
- `insights.md` – Analysis results and business insights.
- `README.md` – Project documentation.
- `screenshots/` – Database ERD and query result screenshots.
- `data/` – Dataset files.

## ?? Final Outcome

This project demonstrates practical SQL skills, including:

- SELECT, WHERE, GROUP BY and ORDER BY
- JOIN operations
- Aggregate functions
- CASE statements
- UNION ALL
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER)
- Data Quality Analysis

**Conclusion:** This project demonstrates how SQL can be used to analyze cricket league data, evaluate team standings, understand player performance, and generate data-driven recommendations for management.