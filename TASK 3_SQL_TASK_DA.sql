select * from walmart;
#WHERE use
SELECT * FROM walmart WHERE Holiday_Flag=1;
SELECT * FROM walmart WHERE Weekly_Sales>1000000;
SELECT * FROM walmart WHERE ï»¿Store=5;
#ORDER BY
SELECT ï»¿Store,Date,Weekly_Sales FROM walmart ORDER BY Weekly_Sales DESC;
SELECT * FROM walmart ORDER BY Temperature ASC;
#LIMIT
SELECT * FROM walmart ORDER BY Weekly_Sales DESC LIMIT 10;
SELECT * FROM walmart LIMIT 5;
# AS (Alias)
SELECT  ï»¿Store AS Store_ID,Weekly_Sales AS Sales,Holiday_Flag AS Holiday FROM walmart;

# GROUP BY + Aggregate
SELECT ï»¿Store,SUM(Weekly_Sales) AS Total_Sales FROM walmart GROUP BY ï»¿Store ORDER BY Total_Sales DESC;
SELECT  ï»¿Store,AVG(Weekly_Sales) AS Avg_Sales FROM walmart GROUP BY  ï»¿Store ORDER BY Avg_Sales DESC;
SELECT ï»¿Store,COUNT(*) AS Holiday_Weeks FROM walmart WHERE Holiday_Flag=1 GROUP BY ï»¿Store;
# DATE FUNCTIONS
UPDATE walmart SET Date=STR_TO_DATE(Date,'%d-%m-%Y');
#Month-wise sales
SELECT MONTH(Date) AS Month,SUM(Weekly_Sales) AS Total_Sales FROM walmart GROUP BY Month ORDER BY Month;
# Year-wise sales
SELECT YEAR(Date) AS Year,SUM(Weekly_Sales) AS Total_Sales FROM walmart GROUP BY Year ORDER BY Year;
# Day-name average sales
SELECT DAYNAME(Date) AS Day,AVG(Weekly_Sales) AS Avg_Sales FROM walmart GROUP BY Day;
## JOIN #
# Walmart has 1 table, we create store_info
CREATE TABLE weather_details (Date DATE,Weather VARCHAR(20),Humidity INT,Wind_Speed INT,Rainfall FLOAT,Season VARCHAR(20));
# Insert sample data
INSERT INTO weather_details VALUES 
('2010-02-05','Clear',40,8,0,'Winter'),
('2010-02-12','Rain',60,12,5.2,'Winter'),
('2010-02-19','Cloudy',55,10,0,'Winter'),
('2010-02-26','Sunny',30,6,0,'Winter'),
('2010-03-05','Clear',45,9,0,'Spring');
# NOW ALL JOIN QUERIES
# INNER JOIN
SELECT w.Date, w.Weekly_Sales, w.Temperature,
       d.Weather, d.Humidity, d.Season
FROM walmart w
INNER JOIN weather_details d ON w.Date = d.Date;
#LEFT JOIN
SELECT w.Date, w.Weekly_Sales, w.Fuel_Price,
       d.Weather, d.Rainfall
FROM walmart w
LEFT JOIN weather_details d ON w.Date = d.Date;
# RIGHT JOIN
SELECT w.Date, w.Weekly_Sales, 
       d.Weather, d.Season
FROM walmart w
RIGHT JOIN weather_details d ON w.Date = d.Date;
# FULL OUTER JOIN
SELECT w.Date, w.Weekly_Sales, d.Weather, d.Season
FROM walmart w LEFT JOIN weather_details d ON w.Date = d.Date
UNION
SELECT w.Date, w.Weekly_Sales, d.Weather, d.Season
FROM walmart w RIGHT JOIN weather_details d ON w.Date = d.Date;
# JOIN + WHERE
SELECT w.Date, w.Weekly_Sales, d.Weather
FROM walmart w
INNER JOIN weather_details d ON w.Date = d.Date
WHERE d.Weather = 'Rain';
# JOIN + ORDER BY
SELECT w.Date, w.Weekly_Sales, d.Weather
FROM walmart w
INNER JOIN weather_details d ON w.Date = d.Date
ORDER BY w.Weekly_Sales DESC LIMIT 10;
# JOIN + GROUP
SELECT d.Weather, SUM(w.Weekly_Sales) AS Total_Sales
FROM walmart w
INNER JOIN weather_details d ON w.Date = d.Date
GROUP BY d.Weather ORDER BY Total_Sales DESC;
 












