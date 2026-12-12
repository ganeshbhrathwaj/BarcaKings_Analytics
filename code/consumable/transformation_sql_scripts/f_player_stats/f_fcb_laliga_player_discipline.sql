SELECT
    'football'                                                               AS sport,
    TRIM(sts.shirt_number)                                                   AS jersey_number,
    COALESCE(TRIM(sts.name), TRIM(sqd.title))                                AS player_name,
    stats_total_yellow_card                                                  AS yellow_card,
    stats_total_yellow_card_ranking                                          AS yellow_card_ranking,
    stats_total_red_card                                                     AS red_card,
    stats_total_red_card_ranking                                             AS red_card_ranking,
    stats_total_second_yellow                                                AS second_yellow,
    stats_total_second_yellow_ranking                                        AS second_yellow_ranking,
    stats_total_card                                                         AS card,
    stats_total_card_ranking                                                 AS card_ranking,
    stats_total_fouls                                                        AS fouls,
    stats_total_fouls_ranking                                                AS fouls_ranking,
    stats_total_hand_ball                                                    AS hand_ball,
    stats_total_hand_ball_ranking                                            AS hand_ball_ranking
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number;