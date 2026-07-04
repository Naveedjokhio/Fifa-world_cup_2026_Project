with source as (
    select * from {{ source('raw_data', 'WC_TOURNAMENT_STAGES') }}
),
renamed as (
    select
        "stage_id" as stage_id,
        "stage_name" as stage_name,
        "is_knockout" as is_knockout
    from source
)
select * from renamed
