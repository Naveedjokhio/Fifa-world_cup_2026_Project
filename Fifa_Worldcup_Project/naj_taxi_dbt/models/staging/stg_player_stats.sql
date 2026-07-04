with source as (
    select * from {{ source('raw_data', 'WC_PLAYER_STATS') }}
),
renamed as (
    select
        "player_id" as player_id,
        "player_name" as player_name,
        "team_id" as team_id,
        "position" as position,
        "matches_played" as matches_played,
        "matches_started" as matches_started,
        "minutes_played" as minutes_played,
        "goals" as goals,
        "assists" as assists,
        "shots" as shots,
        "shots_on_target" as shots_on_target,
        "yellow_cards" as yellow_cards,
        "red_cards" as red_cards,
        "penalty_goals" as penalty_goals,
        "own_goals" as own_goals,
        "clean_sheets" as clean_sheets,
        "saves" as saves,
        "goals_conceded" as goals_conceded,
        "average_rating" as average_rating,
        "data_source" as data_source,
        "last_verified" as last_verified
    from source
)
select * from renamed
