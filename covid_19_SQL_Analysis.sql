create database covid_19;
use covid_19;
select * from covid_19_dataset;

-- which are the top 10 countries by total cases, and what are their total deaths ?
select Country,
sum(New_cases) as total_cases,
sum(New_deaths) as total_deaths
from covid_19_dataset
group by Country
order by total_cases desc
limit 10;

-- continent-wise total cases, total deaths and death rate
select Continent,
sum(New_cases) as total_cases,
sum(New_deaths) as total_deaths,
round(sum(New_deaths) * 100.0 / nullif(sum(New_cases), 0), 2) as death_rate_pct
from covid_19_dataset
where Continent is not null
group by Continent
order by total_cases desc;

-- what are the year-wise global cases and deaths ?
select 
year(date_reported) as year,
sum(New_cases) as total_cases,
sum(New_deaths) as total_deaths
from covid_19_dataset
where Continent is not null
group by year(date_reported)
order by year;

-- which week had the highest global new_cases (peak week)
select Date_reported, 
sum(New_cases) as global_cases
from covid_19_dataset
group by Date_reported
order by global_cases desc
limit 1;

-- which countries have a death rate higher than the global average death rate ?
select Country,
round(sum(New_deaths) * 100.0 / nullif(sum(New_cases),0), 2) as death_rate_pct
from covid_19_dataset
group by Country
having sum(New_deaths) * 100.0 / nullif(sum(New_cases), 0) > (select sum(New_deaths) * 100.0 / sum(New_cases) 
from covid_19_dataset)
order by death_rate_pct desc;

-- Month-over-month global cases with % growth (using a window function)
with monthly as (
select Date_format(Date_reported, '%Y-%m') as ym,
sum(New_cases) as cases
from covid_19_dataset
group by Date_format(Date_reported, '%Y-%m')
)
select ym, cases,
lag(cases) over (order by ym) as prev_month,
round((cases - lag(cases) over (order by ym)) * 100.0 / nullif(lag(cases) over (order by ym), 0), 2) as growth_pct
from monthly
order by ym;

-- rank contries by total cases within each WHO_region and show the top 3 of every region.
select * 
from (
select WHo_region, Country,
sum(New_cases) as total_cases,
rank() over (partition by WHO_region
order by sum(New_cases) desc) as rnk
from covid_19_dataset
where WHO_region is not null
group by WHO_region, Country) r
where rnk <= 3
order by WHO_region, rnk;

-- Data quality: list all rows with negative New_cases or New_deaths.
select Country, Date_reported, New_cases, New_deaths
from covid_19_dataset
where New_cases < 0 or New_deaths < 0
order by New_cases asc, New_deaths asc;

