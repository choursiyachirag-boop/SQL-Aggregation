use world;

## Q1.;

select * from city;

SELECT c.country_Name AS Country, COUNT(ID) AS Total_Cities
FROM Country c
JOIN City ci 
ON c.country_Code = ci.CountryCode
GROUP BY c.country_Name;

## Q2.;

select * from country;

SELECT Continent, COUNT(country_name) AS Total_Countries
FROM Country
GROUP BY Continent
HAVING COUNT(country_name) > 30;

## Q3.;

SELECT Region, SUM(country_pop) AS Total_Population
FROM Country
GROUP BY Region
HAVING SUM(country_Pop) > 200000000;

## Q4.;

SELECT Continent, AVG(GNP) AS Avg_GNP
FROM Country
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;


## Q5.;

select * FROM COUNTRYLANGUAGE;

SELECT c.Continent, COUNT(cl.Language) AS Official_Languages
FROM Country c
JOIN CountryLanguage cl 
ON c.country_Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY c.Continent;

## Q6.;

SELECT Continent,
       MAX(GNP) AS Max_GNP,
       MIN(GNP) AS Min_GNP
FROM Country
GROUP BY Continent;

## Q7.;

SELECT c.country_Name AS Country, AVG(city_Pop) AS Avg_City_Population
FROM Country c
JOIN City ci 
ON c.country_Code = ci.CountryCode
GROUP BY c.country_Name
ORDER BY Avg_City_Population DESC
LIMIT 1;

## Q8.;

SELECT c.Continent, AVG(city_pop) AS Avg_City_Population
FROM Country c
JOIN City ci 
ON c.country_Code = ci.CountryCode
GROUP BY c.Continent
HAVING AVG(city_pop) > 200000;

## Q9.;

SELECT Continent,
       SUM(country_Pop) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy
FROM Country
GROUP BY Continent
ORDER BY Avg_Life_Expectancy DESC;



## Q10.;

SELECT Continent,
       AVG(LifeExpectancy) AS Avg_Life_Expectancy,
       SUM(country_pop) AS Total_Population
FROM Country
GROUP BY Continent
HAVING SUM(Country_Pop) > 200000000
ORDER BY Avg_Life_Expectancy DESC
LIMIT 3;