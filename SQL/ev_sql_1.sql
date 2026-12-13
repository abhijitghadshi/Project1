CREATE DATABASE ev;
USE ev;

CREATE TABLE electric_vehicles (
    Vehicle_ID INT PRIMARY KEY,
    Make VARCHAR(100),
    Model VARCHAR(100),
    Year INT,
    Region VARCHAR(100),
    Vehicle_Type VARCHAR(50),
    Battery_Capacity_kWh DECIMAL(10,2),
    Battery_Health_Percent DECIMAL(5,2),
    Range_km INT,
    Charging_Power_kW DECIMAL(10,2)
);
SELECT COUNT(*) FROM electric_vehicles;
SELECT COUNT(*) AS total_vehicles
FROM electric_vehicles;
SELECT DISTINCT Make
FROM electric_vehicles;
SELECT AVG(Battery_Capacity_kWh) AS avg_battery_capacity
FROM electric_vehicles;
SELECT MAX(Range_km) AS maximum_range
FROM electric_vehicles;

SELECT Make, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY Make
ORDER BY total_vehicles DESC;
SELECT Region, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY Region;
SELECT Make, ROUND(AVG(Range_km),2) AS avg_range
FROM electric_vehicles
GROUP BY Make
ORDER BY avg_range DESC;
SELECT Vehicle_Type,ROUND(AVG(Battery_Health_Percent),2) AS avg_health
FROM electric_vehicles
GROUP BY Vehicle_Type;
SELECT Make, Model, Range_km
FROM electric_vehicles
ORDER BY Range_km DESC
LIMIT 10;

SELECT Make, AVG(Range_km) AS avg_range
FROM electric_vehicles
GROUP BY Make
HAVING AVG(Range_km) > 400;
SELECT Make, Model, Range_km,DENSE_RANK() 
OVER (ORDER BY Range_km DESC) AS range_rank
FROM electric_vehicles;
SELECT Make,
    ROUND(AVG(Battery_Capacity_kWh),2) AS avg_capacity,
    ROUND(AVG(Range_km),2) AS avg_range
FROM electric_vehicles
GROUP BY Make
ORDER BY avg_range DESC;
SELECT Make, Model, Battery_Health_Percent
FROM electric_vehicles
WHERE Battery_Health_Percent > 90
ORDER BY Battery_Health_Percent DESC;
SELECT Year, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY Year
ORDER BY Year;