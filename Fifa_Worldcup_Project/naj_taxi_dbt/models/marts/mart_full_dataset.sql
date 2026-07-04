with matches as (
    select * from {{ ref('stg_matches') }}
),

teams_home as (
    select team_id as home_team_id, team_name as home_team_name, fifa_code as home_fifa_code,
           group_letter as home_group, confederation as home_confederation,
           elo_rating as home_elo_rating
    from {{ ref('stg_teams') }}
),

teams_away as (
    select team_id as away_team_id, team_name as away_team_name, fifa_code as away_fifa_code,
           elo_rating as away_elo_rating
    from {{ ref('stg_teams') }}
),

venues as (
    select * from {{ ref('stg_venues') }}
),

stages as (
    select * from {{ ref('stg_tournament_stages') }}
),

referees as (
    select * from {{ ref('stg_referees') }}
),

team_stats as (
    select * from {{ ref('stg_match_team_stats') }}
)

select
    m.match_id,
    m.match_date,
    m.kickoff_time_utc,
    s.stage_name,
    s.is_knockout,
    th.home_team_name,
    th.home_fifa_code,
    th.home_group,
    th.home_confederation,
    th.home_elo_rating,
    ta.away_team_name,
    ta.away_fifa_code,
    ta.away_elo_rating,
    m.home_score,
    m.away_score,
    m.home_xg,
    m.away_xg,
    m.status,
    v.stadium_name,
    v.city,
    v.country as venue_country,
    v.capacity,
    r.referee_name,
    r.country as referee_country,
    hts.possession_pct as home_possession_pct,
    hts.total_shots as home_total_shots,
    hts.shots_on_target as home_shots_on_target,
    hts.corners as home_corners,
    hts.fouls as home_fouls,
    ats.possession_pct as away_possession_pct,
    ats.total_shots as away_total_shots,
    ats.shots_on_target as away_shots_on_target,
    ats.corners as away_corners,
    ats.fouls as away_fouls
from matches m
left join teams_home th on m.home_team_id = th.home_team_id
left join teams_away ta on m.away_team_id = ta.away_team_id
left join venues v on m.venue_id = v.venue_id
left join stages s on m.stage_id = s.stage_id
left join referees r on m.referee_id = r.referee_id
left join team_stats hts on m.match_id = hts.match_id and m.home_team_id = hts.team_id
left join team_stats ats on m.match_id = ats.match_id and m.away_team_id = ats.team_id
order by m.match_date, m.kickoff_time_utc