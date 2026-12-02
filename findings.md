# IPL Match Analysis: Findings

## Five headline findings

1. **Most match wins:** Mumbai Indians top the reported team-wins table with 144 victories, followed by Chennai Super Kings with 138 and Kolkata Knight Riders with 131.
2. **Toss advantage is modest overall:** Toss winners also won 554 of the 1,090 matches with a recorded winner (50.83%).
3. **Fielding first performed better in the observed results:** Teams choosing to field won 53.86% of matches, compared with 45.38% for teams choosing to bat.
4. **Leading individual performers:** Virat Kohli is the leading reported run scorer (8,014), YS Chahal leads the original reported wicket table (205), and AB de Villiers has the most Player of the Match awards (25).
5. **High-scoring venues and seasons:** Eden Gardens hosted 77 matches. Sunrisers Hyderabad recorded the highest innings total (287), and 2024 had the highest season total (25,971) and average runs per delivery record (1.52).

## Reported results

### Q1. Match wins by team

The output included five matches with no recorded winner, labelled NA. Team labels are reproduced as reported and have not been standardized.

| Team label | Wins |
|---|---:|
| Mumbai Indians | 144 |
| Chennai Super Kings | 138 |
| Kolkata Knight Riders | 131 |
| RCB | 116 |
| Rajasthan Royals | 112 |
| Sunrisers Hyderabad | 88 |
| Kings XI Punjab | 88 |
| Delhi Daredevils | 67 |
| Delhi Capitals | 48 |
| Deccan Chargers | 29 |
| Gujarat Titans | 28 |
| Punjab Kings | 24 |
| Lucknow Super Giants | 24 |
| Gujarat Lions | 13 |
| Pune Warriors | 12 |
| Rising Pune Supergiant | 10 |
| RCB Bengaluru | 7 |
| Kochi Tuskers Kerala | 6 |
| Rising Pune Supergiants | 5 |
| NA | 5 |

### Q2. Toss winner also won the match

| Matches with a recorded winner | Toss winner also won | Share |
|---:|---:|---:|
| 1,090 | 554 | 50.83% |

### Q3. Results by toss decision

| Toss decision | Matches | Wins | Win rate |
|---|---:|---:|---:|
| Bat | 390 | 177 | 45.38% |
| Field | 700 | 377 | 53.86% |

### Q4. Top run scorers

The figures below are the reported sums of batsman_runs. The SQL query also returns an average named avg_batter_runs_per_delivery; that is batter runs per delivery record, not a batting average.

| Rank | Batter | Runs |
|---:|---|---:|
| 1 | Virat Kohli | 8,014 |
| 2 | Shikhar Dhawan | 6,769 |
| 3 | Rohit Sharma | 6,630 |
| 4 | David Warner | 6,567 |
| 5 | Suresh Raina | 5,536 |
| 6 | MS Dhoni | 5,243 |
| 7 | AB de Villiers | 5,181 |
| 8 | Chris Gayle | 4,997 |
| 9 | Robin Uthappa | 4,954 |
| 10 | Dinesh Karthik | 4,843 |

### Q5. Top wicket takers

These are the original observed results, which counted every row with is_wicket = 1. The SQL file applies the requested exclusions for run out, retired hurt, and obstructing the field; therefore, rerunning the corrected query may produce different counts or rankings.

| Rank | Player | Wickets in original output |
|---:|---|---:|
| 1 | YS Chahal | 205 |
| 2 | PP Chawla | 192 |
| 3 | DJ Bravo | 183 |
| 4 | B Kumar | 181 |
| 5 | SP Narine | 180 |
| 6 | R Ashwin | 180 |
| 7 | A Mishra | 174 |
| 8 | SL Malinga | 170 |
| 9 | JJ Bumrah | 168 |
| 10 | RA Jadeja | 160 |

### Q6. Player of the Match awards

| Rank | Player | Awards |
|---:|---|---:|
| 1 | AB de Villiers | 25 |
| 2 | Chris Gayle | 22 |
| 3 | Rohit Sharma | 19 |
| 4 | Virat Kohli | 18 |
| 5 | David Warner | 18 |
| 6 | MS Dhoni | 17 |
| 7 | Yusuf Pathan | 16 |
| 8 | Shane Watson | 16 |
| 9 | Ravindra Jadeja | 16 |
| 10 | Sunil Narine | 15 |

### Q7. Most-hosted venues

Venue-name variants are kept as separate groups; Wankhede Stadium and Wankhede Stadium Mumbai were not merged.

