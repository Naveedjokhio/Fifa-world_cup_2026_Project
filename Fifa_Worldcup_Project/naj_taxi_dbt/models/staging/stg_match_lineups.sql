with source as (
    select * from {{ source('raw_data', 'WC_MATCH_LINEUPS') }}
),
renamed as (
    select
        "lineup_id" as lineup_id,
        "match_id" as match_id,
        "player_id" as player_id,
        "team_id" as team_id,
        "is_starting_xi" as is_starting_xi,
        "tactical_position" as tactical_position,
        "minutes_played" as minutes_played
    from source
)
select * from renamed
