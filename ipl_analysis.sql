-- IPL Match Analysis
-- SQLite queries for the supplied matches and deliveries schemas.
-- Run each numbered query separately.

-- Q1: Match wins by team. Missing winners are shown as NA.
SELECT
    COALESCE(winner, 'NA') AS team,
    COUNT(*) AS wins
FROM matches
GROUP BY COALESCE(winner, 'NA')
ORDER BY wins DESC, team;

-- Q2: Matches won by the toss winner.
-- Denominator is matches with a recorded match winner (1,090 in the reported run).
SELECT
    COUNT(*) AS matches_with_winner,
    SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS toss_winner_match_wins,
    ROUND(
        100.0 * SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS toss_winner_win_percentage
FROM matches
WHERE winner IS NOT NULL;

-- Q3: Match outcomes grouped by toss decision.
SELECT
    toss_decision,
    COUNT(*) AS matches,
    SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS toss_winner_match_wins,
    ROUND(
        100.0 * SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS toss_winner_win_percentage
FROM matches
WHERE winner IS NOT NULL
  AND toss_decision IS NOT NULL
GROUP BY toss_decision
ORDER BY toss_decision;

-- Q4: Top run scorers.
-- avg_batter_runs_per_delivery is batter runs per delivery record, not batting average.
SELECT
    batter,
    SUM(batsman_runs) AS total_batter_runs,
    COUNT(*) AS delivery_records,
    ROUND(AVG(batsman_runs), 2) AS avg_batter_runs_per_delivery
FROM deliveries
WHERE batter IS NOT NULL
GROUP BY batter
ORDER BY total_batter_runs DESC, batter
LIMIT 10;

-- Q5: Wicket takers, excluding dismissals that are not credited to the bowler.
-- The original reported leaderboard counted all is_wicket = 1 rows; corrected
-- counts from this query may differ from the preserved observed output.
SELECT
    player_dismissed AS player,
    COUNT(*) AS wickets
FROM deliveries
WHERE is_wicket = 1
  AND player_dismissed IS NOT NULL
  AND LOWER(COALESCE(dismissal_kind, '')) NOT IN (
      'run out',
      'retired hurt',
      'obstructing the field'
  )
GROUP BY player_dismissed
ORDER BY wickets DESC, player
LIMIT 10;

-- Q6: Players with the most Player of the Match awards.
SELECT
    player_of_match AS player,
    COUNT(*) AS awards
FROM matches
WHERE player_of_match IS NOT NULL
GROUP BY player_of_match
ORDER BY awards DESC, player
LIMIT 10;

-- Q7: Most-hosted venues. Venue and city are grouped as recorded;
-- spelling variants are not merged.
SELECT
    venue,
    city,
    COUNT(*) AS matches_hosted
FROM matches
WHERE venue IS NOT NULL
GROUP BY venue, city
ORDER BY matches_hosted DESC, venue
LIMIT 10;

-- Q8: Season scoring trends.
-- Average is across delivery records (including records with extras),
-- not a per-legal-ball rate.
SELECT
    m.season,
    SUM(d.total_runs) AS total_runs,
    COUNT(DISTINCT m.id) AS total_matches,
    ROUND(AVG(d.total_runs), 2) AS avg_total_runs_per_delivery_record
FROM matches AS m
JOIN deliveries AS d
    ON m.id = d.match_id
GROUP BY m.season
ORDER BY m.season;

-- Q9: Best bowling economy, with at least 100 overs (600 legal deliveries).
-- Runs conceded subtract byes and legbyes; wides and no-balls are not legal balls.
-- overs_bowled is legal balls / 6 as a decimal, not cricket overs-and-balls notation.
WITH bowler_totals AS (
    SELECT
        bowler,
        SUM(total_runs) -
        SUM(
            CASE
                WHEN LOWER(COALESCE(extras_type, '')) IN ('byes', 'legbyes')
                THEN total_runs
                ELSE 0
            END
        ) AS runs_conceded,
        SUM(
            CASE
                WHEN extras_type IS NULL
                  OR LOWER(extras_type) NOT IN ('wides', 'noballs')
                THEN 1
                ELSE 0
            END
        ) AS legal_deliveries
    FROM deliveries
    GROUP BY bowler
)
SELECT
    bowler,
    runs_conceded,
    ROUND(legal_deliveries / 6.0, 2) AS overs_bowled,
    ROUND(runs_conceded * 6.0 / legal_deliveries, 2) AS economy
FROM bowler_totals
WHERE legal_deliveries >= 600
ORDER BY economy ASC, bowler
LIMIT 10;

-- Q10: Highest team totals in a single innings.
-- Sums total_runs, including extras, across all innings.
SELECT
    match_id,
    batting_team,
    inning,
    SUM(total_runs) AS team_total
FROM deliveries
GROUP BY match_id, batting_team, inning
ORDER BY team_total DESC
LIMIT 10;
