with source as (
    select * from {{ source('raw_data', 'WC_MATCH_EVENTS') }}
),
renamed as (
    select
        "match_id" as match_id,
        "minute" as minute,
        "event_type" as event_type,
        "team_id" as team_id,
        "player_id" as player_id
    from source
)
select * from renamed