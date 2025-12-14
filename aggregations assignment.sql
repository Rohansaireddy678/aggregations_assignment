
-- Q 1}
select country.name as country_name,count(city.id) as number_of_cities
from country join city
on country.code = city.countrycode
group by country.code, country.name
order by number_of_cities desc;

-- Q 2}
select continent, count(code) as numberofcountries
from country
group by continent
having numberofcountries > 30;

-- Q 3}
select region, sum(population)
from country
group by region
having sum(population) > 200000000;

-- Q 4}
select avg(GNP) as average_gnp, continent
from country
group by continent
order by avg(GNP) desc
limit 5;

-- Q 5}
select count(countrylanguage.language) as total_spoken_languages,country.continent
from countrylanguage join country
on country.code = countrylanguage.countrycode
where countrylanguage.Isofficial = 'T'
group by country.continent
order by total_spoken_languages desc;

-- Q 6}
select max(GNP), min(GNP), continent
from country
group by continent
order by max(GNP) desc;

-- Q 7}
select countrycode,avg(population) as average_population
from city
group by countrycode
order by average_population desc
limit 1;

-- Q 8}
select country.continent, avg(city.population) as average_city_population
from country join city
on country.code = city.countrycode
group by country.continent
having average_city_population > 200000;

-- Q 9}
select sum(population), avg(lifeExpectancy) as avg_lifeExpectancy,continent
from country
group by continent
order by avg_lifeExpectancy desc;

-- Q 10}
select continent, avg(lifeExpectancy) as avg_lifeExpectancy, sum(population) as total_population
from country
group by continent
having  total_population > 200000000
order by avg_lifeExpectancy desc
limit 3;
