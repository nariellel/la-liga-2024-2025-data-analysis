WITH results AS (

    -- Results for home teams
    SELECT
        HomeTeam AS team,

        CASE WHEN FTHG > FTAG THEN 1 ELSE 0 END AS win,
        CASE WHEN FTHG = FTAG THEN 1 ELSE 0 END AS draw,
        CASE WHEN FTHG < FTAG THEN 1 ELSE 0 END AS loss,

        FTHG AS goals_scored,
        FTAG AS goals_conceded,

        CASE
            WHEN FTHG > FTAG THEN 3
            WHEN FTHG = FTAG THEN 1
            ELSE 0
        END AS points

    FROM matches

    UNION ALL

    -- Results for away teams
    SELECT
        AwayTeam AS team,

        CASE WHEN FTAG > FTHG THEN 1 ELSE 0 END AS win,
        CASE WHEN FTAG = FTHG THEN 1 ELSE 0 END AS draw,
        CASE WHEN FTAG < FTHG THEN 1 ELSE 0 END AS loss,

        FTAG AS goals_scored,
        FTHG AS goals_conceded,

        CASE
            WHEN FTAG > FTHG THEN 3
            WHEN FTAG = FTHG THEN 1
            ELSE 0
        END AS points

    FROM matches
)

SELECT

    ROW_NUMBER() OVER (
        ORDER BY
            SUM(points) DESC,
            (SUM(goals_scored) - SUM(goals_conceded)) DESC,
            SUM(goals_scored) DESC
    ) AS position,

    team,
    COUNT(*) AS matches,
    SUM(win) AS wins,
    SUM(draw) AS draws,
    SUM(loss) AS losses,
    SUM(goals_scored) AS goals_scored,
    SUM(goals_conceded) AS goals_conceded,

    SUM(goals_scored) - SUM(goals_conceded) AS goal_difference,

    SUM(points) AS points

FROM results

GROUP BY team

ORDER BY
    points DESC,
    goal_difference DESC,
    goals_scored DESC;
