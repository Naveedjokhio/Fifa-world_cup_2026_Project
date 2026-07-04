with source as (
    select * from {{ source('raw_data', 'WC_MATCHES') }}
),
renamed as (
    select
        "match_id" as match_id,
        "date" as match_date,
        "kickoff_time_utc" as kickoff_time_utc,
        "stage_id" as stage_id,
        "venue_id" as venue_id,
        "home_team_id" as home_team_id,
        "away_team_id" as away_team_id,
        "home_score" as home_score,
        "away_score" as away_score,
        "status" as status,
        "home_xg" as home_xg,
        "away_xg" as away_xg,
        "referee_id" as referee_id,
        "player_of_the_match_id" as player_of_the_match_id
    from source
)
select * from renamed
