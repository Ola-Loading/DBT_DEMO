WITH BIKE as (

select
distinct
START_STATION_ID AS station_id,
start_station_name as station_name,
START_LATITUDE as station_lat,
START_LONGITUDE as station_lng

from {{ ref('stg_bike') }}
)

select
*
from BIKE