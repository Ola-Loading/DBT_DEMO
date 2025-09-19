WITH daily_weather as (


select

date(time) as weather_date,
weather,
temp,
pressure,
humidity,
clouds

from {{ source('demo', 'weather') }}


),

daily_weather_agg as (

select
weather_date,
weather,
round(avg(temp),2) as avg_temp,
round(avg(pressure),2) as avg_pressure,
round(avg(humidity),2) as avg_humidity,
round(avg(clouds),2) as avg_clouds

from daily_weather

group by weather_date, weather

qualify ROW_NUMBER() OVER (PARTITION BY weather_date ORDER BY count(weather) desc) =1

),

weather_date_corrected as (
    
select
dateadd(year, 7, weather_date) as weather_date,
weather,
avg_temp,
avg_pressure,
avg_humidity,
avg_clouds

from
daily_weather_agg
)



select
*
from weather_date_corrected