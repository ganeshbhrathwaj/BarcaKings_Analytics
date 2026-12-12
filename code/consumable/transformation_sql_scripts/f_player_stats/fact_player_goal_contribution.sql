SELECT
    'football'                                                          AS sport,
    TRIM(sts.shirt_number)                                              AS jersey_number,
    COALESCE(TRIM(sts.name),TRIM(sqd.title))                            AS player_name ,
    stats_total_goals												    AS total_goals,
    stats_total_goals_ranking										    AS total_goals_ranking,
    stats_total_assists												    AS total_assists,
    stats_total_assists_ranking											AS total_assists_ranking,
    stats_total_att_ibox_goal											AS total_att_ibox_goal,
    stats_total_att_ibox_goal_ranking									AS total_att_ibox_goal_ranking,
    stats_total_att_obox_goal											AS total_att_obox_goal,
    stats_total_att_obox_goal_ranking									AS total_att_obox_goal_ranking,
    stats_total_att_pen_goal											AS total_att_pen_goal,
    stats_total_att_pen_goal_ranking									AS total_att_pen_goal_ranking,	
    stats_total_att_freekick_goal										AS total_att_freekick_goal,
    stats_total_att_freekick_goal_ranking								AS total_att_freekick_goal_ranking,
    stats_total_att_corner_goal											AS total_att_corner_goal,
    stats_total_att_corner_goal_ranking									AS total_att_corner_goal_ranking,
    stats_total_direct_setpiece_goals									AS total_direct_setpiece_goals,
    stats_total_direct_setpiece_goals_ranking							AS total_direct_setpiece_goals_ranking,
    stats_total_direct_corner_goals										AS total_direct_corner_goals,
    stats_total_direct_corner_goals_ranking								AS total_direct_corner_goals_ranking,
    stats_total_att_throw_goal											AS total_att_throw_goal,
    stats_total_att_throw_goal_ranking									AS total_att_throw_goal_ranking
FROM
    fcb_players_stats sts
LEFT JOIN
    fcb_full_squad sqd
    ON sqd.`metadata_shirt-number` = sts.shirt_number