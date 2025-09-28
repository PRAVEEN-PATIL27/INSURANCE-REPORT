CREATE DATABASE insurance_db;

USE insurance_db;

CREATE TABLE insurance (
    age INT,
    sex VARCHAR(10),
    bmi FLOAT,
    children INT,
    smoker VARCHAR(5),
    region VARCHAR(20),
    charges FLOAT
);


-- Average charges of smokers vs non-smokers
select smoker,round(avg(charges),2) as AVGCHARGES
from insurance
group by smoker;

-- Find maximum and minimum BMI
select min(bmi) as MINBMI ,max(bmi) as MAXBMI
from  insurance;

-- Average charges by region
select region,round(avg(charges),2)as AVGCHARGES
from insurance 
group by region;

-- Charges by age group (10-year intervals)
select floor(age/10)*10 as AGEGROUP,round(avg(charges)) as AVGCHARGES
from 
insurance
group by agegroup;

-- Top 10 highest charges
select * 
from insurance 
order by charges desc
limit 10;

-- Compare average charges of male vs female smokers
select sex,round(avg(charges)) as AVGCHARGES
from insurance 
where smoker='yes'
group by sex;

-- Find how many insured people have more than 2 children
select * from 
insurance where
children > 2;

-- Find how many insured people have more than 2 children counts
SELECT COUNT(*) as TOTALCOUNT
FROM (
    SELECT * 
    FROM insurance 
    WHERE children > 2
) AS subquery;

-- Find correlation-like trends (age vs charges)
select floor(age/10)*10 as AGEGROUP,round(avg(charges)) as AVGCHARGES
from insurance 
group by age 
order by age ;

-- BMI categories: Underweight, Normal, Overweight, Obese
select 
	case
		when BMI<18.5 THEN 'UNDERWIEGHT'
		WHEN BMI BETWEEN 18.5 AND 24.9 THEN 'NORMAL'
		WHEN BMI BETWEEN 25 AND 29.9 THEN 'OVERWEIGHT'
		ELSE 'OBESE'
	END AS CATEGORY,
ROUND(AVG(CHARGES)) AS CHARGECATEGORY
FROM INSURANCE 
GROUP BY CATEGORY;

-- Highest paying region for smokers
SELECT REGION ,ROUND(AVG(CHARGES))AS AVGSMOKERS
FROM 
INSURANCE 
WHERE SMOKER='YES'
GROUP BY REGION 
ORDER BY AVGSMOKERS DESC;

-- Find if smoking + obesity increases charges
SELECT SMOKER,
case
	WHEN BMI>30 THEN 'OBESE'
    ELSE 'NOT OBESE'
END AS OBESECATEGORY,
ROUND(AVG(CHARGES)) AS AVGCHARGES
FROM INSURANCE 
WHERE SMOKER='YES'
group by SMOKER,OBESECATEGORY
ORDER BY AVGCHARGES DESC;

-- Rank top 5 people with highest charges per region
SELECT * 
FROM (
	SELECT REGION,SEX,CHARGES,AGE,
			RANK() OVER(PARTITION BY REGION ORDER BY CHARGES DESC) AS TOPCHARGES
	FROM INSURANCE
) T
WHERE TOPCHARGES<=5 ;
