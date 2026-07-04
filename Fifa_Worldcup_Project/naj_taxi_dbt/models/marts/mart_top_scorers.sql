with players as (
    select * from {{ ref('stg_player_stats') }}
),

teams as (
    select * from {{ ref('stg_teams') }}
)

select
    p.player_id,
    p.player_name,
    t.team_name,
    p.position,
    p.matches_played,
    p.goals,
    p.assists,
    p.goals + p.assists as goal_contributions,
    p.shots,
    p.shots_on_target,
    round(p.shots_on_target / nullif(p.shots, 0) * 100, 1) as shot_accuracy_pct,
    p.average_rating
from players p
left join teams t on p.team_id = t.team_id
where p.goals > 0
order by p.goals desc, p.assists desc
