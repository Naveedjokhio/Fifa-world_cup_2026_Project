with matches as (
    select * from {{ ref('stg_matches') }}
    where status = 'Completed'
),

teams as (
    select * from {{ ref('stg_teams') }}
),

home_results as (
    select
        home_team_id as team_id,
        match_id,
        home_score as goals_scored,
        away_score as goals_conceded,
        case when home_score > away_score then 1 else 0 end as win,
        case when home_score = away_score then 1 else 0 end as draw,
        case when home_score < away_score then 1 else 0 end as loss
    from matches
),

away_results as (
    select
        away_team_id as team_id,
        match_id,
        away_score as goals_scored,
        home_score as goals_conceded,
        case when away_score > home_score then 1 else 0 end as win,
        case when away_score = home_score then 1 else 0 end as draw,
        case when away_score < home_score then 1 else 0 end as loss
    from matches
),

combined as (
    select * from home_results
    union all
    select * from away_results
),

aggregated as (
    select
        team_id,
        count(match_id) as matches_played,
        sum(win) as wins,
        sum(draw) as draws,
        sum(loss) as losses,
        sum(goals_scored) as goals_scored,
        sum(goals_conceded) as goals_conceded,
        sum(goals_scored) - sum(goals_conceded) as goal_difference,
        (sum(win) * 3) + sum(draw) as points
    from combined
    group by team_id
)

select
    t.team_id,
    t.team_name,
    t.fifa_code,
    t.group_letter,
    t.confederation,
    t.fifa_ranking_pre_tournament,
    t.elo_rating,
    a.matches_played,
    a.wins,
    a.draws,
    a.losses,
    a.goals_scored,
    a.goals_conceded,
    a.goal_difference,
    a.points
from aggregated a
join teams t on a.team_id = t.team_id
order by a.points desc, a.goal_difference desc
