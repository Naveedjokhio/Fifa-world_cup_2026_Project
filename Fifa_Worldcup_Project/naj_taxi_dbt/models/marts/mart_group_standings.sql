select
    group_letter,
    team_name,
    fifa_code,
    matches_played,
    wins,
    draws,
    losses,
    goals_scored,
    goals_conceded,
    goal_difference,
    points
from {{ ref('mart_team_performance') }}
where group_letter is not null
order by group_letter, points desc, goal_difference desc
