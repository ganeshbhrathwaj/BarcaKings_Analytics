SELECT
    'football'                                                               AS sport,
    TRIM(sts.shirt_number)                                                   AS jersey_number,
    COALESCE(TRIM(sts.name), TRIM(sqd.title))                                AS player_name,
    stats_total_tackle                                                       AS tackle,
    stats_total_tackle_ranking                                               AS tackle_ranking,
    stats_total_won_tackle                                                   AS won_tackle,
    stats_total_won_tackle_ranking                                           AS won_tackle_ranking,
    stats_total_tackle_pct                                                   AS tackle_pct,
    stats_total_tackle_pct_ranking                                           AS tackle_pct_ranking,
    stats_total_interception                                                 AS interception,
    stats_total_interception_ranking                                         AS interception_ranking,
    stats_total_clearance                                                    AS clearance,
    stats_total_clearance_ranking                                            AS clearance_ranking,
    stats_total_effective_clearance                                          AS effective_clearance,
    stats_total_effective_clearance_ranking                                  AS effective_clearance_ranking,
    stats_total_attempts_conceded_ibox                                        AS attempts_conceded_ibox,
    stats_total_attempts_conceded_ibox_ranking                               AS attempts_conceded_ibox_ranking,
    stats_total_attempts_conceded_obox                                        AS attempts_conceded_obox,
    stats_total_attempts_conceded_obox_ranking                               AS attempts_conceded_obox_ranking,
    stats_total_goals_conceded                                               AS goals_conceded,
    stats_total_goals_conceded_ranking                                       AS goals_conceded_ranking,
    stats_total_clean_sheet                                                  AS clean_sheet,
    stats_total_clean_sheet_ranking                                          AS clean_sheet_ranking
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number;