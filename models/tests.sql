select * from {{ source('demo', 'weather') }}
limit 10;

select * from {{ source('bikes', 'citybike_table') }}
limit 10;