SELECT
    'football'                                                                AS sport,
    TRIM(sts.shirt_number)                                                    AS jersey_number,
    COALESCE(TRIM(sts.name), TRIM(sqd.title))                                 AS player_name,
    stats_total_saves_ranking                                                 AS saves_ranking,
    stats_total_big_chances_saved                                             AS big_chances_saved,
    stats_total_big_chances_saved_ranking                                     AS big_chances_saved_ranking,
    stats_total_saved_ibox_ranking                                            AS saved_ibox_ranking,
    stats_total_saved_obox_ranking                                            AS saved_obox_ranking,
    stats_total_good_high_claim_ranking                                       AS good_high_claim_ranking,
    stats_total_high_claim_ranking                                            AS high_claim_ranking,
    stats_total_punches_ranking                                               AS punches_ranking,
    stats_total_keeper_throws_ranking                                         AS keeper_throws_ranking,
    stats_total_accurate_keeper_throws_ranking                                AS accurate_keeper_throws_ranking
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number;