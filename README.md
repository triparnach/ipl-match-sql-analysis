# IPL Match Analysis Using SQL

## Project overview

This project uses SQLite queries to explore IPL match outcomes and ball-by-ball delivery data. It covers team wins, toss outcomes, batting and bowling leaders, Player of the Match awards, venue counts, season scoring, bowling economy, and the highest innings totals.

The verified source tables contain **1,095 matches** and **260,920 delivery records**. The files delivered here are the project documentation and queries; the source CSV files are separate inputs.

## Database schema

The queries target these tables and columns:

**matches**

id, season, city, date, team1, team2, toss_winner, toss_decision, winner, player_of_match, venue

**deliveries**

match_id, inning, batting_team, bowling_team, over, ball, batter, bowler, non_striker, batsman_runs, extra_runs, total_runs, extras_type, is_wicket, player_dismissed, dismissal_kind, fielder

## Files

- ipl_analysis.sql — ten SQLite queries adapted to the schema above.
- findings.md — the reported outputs, five headline findings, and interpretation notes.
- matches.csv and deliveries.csv — source inputs expected to be imported as tables before running the SQL. They are not part of this three-file delivery.

## Queries included

1. Match wins by team.
2. Match win rate when the toss winner also wins the match.
3. Win rates by toss decision.
4. Top run scorers and average batter runs per delivery record.
5. Top wicket takers, excluding run outs, retired hurt, and obstructing the field.
6. Player of the Match awards.
7. Matches hosted by venue and city.
8. Season totals, match counts, and average total runs per delivery record.
9. Bowling economy among bowlers with at least 600 legal deliveries.
10. Highest team totals in a match innings.

## Headline results

- Mumbai Indians lead the reported team-wins output with **144** wins, followed by Chennai Super Kings (**138**) and Kolkata Knight Riders (**131**).
- Toss winners also won **554 of 1,090** matches with a recorded winner (**50.83%**).
- Teams choosing to field won **377 of 700** matches (**53.86%**); teams choosing to bat won **177 of 390** (**45.38%**).
- Virat Kohli leads the reported batter totals with **8,014** runs. YS Chahal leads the original reported wicket output with **205** wickets, and AB de Villiers leads Player of the Match awards with **25**.
- Eden Gardens leads the venue output with **77** matches. Venue-name variants are kept separate in the source output.
- The 2024 season has the highest reported total runs (**25,971**) and average total runs per delivery record (**1.52**).
- A Kumble has the lowest reported economy among qualifying bowlers (**6.58**).
- Sunrisers Hyderabad recorded the highest reported innings total (**287**).

## Running the queries

Import the source files into SQLite as tables named matches and deliveries, preserving the columns listed above. Open ipl_analysis.sql in DB Browser for SQLite or another SQLite client and run the queries individually. The results in findings.md are the values reported during the original analysis; reruns can differ if the source data or cleaning choices differ.

## Method notes

- Team and venue name variants are not standardized. For example, the win output includes multiple Bengaluru/Bangalore team labels, and Wankhede Stadium appears under two venue names.
- The original wicket leaderboard was reported from all rows where is_wicket = 1. The SQL file now excludes run out, retired hurt, and obstructing the field, so its corrected result can differ from that original leaderboard.
- Season averages are averages across delivery records, including records with extras; they are not explicitly calculated per legal ball.
- The bowling economy calculation excludes byes and legbyes from runs conceded and excludes wides and no-balls from legal deliveries. Its displayed overs are legal deliveries divided by six as a decimal value, not cricket's overs-and-balls notation. Other unusual extras may need separate review.
- The innings-total query sums total_runs, so extras are included, and it returns all innings.
