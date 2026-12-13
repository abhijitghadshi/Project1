USE ev;

SELECT
    e.Vehicle_ID,
    e.Make,
    e.Model,
    e.Vehicle_Type,
    e.Range_km
FROM electric_vehicles e
WHERE e.Range_km > (SELECT AVG(e2.Range_km)
    FROM electric_vehicles e2
    WHERE e2.Vehicle_Type = e.Vehicle_Type
);

SELECT Vehicle_ID,Make,Model,
    Battery_Capacity_kWh,
    Battery_Health_Percent,
    Range_km,
    Charging_Power_kW
FROM electric_vehicles
WHERE Range_km > (
    SELECT AVG(Range_km) FROM electric_vehicles
)
AND Battery_Health_Percent > (
    SELECT AVG(Battery_Health_Percent)
    FROM electric_vehicles
)
AND Charging_Power_kW > (
    SELECT AVG(Charging_Power_kW)
    FROM electric_vehicles
)
ORDER BY Range_km DESC;

SELECT Make,COUNT(*) AS Total_Vehicles
FROM electric_vehicles
GROUP BY Make
HAVING COUNT(*) > 100;

SELECT
    MAX(Range_km) AS Maximum_Range,MIN(Range_km) AS Minimum_Range,
    ROUND(AVG(Range_km), 2) AS Average_Range
FROM electric_vehicles;

SELECT Make,ROUND(AVG(Battery_Health_Percent), 2) AS Avg_Health
FROM electric_vehicles
GROUP BY Make
HAVING AVG(Battery_Health_Percent) >
       (SELECT AVG(Battery_Health_Percent)
        FROM electric_vehicles);