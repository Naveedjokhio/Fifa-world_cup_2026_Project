with source as (
    select * from {{ source('raw_data', 'WC_TEAMS') }}
),
renamed as (
    select
        "team_id" as team_id,
        "team_name" as team_name,
        "fifa_code" as fifa_code,
        "group_letter" as group_letter,
        "confederation" as confederation,
        "fifa_ranking_pre_tournament" as fifa_ranking_pre_tournament,
        "elo_rating" as elo_rating,
        "manager_name" as manager_name
    from source
)
select * from renamed
