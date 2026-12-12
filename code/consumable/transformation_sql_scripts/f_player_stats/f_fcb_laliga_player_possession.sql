SELECT
    'football'                                                                AS sport,
    TRIM(sts.shirt_number)                                                    AS jersey_number,
    COALESCE(TRIM(sts.name), TRIM(sqd.title))                                 AS player_name,
    stats_total_touches_in_opposition_box                                     AS touches_in_opposition_box,
    stats_total_touches_in_opposition_box_ranking                             AS touches_in_opposition_box_ranking,
    stats_total_dribbles_attempted                                            AS dribbles_attempted,
    stats_total_dribbles_attempted_ranking                                    AS dribbles_attempted_ranking,
    stats_total_won_contest                                                   AS won_contest,
    stats_total_won_contest_ranking                                           AS won_contest_ranking,
    stats_total_contest                                                       AS contest,
    stats_total_contest_ranking                                               AS contest_ranking,
    stats_total_was_fouled                                                    AS was_fouled,
    stats_total_was_fouled_ranking                                            AS was_fouled_ranking,
    stats_total_offside                                                       AS offside,
    stats_total_offside_ranking                                               AS offside_ranking
FROM
    workspace.bk_curated.fcb_players_stats sts
LEFT JOIN
    workspace.bk_curated.fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number;