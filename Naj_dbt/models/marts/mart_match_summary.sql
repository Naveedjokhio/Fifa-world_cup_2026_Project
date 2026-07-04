with matches as (
    select * from {{ ref('stg_matches') }}
),

home_teams as (
    select team_id, team_name from {{ ref('stg_teams') }}
),

away_teams as (
    select team_id, team_name from {{ ref('stg_teams') }}
),

venues as (
    select * from {{ ref('stg_venues') }}
),

stages as (
    select * from {{ ref('stg_tournament_stages') }}
),

referees as (
    select * from {{ ref('stg_referees') }}
)

select
    m.match_id,
    m.match_date,
    m.kickoff_time_utc,
    s.stage_name,
    s.is_knockout,
    ht.team_name as home_team,
    at.team_name as away_team,
    m.home_score,
    m.away_score,
    m.home_xg,
    m.away_xg,
    m.status,
    v.stadium_name,
    v.city,
    v.country as venue_country,
    r.referee_name
from matches m
left join home_teams ht on m.home_team_id = ht.team_id
left join away_teams at on m.away_team_id = at.team_id
left join venues v on m.venue_id = v.venue_id
left join stages s on m.stage_id = s.stage_id
left join referees r on m.referee_id = r.referee_id
order by m.match_date, m.kickoff_time_utc
