with source as (
    select * from {{ source('raw_data', 'WC_REFEREES') }}
),
renamed as (
    select
        "referee_id" as referee_id,
        "name" as referee_name,
        "country" as country,
        "avg_cards_per_game" as avg_cards_per_game
    from source
)
select * from renamed
