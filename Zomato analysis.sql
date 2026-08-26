create database ZomatoDB;
use ZomatoDB;

select * from main_fact;
select * from country;
select * from currency;

select count(*) from main_fact;
select count(*) from country;
select count(*) from currency;


SET SQL_SAFE_UPDATES = 0;

UPDATE main_fact
SET CleanDate = STR_TO_DATE(TRIM(Date), '%d-%m-%Y');

SET SQL_SAFE_UPDATES = 1;

SELECT Date, CleanDate
FROM main_fact
LIMIT 10;

ALTER TABLE main_fact DROP COLUMN cleanDate;
ALTER TABLE main_fact CHANGE CleanDate Date DATE;

ALTER TABLE Currency;
CHANGE `ï»¿Currency` Currency VARCHAR(100);

ALTER TABLE Currency
CHANGE `USD Rate` USD_Rate decimal(10,4);


SELECT 
    m.Currency,
    c.USD_Rate
FROM main_fact m
LEFT JOIN Currency c 
ON m.Currency = c.Currency
LIMIT 100
;

UPDATE Currency
SET Currency = 'Dollar($)'
WHERE Currency = 'Dollar ($)';

UPDATE Currency
SET Currency = 'Pounds(£)'
WHERE Currency = 'Pounds(Œ£)';


UPDATE Currency
SET Currency = 'Turkish Lira(TL)'
WHERE Currency = 'Turkish Lira (TL)';


SELECT 
    m.Currency,
    c.USD_Rate
FROM main_fact m
LEFT JOIN Currency c 
ON m.Currency = c.Currency
LIMIT 20;

select distinct currency from currency;
select distinct currency from main_fact;


ALTER TABLE main_fact;
CHANGE `ï»¿RestaurantID` RestaurantID VARCHAR(100);




FROM main_fact m
LEFT JOIN Country c 
ON m.CountryCode = c.Country_ID

LEFT JOIN Currency cu 
ON m.Currency = cu.Currency;

select * from main_fact;
select * from country;
select * from currency;


ALTER TABLE main_fact
CHANGE `ï»¿RestaurantID` restaurant_id INT;

ALTER TABLE main_fact
CHANGE `restaurant_id` Restaurant_ID INT;


ALTER TABLE currency
CHANGE `ï»¿CountryID` Country_id INT;


alter table country
change `ï»¿CountryId` Country_ID int;


CREATE VIEW zomato_final AS
SELECT 
    m.Restaurant_id,
    m.RestaurantName,
    c.CountryName,
    m.City,
    m.Cuisines,
    m.Has_Table_booking,
    m.Has_Online_delivery,
    m.Votes,
    m.Rating,

 m.Date,

    YEAR(m.Date) AS Year,
    MONTH(m.Date) AS Month,
    MONTHNAME(m.Date) AS Month_Name,

    m.Average_Cost_for_two * cu.USD_Rate AS AvgCost_USD,

    CASE 
        WHEN (m.Average_Cost_for_two * cu.USD_Rate) < 10 THEN 'Low'
        WHEN (m.Average_Cost_for_two * cu.USD_Rate) BETWEEN 10 AND 30 THEN 'Medium'
        ELSE 'High'
    END AS Price_Bucket,

   CASE 
        WHEN m.Rating < 2 THEN '1-2'
        WHEN m.Rating < 3 THEN '2-3'
        WHEN m.Rating < 4 THEN '3-4'
        ELSE '4-5'
    END AS Rating_Bucket

FROM main_fact m
LEFT JOIN Country c 
ON m.CountryCode = c.Country_ID

LEFT JOIN Currency cu 
ON m.Currency = cu.Currency;


select * from zomato_Final limit 10;
Select `date` from main_fact limit 10;
select user();

-- 1. Total Restaurants KPI--
SELECT 
COUNT(DISTINCT restaurant_id) AS total_restaurants
FROM main_fact;

-- 2. Restaurants by City

SELECT 
    city,
    COUNT(*) AS restaurant_count
FROM main_fact
GROUP BY city
ORDER BY restaurant_count DESC;

-- 3. Average Rating by City -- 

SELECT 
    city,
    AVG(rating) AS avg_rating
FROM main_fact
GROUP BY city
ORDER BY avg_rating DESC;


-- 4. Top 10 Restaurants by Rating -- 
SELECT 
    Restaurantname,
    city,
    rating
FROM main_fact
ORDER BY rating DESC
LIMIT 10;

-- 5. Cuisines Distribution --

SELECT 
    cuisines,
    COUNT(*) AS total
FROM main_fact
GROUP BY cuisines
ORDER BY total DESC;

-- 6. Year wise openings -- 

SELECT 
    YEAR(`date`) AS year,
    COUNT(*) AS new_restaurants
FROM main_fact
GROUP BY YEAR(`date`)
ORDER BY year;

select * from main_fact;


-- 7. year on Growth ( openings) --

WITH yearly_data AS (
    SELECT 
        `Year Opening` AS year_opening,
        COUNT(Restaurant_ID) AS total_restaurants
    FROM main_fact
    GROUP BY `Year Opening`
)

SELECT 
    year_opening,
    total_restaurants,

    LAG(total_restaurants) OVER (ORDER BY year_opening) AS prev_year,

    (total_restaurants - LAG(total_restaurants) OVER (ORDER BY year_opening)) AS growth

FROM yearly_data;




