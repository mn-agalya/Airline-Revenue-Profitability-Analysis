CREATE DATABASE Airline_Analytics;
USE Airline_Analytics;
SHOW DATABASES;
SHOW TABLES;
SELECT * FROM `airline_route_profitability cleaned`LIMIT 10;
SELECT COUNT(*) AS Total_Records
FROM `airline_route_profitability cleaned`;
SELECT SUM(Total_Revenue) AS Total_Revenue
FROM `airline_route_profitability cleaned`;
SELECT SUM(Fuel_Cost + Crew_Cost + Maintenance_Cost + Catering_Cost + Handling_Cost) AS Total_Cost
FROM `airline_route_profitability cleaned`;
SELECT SUM(Total_Revenue - (Fuel_Cost + Crew_Cost + Maintenance_Cost + Catering_Cost + Handling_Cost)) AS Total_Profit
FROM `airline_route_profitability cleaned`;
SELECT ROUND(SUM(Total_Revenue - (Fuel_Cost + Crew_Cost + Maintenance_Cost + Catering_Cost + Handling_Cost))/ SUM(Total_Revenue) * 100, 2) AS Profit_Margin_Percentage
FROM `airline_route_profitability cleaned`;
SELECT
Origin,
Destination,
SUM(Total_Revenue) AS Route_Revenue
FROM `airline_route_profitability cleaned`
GROUP BY Origin, Destination
ORDER BY Route_Revenue DESC;
SELECT
Airline,
SUM(Total_Revenue - (Fuel_Cost + Crew_Cost + Maintenance_Cost + Catering_Cost + Handling_Cost)) AS Total_Profit
FROM `airline_route_profitability cleaned`
GROUP BY Airline
ORDER BY Total_Profit DESC;
DESCRIBE `airline_route_profitability cleaned`;
SELECT
Route,
SUM(Total_Revenue) AS Total_Revenue,
SUM(Total_Cost) AS Total_Cost,
SUM(Profit) AS Total_Profit
FROM `airline_route_profitability cleaned`
GROUP BY Route
ORDER BY Total_Profit DESC;
SELECT
DATE_FORMAT(STR_TO_DATE(Flight_Date, '%Y-%m-%d'), '%Y-%m') AS Revenue_Month,
ROUND(SUM(Total_Revenue), 2) AS Monthly_Revenue
FROM `airline_route_profitability cleaned`
GROUP BY Revenue_Month
ORDER BY Revenue_Month;
SELECT
Demand_Level,
COUNT(*) AS Total_Flights,
ROUND(SUM(Total_Revenue), 2) AS Total_Revenue,
ROUND(SUM(Profit), 2) AS Total_Profit
FROM `airline_route_profitability cleaned`
GROUP BY Demand_Level
ORDER BY Total_Revenue DESC;
SELECT
Season,
COUNT(*) AS Total_Flights,
ROUND(SUM(Total_Revenue), 2) AS Total_Revenue,
ROUND(SUM(Profit), 2) AS Total_Profit
FROM `airline_route_profitability cleaned`
GROUP BY Season
ORDER BY Total_Profit DESC;
SELECT
Aircraft_Type,
COUNT(*) AS Total_Flights,
ROUND(SUM(Total_Revenue), 2) AS Total_Revenue,
ROUND(SUM(Profit), 2) AS Total_Profit
FROM `airline_route_profitability cleaned`
GROUP BY Aircraft_Type
ORDER BY Total_Profit DESC;
SELECT
ROUND(AVG(Load_Factor), 2) AS Average_Load_Factor,
MAX(Load_Factor) AS Highest_Load_Factor,
MIN(Load_Factor) AS Lowest_Load_Factor
FROM `airline_route_profitability cleaned`;
SELECT
`ï»¿Flight_Number`,
Origin,
Destination,
Total_Revenue,
Total_Cost,
Profit,
Profit_Margin
FROM `airline_route_profitability cleaned`
ORDER BY Profit DESC
LIMIT 10;
SELECT
`ï»¿Flight_Number`,
Origin,
Destination,
Total_Revenue,
Total_Cost,
Profit
FROM `airline_route_profitability cleaned`
WHERE Profit < 0
ORDER BY Profit ASC;
SELECT
COUNT(*) AS Total_Flights,
SUM(Passengers) AS Total_Passengers,
ROUND(SUM(Total_Revenue), 2) AS Total_Revenue,
ROUND(SUM(Total_Cost), 2) AS Total_Cost,
ROUND(SUM(Profit), 2) AS Total_Profit,
ROUND(AVG(Profit_Margin), 2) AS Average_Profit_Margin
FROM `airline_route_profitability cleaned`;
SELECT
    Route,
    SUM(Total_Revenue) AS Total_Revenue,
    SUM(Total_Cost) AS Total_Cost,
    SUM(Profit) AS Total_Profit
FROM `airline_route_profitability cleaned`
GROUP BY Route
ORDER BY Total_Profit DESC;

