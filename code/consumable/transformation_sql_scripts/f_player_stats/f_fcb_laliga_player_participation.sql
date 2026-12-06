/*
SCRIPT NAME    : f_fcb_laliga_player_participation.sql
PROJECT        : BarcaKings Analytics
VERSION        : 1.0

DESCRIPTION:
    Laliga Stats Fact Table for FCB players

SOURCE TABLES:
    - workspace.bk_curated.fcb_full_squad
    - workspace.bk_curated.fcb_players_stats

TARGET TABLES:
    - workspace.bk_consumable.f_fcb_laliga_player_participation

EXECUTION FREQUENCY:
    Daily - Truncate & Load
*/

SELECT
    'football'                                                                AS sport,
    TRIM(sts.shirt_number)                                                    AS jersey_number,
    COALESCE(TRIM(sts.name),TRIM(sqd.title))                                  AS player_name ,
    stats_total_mins_played        											  AS mins_played,
    stats_total_mins_played_ranking											  AS mins_played_ranking,
    stats_total_games              											  AS games,
    stats_total_games_ranking      											  AS games_ranking,
    stats_total_sub_on             											  AS sub_on,
    stats_total_sub_on_ranking     											  AS sub_on_ranking,
    stats_total_sub_off            											  AS sub_off,
    stats_total_sub_off_ranking											      AS sub_off_ranking, 
    CURRENT_DATE()                                                            AS rec_captured_date
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number