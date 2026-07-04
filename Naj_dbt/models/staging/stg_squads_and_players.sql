with source as (
    select * from {{ source('raw_data', 'WC_SQUADS_AND_PLAYERS') }}
),
renamed as (
    select
        "player_id" as player_id,
        "team_id" as team_id,
        "player_name" as player_name,
        "position" as position,
        "club_team" as club_team,
        "market_value_eur" as market_value_eur,
        "caps" as caps,
        "date_of_birth" as date_of_birth,
        "height_cm" as height_cm,
        "goals" as goals
    from source
)
select * from renamed
