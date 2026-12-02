select
    t.trip_id,
    t.pickup_datetime::date as pickup_date,
    t.pickup_datetime,
    t.dropoff_datetime,
    t.vendor_id,
    t.passenger_count,
    t.trip_distance,
    t.payment_type,
    t.fare_amount,
    t.tip_amount,
    t.total_amount,
    pickup.location_key as pickup_location_key,
    dropoff.location_key as dropoff_location_key
from {{ ref('stg_yellow_taxi_trips') }} as t
left join {{ ref('dim_locations') }} as pickup
    on t.pickup_location_id = pickup.location_key
left join {{ ref('dim_locations') }} as dropoff
    on t.dropoff_location_id = dropoff.location_key