| Rank | Venue as reported | Matches |
|---:|---|---:|
| 1 | Eden Gardens | 77 |
| 2 | Wankhede Stadium | 73 |
| 3 | M Chinnaswamy Stadium | 65 |
| 4 | Feroz Shah Kotla | 60 |
| 5 | Rajiv Gandhi International Stadium | 49 |
| 6 | MA Chidambaram Stadium | 48 |
| 7 | Sawai Mansingh Stadium | 47 |
| 8 | Wankhede Stadium Mumbai | 45 |
| 9 | Punjab Cricket Association Stadium | 35 |
| 10 | Dubai International Cricket Stadium | 33 |

### Q8. Season scoring

Average runs are the average total_runs over delivery records, not a per-legal-ball rate.

| Season | Total runs | Matches | Average total runs per delivery record |
|---|---:|---:|---:|
| 2007/08 | 17,937 | 58 | 1.33 |
| 2009 | 16,353 | 57 | 1.20 |
| 2009/10 | 18,883 | 60 | 1.30 |
| 2011 | 21,154 | 73 | 1.24 |
| 2012 | 22,453 | 74 | 1.26 |
| 2013 | 22,602 | 76 | 1.24 |
| 2014 | 18,931 | 60 | 1.32 |
| 2015 | 18,353 | 59 | 1.34 |
| 2016 | 18,862 | 60 | 1.34 |
| 2017 | 18,786 | 59 | 1.36 |
| 2018 | 19,901 | 60 | 1.39 |
| 2019 | 19,434 | 60 | 1.36 |
| 2020/21 | 19,416 | 60 | 1.33 |
| 2021 | 18,637 | 60 | 1.29 |
| 2022 | 24,395 | 74 | 1.36 |
| 2023 | 25,688 | 74 | 1.44 |
| 2024 | 25,971 | 71 | 1.52 |

### Q9. Lowest bowling economy (minimum 100 overs)

Runs conceded exclude byes and legbyes; wides and no-balls are excluded from the legal-delivery count. Overs below mean legal deliveries divided by six, rounded to two decimals. This is decimal notation, not cricket's overs-and-balls notation. Other unusual extras, such as penalty runs, may need separate handling.

| Rank | Bowler | Runs conceded | Overs (decimal) | Economy |
|---:|---|---:|---:|---:|
| 1 | A Kumble | 1,058 | 160.83 | 6.58 |
| 2 | M Muralitharan | 1,706 | 254.67 | 6.70 |
| 3 | SP Narine | 4,582 | 680.17 | 6.74 |
| 4 | DL Vettori | 879 | 129.50 | 6.79 |
| 5 | Rashid Khan | 3,267 | 478.67 | 6.83 |
| 6 | J Botha | 800 | 115.67 | 6.92 |
| 7 | DW Steyn | 2,523 | 363.67 | 6.94 |
| 8 | R Sharma | 1,086 | 154.67 | 7.02 |
| 9 | MM Ali | 893 | 126.33 | 7.07 |
| 10 | Harbhajan Singh | 4,030 | 569.33 | 7.08 |

### Q10. Highest team totals in one innings

These totals sum total_runs by match, batting team, and innings, so extras are included. The first-ranked record was reported as match ID 1426268.

| Rank | Team | Innings | Total |
|---:|---|---:|---:|
| 1 | Sunrisers Hyderabad | 1 | 287 |
| 2 | Sunrisers Hyderabad | 1 | 277 |
| 3 | Kolkata Knight Riders | 1 | 272 |
| 4 | Sunrisers Hyderabad | 1 | 266 |
| 5 | Royal Challengers Bangalore | 1 | 263 |
| 6 | Royal Challengers Bengaluru | 2 | 262 |
| 7 | Punjab Kings | 2 | 262 |
| 8 | Kolkata Knight Riders | 1 | 261 |
| 9 | Lucknow Super Giants | 1 | 257 |
| 10 | Delhi Capitals | 1 | 257 |

## Interpretation and limits

- The team-wins output includes all 1,095 match rows, with five missing winners labelled NA; the toss analyses use the 1,090 matches with a recorded winner.
- Team aliases and venue spelling variants remain separate. Rankings should be interpreted as counts for the labels in the source data.
- The original wicket leaderboard and the corrected SQL use different dismissal rules, as described above.
- The season metric is per delivery record. It is not a legal-ball scoring rate.
- The bowling economy calculation uses the extras rules and spellings in the SQL. Validate uncommon extras against the source before interpreting it as an official scorecard rate.
