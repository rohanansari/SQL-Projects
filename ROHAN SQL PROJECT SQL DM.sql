use digital_marketing;
SHOW TABLES;
SELECT COUNT(*) FROM campaigns;
SELECT COUNT(*) FROM daily_stats;
SELECT * FROM campaigns LIMIT 5;

SELECT * FROM daily_stats LIMIT 5;

SELECT
    campaigns.campaign_name,
    campaigns.channel,
    daily_stats.clicks,
    daily_stats.spend,
    daily_stats.revenue

FROM campaigns

INNER JOIN daily_stats
ON campaigns.campaign_id = daily_stats.campaign_id;

select
c.channel,
SUM(d.clicks) AS total_clicks,
SUM(d.impressions) AS total_impressions,
    ROUND(
        SUM(d.clicks) * 100.0 /
        NULLIF(SUM(d.impressions), 0), 2
    ) AS CTR

FROM campaigns c

INNER JOIN daily_stats d
ON c.campaign_id = d.campaign_id

GROUP BY c.channel;


-- Problem 1: CTR,CPC,CPA and ROAS PER CHANNEL

SELECT
    c.channel,

    ROUND(
        SUM(d.clicks) * 100.0 /
        NULLIF(SUM(d.impressions), 0), 2
    ) AS CTR,

    ROUND(
        SUM(d.spend) /
        NULLIF(SUM(d.clicks), 0), 2
    ) AS CPC,

    ROUND(
        SUM(d.spend) /
        NULLIF(SUM(d.conversions), 0), 2
    ) AS CPA,

    ROUND(
        SUM(d.revenue) /
        NULLIF(SUM(d.spend), 0), 2
    ) AS ROAS

FROM campaigns c

INNER JOIN daily_stats d
ON c.campaign_id = d.campaign_id

GROUP BY c.channel;

-- Problem 2:FIND CAMPAIGNS WITH ROAS BELOW 1
select
c.campaign_id,
c.campaign_name,
c.channel,

    SUM(d.spend) AS total_spend,

    SUM(d.revenue) AS total_revenue,

    ROUND(
        SUM(d.revenue) / NULLIF(SUM(d.spend), 0),
        2
    ) AS ROAS

FROM campaigns c

INNER JOIN daily_stats d
ON c.campaign_id = d.campaign_id

GROUP BY
    c.campaign_id,
    c.campaign_name,
    c.channel;

-- HAVING
--     SUM(d.revenue) / NULLIF(SUM(d.spend), 0) < 1;
    
    SELECT COUNT(*)
FROM campaigns AS c
INNER JOIN daily_stats AS d
ON c.campaign_id = d.campaign_id;

-- Business Insight: None of 
-- the 30 campaigns had a ROAS below 1. All campaigns generated revenue greater than their advertising spend.
-- Campaign 16 had the lowest ROAS at 3.92, while Campaign 22 had the highest ROAS at 5.66.


-- Problem 3: Total Spend vs Budget per Campaign

SELECT
    c.campaign_id,
    c.campaign_name,
    c.channel,
    c.budget,
    SUM(d.spend) AS total_spend,

    SUM(d.spend) - c.budget AS budget_difference,

    CASE
        WHEN SUM(d.spend) > c.budget THEN 'Overspent'
        WHEN SUM(d.spend) < c.budget THEN 'Under Budget'
        ELSE 'On Budget'
    END AS budget_status

FROM campaigns c

JOIN daily_stats d
    ON c.campaign_id = d.campaign_id

GROUP BY
    c.campaign_id,
    c.campaign_name,
    c.channel,
    c.budget

ORDER BY total_spend DESC;

-- Problem 4: Best Weekday for Conversions

SELECT
    DAYNAME(stat_date) AS weekday,
    SUM(conversions) AS total_conversions

FROM daily_stats

GROUP BY DAYNAME(stat_date)

ORDER BY total_conversions DESC;
-- BUSINESS INSIGHT:
-- If Tuesday has the highest number of conversions,
-- the agency should analyze campaign performance on that day and
-- identify successful strategies that can be applied to improve conversions on other days. 

-- Problem 5: Rank Campaigns Inside Each Channel by ROAS

WITH campaign_roas AS (
    SELECT
        c.campaign_id,
        c.campaign_name,
        c.channel,
        SUM(d.revenue) AS total_revenue,
        SUM(d.spend) AS total_spend,

        SUM(d.revenue) / NULLIF(SUM(d.spend), 0) AS ROAS

    FROM campaigns c
    JOIN daily_stats d
        ON c.campaign_id = d.campaign_id

    GROUP BY
        c.campaign_id,
        c.campaign_name,
        c.channel
)

SELECT
    campaign_id,
    campaign_name,
    channel,
    total_revenue,
    total_spend,
    ROAS,

    RANK() OVER (
        PARTITION BY channel
        ORDER BY ROAS DESC
    ) AS campaign_rank

FROM campaign_roas

ORDER BY channel, campaign_rank;

-- BUSSINESS INSIGHT:
-- The agency can identify the highest-performing campaigns within each marketing channel by comparing their ROAS.
-- It should analyze successful campaigns and consider allocating more budget to campaigns that generate higher returns.
















