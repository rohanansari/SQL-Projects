create database cricket_league;
use cricket_league;

SELECT COUNT(*) FROM teams;
SELECT COUNT(*) FROM players;
SELECT COUNT(*) FROM matches;
SELECT COUNT(*) FROM performances;

SELECT DISTINCT winner_side
FROM matches;

-- Problem 1: Wins per Team and Win Percentage

WITH match_teams AS (

    SELECT
        match_id,
        team1_id AS team_id,
        CASE
            WHEN winner_side = 'team1' THEN 1
            ELSE 0
        END AS win
    FROM matches
    WHERE team1_id <> team2_id

    UNION ALL

    SELECT
        match_id,
        team2_id AS team_id,
        CASE
            WHEN winner_side = 'team2' THEN 1
            ELSE 0
        END AS win
    FROM matches
    WHERE team1_id <> team2_id
)

SELECT
    t.team_name,
    COUNT(mt.match_id) AS matches_played,
    SUM(mt.win) AS total_wins,

    ROUND(
        SUM(mt.win) * 100.0 /
        COUNT(mt.match_id), 2
    ) AS win_percentage

FROM teams t
LEFT JOIN match_teams mt
    ON t.team_id = mt.team_id

GROUP BY
    t.team_id,
    t.team_name

ORDER BY win_percentage DESC;


-- Problem 2: Top 10 Run Scorers

SELECT
    p.player_name,
    t.team_name,
    SUM(pr.runs) AS total_runs

FROM players p

JOIN teams t
    ON p.team_id = t.team_id

JOIN performances pr
    ON p.player_id = pr.player_id

JOIN matches m
    ON pr.match_id = m.match_id

WHERE m.team1_id <> m.team2_id

GROUP BY
    p.player_id,
    p.player_name,
    t.team_name

ORDER BY total_runs DESC

LIMIT 10;


-- Problem 3: Strike Rate Leaders

SELECT
    p.player_name,
    SUM(pr.runs) AS total_runs,
    SUM(pr.balls_faced) AS total_balls,

    ROUND(
        SUM(pr.runs) * 100.0 /
        SUM(pr.balls_faced), 2
    ) AS strike_rate

FROM players p

JOIN performances pr
    ON p.player_id = pr.player_id

JOIN matches m
    ON pr.match_id = m.match_id

WHERE m.team1_id <> m.team2_id

GROUP BY
    p.player_id,
    p.player_name

HAVING SUM(pr.balls_faced) >= 100

ORDER BY strike_rate DESC;


-- Problem 4: Best Bowling Economy

SELECT
    p.player_name,
    SUM(pr.wickets) AS total_wickets,
    SUM(pr.runs_conceded) AS runs_conceded,
    SUM(pr.overs_bowled) AS total_overs,

    ROUND(
        SUM(pr.runs_conceded) /
        SUM(pr.overs_bowled), 2
    ) AS economy

FROM players p

JOIN performances pr
    ON p.player_id = pr.player_id

JOIN matches m
    ON pr.match_id = m.match_id

WHERE m.team1_id <> m.team2_id

GROUP BY
    p.player_id,
    p.player_name

HAVING SUM(pr.overs_bowled) >= 10
   AND SUM(pr.overs_bowled) > 0

ORDER BY economy ASC;


-- Problem 5: Find Invalid Matches

SELECT *
FROM matches
WHERE team1_id = team2_id;


SELECT
    COUNT(*) AS invalid_matches
FROM matches
WHERE team1_id = team2_id;



SELECT *
FROM matches
WHERE team1_id <> team2_id;


SELECT
    COUNT(*) AS valid_matches
FROM matches
WHERE team1_id <> team2_id;


-- Problem 6: Player of the Match Proxy

WITH player_rank AS (

    SELECT
        pr.match_id,
        p.player_name,
        pr.runs,

        ROW_NUMBER() OVER (
            PARTITION BY pr.match_id
            ORDER BY pr.runs DESC, p.player_id
        ) AS player_rank

    FROM performances pr

    JOIN players p
        ON pr.player_id = p.player_id

    JOIN matches m
        ON pr.match_id = m.match_id

    WHERE m.team1_id <> m.team2_id
)

SELECT
    match_id,
    player_name,
    runs

FROM player_rank

WHERE player_rank = 1

ORDER BY match_id;



