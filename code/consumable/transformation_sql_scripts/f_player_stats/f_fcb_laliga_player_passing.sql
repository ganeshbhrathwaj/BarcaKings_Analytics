SELECT
    'football'                                                                AS sport,
    TRIM(sts.shirt_number)                                                    AS jersey_number,
    COALESCE(TRIM(sts.name),TRIM(sqd.title))                                  AS player_name ,
    stats_total_assists				                                          AS assists,
    stats_total_assists_ranking				                                  AS assists_ranking,
    stats_total_att_assist				                                      AS att_assist,
    stats_total_att_assist_ranking				                              AS att_assist_ranking,
    stats_total_pass				                                          AS pass,
    stats_total_pass_ranking				                                  AS pass_ranking,
    stats_total_accurate_pass				                                  AS accurate_pass,
    stats_total_accurate_pass_ranking				                          AS accurate_pass_ranking,
    stats_total_fwd_zone_pass				                                  AS fwd_zone_pass,
    stats_total_fwd_zone_pass_ranking				                          AS fwd_zone_pass_ranking,
    stats_total_accurate_fwd_zone_pass				                          AS accurate_fwd_zone_pass,
    stats_total_accurate_fwd_zone_pass_ranking				                  AS accurate_fwd_zone_pass_ranking,
    stats_total_accurate_back_zone_pass				                          AS accurate_back_zone_pass,
    stats_total_accurate_back_zone_pass_ranking				                  AS accurate_back_zone_pass_ranking,
    stats_total_crosses				                                          AS crosses,
    stats_total_crosses_ranking				                                  AS crosses_ranking,
    stats_total_accurate_cross				                                  AS accurate_cross,
    stats_total_accurate_cross_ranking				                          AS accurate_cross_ranking,
    stats_total_long_balls				                                      AS long_balls,
    stats_total_long_balls_ranking				                              AS long_balls_ranking,
    stats_total_accurate_long_balls				                              AS accurate_long_balls,
    stats_total_accurate_long_balls_ranking				                      AS accurate_long_balls_ranking
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number