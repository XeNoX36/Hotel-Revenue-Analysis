with hotels as (
select * from table_2018
union
select * from table_2019
union
select * from table_2020
)
select arrival_date_year, hotel,
sum(cast((stays_in_week_nights+stays_in_weekend_nights)as numeric)*adr) as revenue 
from hotels
group by arrival_date_year, hotel; 


with hotels as (
select * from table_2018
union
select * from table_2019
union
select * from table_2020
)
select * from hotels
left join market_segment
on hotels.market_segment = market_segment.market_segment
left join meal_cost
on hotels.meal = meal_cost.meal