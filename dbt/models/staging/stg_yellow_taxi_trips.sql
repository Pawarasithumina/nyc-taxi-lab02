select
    trip_id,
    vendor_id,
    pickup_datetime,
    dropoff_datetime,
    passenger_count,
    trip_distance,
    pickup_location_id,
    dropoff_location_id,
    payment_type,
    fare_amount,
    tip_amount,
    total_amount
from {{ source('raw', 'yellow_taxi_trips') }}
where pickup_datetime is not null
  and dropoff_datetime is not null
  and dropoff_datetime >= pickup_datetime
  and (trip_distance is null or trip_distance >= 0)
