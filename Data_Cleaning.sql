select * from worldlifexpectancy;


# DATA CLEANING

select * from (select row_id,country,year,row_number() over(partition by country,year) as dup 
from worldlifexpectancy) as Row_table where dup > 1 ;

-- Cleaning duplicate data
Delete from worldlifexpectancy
where row_id in(select row_id from (select row_id,country,year,row_number() over(partition by country,year) as dup 
from worldlifexpectancy) as Row_table where dup > 1 );

select distinct(status) 
from worldlifexpectancy
where status<>  '';

select distinct(country) 
from worldlifexpectancy
where status = 'developing';

UPDATE worldlifexpectancy
SET status = 
  CASE
    WHEN status = 'developing' THEN 'Developing'
    WHEN status IS NULL OR TRIM(status) = '' THEN 'Developing'
    ELSE status
  END;

select * from worldlifexpectancy
where lifeexpectancy ='';

select country , year ,lifeexpectancy from worldlifexpectancy
;
# Exploratory Data Analysis
select country , min(lifeexpectancy),max(lifeexpectancy),round(max(lifeexpectancy)-min(lifeexpectancy)) as life_increased
from worldlifexpectancy 
group by country
having min(lifeexpectancy) <> 0 and max(lifeexpectancy) <> 0
order by life_increased desc;

select country, round(avg(lifeexpectancy),1) as life_exp,round(avg(GDP),1) as GDP
 from worldlifexpectancy
 group by country
 having life_exp > 0
 and GDP > 0
 order by GDP desc;
 
 select 
 sum(case when GDP >= 1500 then 1 else 0 end ) as high_gdp,
 Avg(case when GDP >= 1500 then lifeexpectancy else null end ) as high_life_exp,
 sum(case when GDP <= 1500 then 1 else 0 end ) as low_gdp,
 Avg(case when GDP <= 1500 then lifeexpectancy else null end ) as low_life_exp
 from worldlifexpectancy;
 
 
select country,round(avg(lifeexpectancy),1) as life_exp ,
round(avg(BMI),1) as BMI
from worldlifexpectancy
group by country 
having life_exp > 0
and BMI > 0
order by Bmi asc;


select country, year, lifeexpectancy , adultmortality 
,sum(adultmortality) over(partition by country order by year) as Rolling_year
from worldlifexpectancy where country like '%United%';