with source as (
    select * from {{ source('raw_data', 'WC_MATCHES_DETAILED') }}
),
renamed as (
    select
        "match_id" as match_id,
        "date" as match_date,
        "kickoff_time_utc" as kickoff_time_utc,
        "stage_name" as stage_name,
        "stadium_name" as stadium_name,
        "city" as city,
        "country" as country,
        "home_team_name" as home_team_name,
        "home_fifa_code" as home_fifa_code,
        "away_team_name" as away_team_name,
        "away_fifa_code" as away_fifa_code,
        "home_score" as home_score,
        "away_score" as away_score,
        "status" as status,
        "home_xg" as home_xg,
        "away_xg" as away_xg,
        "home_goalkeeper" as home_goalkeeper,
        "away_goalkeeper" as away_goalkeeper,
        "player_of_the_match_name" as player_of_the_match_name,
        "referee_name" as referee_name
    from source
)
select * from renamed
