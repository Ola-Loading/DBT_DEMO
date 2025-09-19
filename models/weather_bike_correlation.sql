WITH CTE AS (

select
t.*,
w.*
from {{ ref('trip_fact') }} t
left join {{ ref('weather_dimension') }} w
on t.TRIP_DATE = w.weather_date


order by TRIP_DATE desc

)

select
*
from CTE