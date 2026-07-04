with source as (
    select * from {{ source('raw_data', 'WC_VENUES') }}
),
renamed as (
    select
        "venue_id" as venue_id,
        "stadium_name" as stadium_name,
        "city" as city,
        "country" as country,
        "capacity" as capacity,
        "latitude" as latitude,
        "longitude" as longitude,
        "elevation_meters" as elevation_meters
    from source
)
select * from renamed
