# La Liga 2024/2025 — Football Data Analysis

## Project Overview

This independent portfolio project analyzes match-level data from the 2024/2025 Spanish La Liga season. It covers 380 matches across 20 clubs and uses Python, SQL, Excel, and Power BI to explore competition results, team performance, and differences between home and away matches.

This is a self-directed educational project created for learning and portfolio purposes. It is not employment or professional experience with a football club, league, or sports organization.

## Project Goals

- Inspect and validate a football match dataset.
- Clean and prepare the data for analysis.
- Use SQL to calculate team standings and offensive and defensive indicators.
- Use Python for data quality checks, exploratory analysis, and team-level summaries.
- Use Excel pivot tables and formulas to compare home and away performance.
- Build a Power BI dashboard to communicate the main findings.

## Tools

- **Python (Google Colab):** data validation, cleaning, exploratory analysis, and team-level summaries using pandas.
- **SQL (SQLite / DB Browser for SQLite):** team standings and offensive/defensive queries.
- **Microsoft Excel:** pivot tables, formulas, and home/away comparisons.
- **Power BI Desktop:** a three-page dashboard covering the season overview, offensive analysis, and defensive analysis.

## Dataset, Provenance, and Usage Conditions

The analysis was developed using `season-2425.csv`, a match-level file containing results and aggregate match statistics for the 2024/2025 La Liga season.

- **Original provider identified in the distributor's metadata:** [Football-Data.co.uk](https://www.football-data.co.uk/).
- **Season file consulted:** [football-datasets — La Liga 2024/2025](https://github.com/datasets/football-datasets/blob/main/datasets/la-liga/season-2425.csv).
- **Dataset catalog:** [DataHub — Spanish La Liga](https://datahub.io/football/spanish-la-liga).
- **License declared by the distributor/catalog:** Open Data Commons Public Domain Dedication and License (ODC-PDDL-1.0).

The distributor's license declaration and the original provider's usage conditions have different scopes. Football-Data.co.uk publishes its own fair-use conditions for free files, including limitations on commercial use and AI training. This project does not assume that the distributor's license declaration replaces or expands the original provider's terms. The published conditions do not expressly clarify every possible form of public redistribution of derived or aggregated portfolio results.

For that reason, this public repository does **not** redistribute the original CSV, processed CSV files, the SQLite database, the Excel workbook, or the Power BI report, which may contain or embed copies of the dataset. Notebook outputs must be cleared before publication so that match records are not embedded in the notebook file. The dataset must not be used for AI training. Anyone wishing to reuse or redistribute the source data should review the current terms published by the provider and distributor first. Conditions were reviewed on December 16, 2026. This note is informational and is not legal advice.

## Data Validation and Preparation

The source dataset contains **380 rows and 22 columns**. The initial checks found:

- 20 distinct clubs;
- no duplicate rows;
- no duplicate matches based on date, home team, and away team;
- the `Referee` column was entirely empty (380 missing values); and
- no missing values in the other columns.

The preparation workflow:

1. Removed the entirely empty `Referee` column.
2. Converted `Date` to a datetime data type.
3. Removed leading and trailing spaces from `HomeTeam` and `AwayTeam` values.

The resulting cleaned dataset contains **380 rows and 21 columns**, with no missing values and no duplicate matches. The analysis period runs from **August 15, 2024 to May 25, 2025**.

## Analysis and Key Findings

### Competition Overview

| Metric | Result |
|---|---:|
| Matches analyzed | 380 |
| Clubs | 20 |
| Total goals | 995 |
| Average goals per match | 2.62 |
| Home wins | 169 |
| Draws | 97 |
| Away wins | 114 |
| Goals scored by home teams | 552 |
| Goals scored by away teams | 443 |

Home teams won 44.5% of matches, away teams won 30.0%, and 25.5% ended in a draw.

### Selected Team Highlights

- **Barcelona:** 102 goals scored and 88 points.
- **Real Madrid:** 78 goals scored.
- **Athletic Bilbao:** 29 goals conceded.
- **Villarreal:** 51 goals conceded.

The team summary calculates matches played, wins, draws, losses, goals scored, goals conceded, goal difference, points, shots, shots on target, conversion rate, and shot accuracy. The analytical position is sorted by points, goal difference, and goals scored; it is intended for this project and should not be interpreted as a reproduction of every official league tie-break rule.

## Power BI Dashboard

The local Power BI report contains three pages:

1. **Overview:** match count, total goals, average goals per match, home and away goals, and match results.
2. **Offensive Analysis:** goals scored by each club at home and away.
3. **Defensive Analysis:** goals conceded by each club at home and away.

The `.pbix` file remains in the local project folder because it embeds data from the source dataset and is excluded from this public repository.

## Public Repository Structure

The GitHub repository is intended to contain reusable analysis code and documentation, not the source dataset or files that embed it. The planned public structure is:

```text
la-liga-2024-2025-data-analysis/
├── python/
│   └── la_liga_2024_2025_analysis.ipynb
├── sql/
│   ├── 01_league_standings.sql
│   └── 02_team_offensive_defensive_analysis.sql
├── final_report/
│   ├── La_Liga_2024_2025_Project_Report.docx
│   └── La_Liga_2024_2025_Project_Report.pdf
├── .gitignore
└── README.md
```

The following folders and data-containing files are kept locally and are not intended for publication:

- `original_data/` — original source file;
- `processed_data/` — cleaned and derived CSV files;
- `excel/` — workbook containing imported match data;
- `powerbi/` — Power BI report and any local data copies.

The `.gitignore` excludes CSV files, Excel workbooks, Power BI files, SQLite databases, and temporary files. Git does not track empty directories, so local-only folders will not appear in the public repository unless they contain a file that is not ignored.

## How to Explore the Public Files

- **Python:** open `python/la_liga_2024_2025_analysis.ipynb`. To reproduce the analysis, obtain the source dataset directly from an authorized source, review its current usage conditions, and upload it to the notebook when prompted. Clear notebook outputs before committing the notebook.
- **SQL:** review the scripts in `sql/`. Running them requires a local SQLite database with a `matches` table and the expected source columns. The database itself is not included.
- **Report:** read the DOCX or PDF in `final_report/` for the methodology and aggregated results.

The Excel workbook and Power BI report are retained locally and are not included in the public repository because they contain or embed the dataset.

## Limitations

This is a descriptive analysis of aggregate match statistics. It does not include player-level data, lineups, expected goals (xG), or predictive models. The findings describe patterns in the 2024/2025 season and do not establish that home advantage alone caused differences in match outcomes. Referee-level analysis was not possible because the `Referee` column was entirely empty.

## References

1. [Football-Data.co.uk — website and fair-use conditions](https://www.football-data.co.uk/contact.php).
2. [football-datasets — repository and license information](https://github.com/datasets/football-datasets).
3. [football-datasets — La Liga 2024/2025 CSV](https://github.com/datasets/football-datasets/blob/main/datasets/la-liga/season-2425.csv).
4. [DataHub — Spanish La Liga dataset metadata](https://datahub.io/football/spanish-la-liga).
