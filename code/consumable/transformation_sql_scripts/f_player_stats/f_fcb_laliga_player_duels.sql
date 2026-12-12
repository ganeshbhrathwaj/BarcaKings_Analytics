SELECT
    'football'                                                                AS sport,
    TRIM(sts.shirt_number)                                                    AS jersey_number,
    COALESCE(TRIM(sts.name), TRIM(sqd.title))                                 AS player_name,
    stats_total_duels_won                                                     AS duels_won,
    stats_total_duels_won_ranking                                             AS duels_won_ranking,
    stats_total_aerial_won                                                    AS aerial_won,
    stats_total_aerial_won_ranking                                            AS aerial_won_ranking,
    stats_total_duels_lost                                                    AS duels_lost,
    stats_total_duels_lost_ranking                                            AS duels_lost_ranking,
    stats_total_aerial_lost                                                   AS aerial_lost,
    stats_total_aerial_lost_ranking                                           AS aerial_lost_ranking,
    stats_total_challenge_lost                                                AS challenge_lost,
    stats_total_challenge_lost_ranking                                        AS challenge_lost_ranking
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number;