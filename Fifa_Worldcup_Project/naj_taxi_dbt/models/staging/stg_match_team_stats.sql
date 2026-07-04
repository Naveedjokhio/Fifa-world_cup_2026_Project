with source as (
    select * from {{ source('raw_data', 'WC_MATCH_TEAM_STATS') }}
),
renamed as (
    select
        "match_id" as match_id,
        "team_id" as team_id,
        "possession_pct" as possession_pct,
        "total_shots" as total_shots,
        "shots_on_target" as shots_on_target,
        "corners" as corners,
        "fouls" as fouls,
        "offsides" as offsides,
        "saves" as saves,
        "player_of_the_match" as player_of_the_match,
        "data_source" as data_source,
        "last_updated" as last_updated
    from source
)
select * from renamed
