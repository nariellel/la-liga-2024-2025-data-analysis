WITH performance AS (

    -- Teams playing at home
    SELECT
        HomeTeam AS team,
        FTHG AS goals_scored,
        FTAG AS goals_conceded,
        HS AS shots,
        HST AS shots_on_target

    FROM matches

    UNION ALL

    -- Teams playing away
    SELECT
        AwayTeam AS team,
        FTAG AS goals_scored,
        FTHG AS goals_conceded,
        "AS" AS shots,
        AST AS shots_on_target

    FROM matches
)

SELECT
    team,

    COUNT(*) AS matches,

    SUM(goals_scored) AS total_goals_scored,

    SUM(goals_conceded) AS total_goals_conceded,

    SUM(shots) AS total_shots,

    SUM(shots_on_target) AS shots_on_target,

    ROUND(
        100.0 * SUM(goals_scored) /
        NULLIF(SUM(shots), 0), 1
    ) AS conversion_pct,

    ROUND(
        100.0 * SUM(shots_on_target) /
        NULLIF(SUM(shots), 0), 1
    ) AS shot_accuracy_pct

FROM performance

GROUP BY team

ORDER BY total_goals_scored DESC;
