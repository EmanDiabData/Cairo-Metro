Create Database Cairo_Metro_Cleaned
USE Cairo_Metro_Cleaned;
select top 20 * from dbo.Cairo_Metro_Cleaned
select COUNT(*)as Total_Rows FROM dbo.Cairo_Metro_Cleaned

select count(distinct trip_id)
from dbo.Cairo_Metro_Cleaned;

select line_id, count(*) as Total_Trips,
AVG(delay_minutes)as Avg_Delay,
MAX(delay_minutes)as Max_Delay
from dbo.Cairo_Metro_Cleaned
GROUP BY line_id
ORDER BY Avg_Delay DESC;

select departure_hour,
COUNT(*)as Trips_count,
AVG(delay_minutes)as Avg_delay
FROM dbo.Cairo_Metro_Cleaned
GROUP BY departure_hour
ORDER BY Avg_delay DESC;

SELECT line_id,
direction,
count(*)as Total_Trips,
avg(cast(delay_minutes as float))as avg_Delay,
MAX(delay_minutes)as max_Delay
from dbo.Cairo_Metro_Cleaned
GROUP by line_id,direction
order by avg_Delay DESC;

Select YEAR(date)as trip_year,
MONTH(date)as trip_Month,
count(*)TOtal_Trips,
AVG(cast(delay_minutes as float))as avg_Delay
FROM dbo.Cairo_Metro_Cleaned
GROUP BY YEAR(date),MONTH(date)
ORDER BY trip_year,trip_Month;

select trip_id,
line_id,
date,
departure_hour,
direction,
delay_minutes
from dbo.Cairo_Metro_Cleaned as c
where delay_minutes>(
select avg(cast(delay_minutes AS float))
FROM dbo.Cairo_Metro_Cleaned
where line_id = c.line_id)
order by delay_minutes DESC;