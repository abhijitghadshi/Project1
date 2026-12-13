# Electric Vehicle Data Analysis

Exploratory analysis of 3,000 electric vehicle records using Python, MySQL and Power BI, comparing range, battery health and charging power across manufacturers, regions and vehicle types.

![EV Dashboard](EV_Dashboard.png)

## Objectives
- Compare driving range and battery health across manufacturers
- Measure how battery capacity relates to driving range
- See how vehicles are spread across regions and vehicle types

## Tools
| Tool | Used for |
|---|---|
| Python (pandas, Matplotlib, Seaborn) | Data checks and EDA |
| MySQL | Aggregations, subqueries, window functions |
| Power BI | Interactive dashboard |

## Dataset
3,000 rows, 10 columns: `Vehicle_ID`, `Make`, `Model`, `Year` (2015–2024), `Region`, `Vehicle_Type`, `Battery_Capacity_kWh`, `Battery_Health_%`, `Range_km`, `Charging_Power_kW`.

The data has no missing values or duplicates. It contains unrealistic combinations (for example, a Nissan Leaf listed as an SUV), so treat the findings as a practice analysis, not real market insight.

## Key findings
- Battery capacity and driving range are strongly correlated (r = 0.94).
- Average range is 374 km. By manufacturer it varies only from about 361 km (Volkswagen) to 386 km (BMW).
- Average battery health is 85%, with little difference between manufacturers (84–86%).
- Ford has the most vehicles (323) and Kia the fewest (286).

## Project structure
```
├── 1.Dataset/                  raw and cleaned CSV files
├── 2.Python_data_cleaning_EDA/ Jupyter notebook
├── 3.SQL/                      table creation and analysis queries
└── EV_Dashboard.png            Power BI dashboard screenshot
```

## How to run
1. Clone the repository:
   ```
   git clone https://github.com/abhijitghadshi/Project1.git
   ```
2. Install the libraries:
   ```
   pip install pandas numpy matplotlib seaborn notebook
   ```
3. Open `2.Python_data_cleaning_EDA/ev_python.ipynb` and change the CSV path to `../1.Dataset/ev.csv`.
4. Run the table creation statements in `3.SQL/ev_sql_1.sql`, import `1.Dataset/ev_cleaned.csv` into `electric_vehicles` (map `Battery_Health_%` to `Battery_Health_Percent`), then run the queries.

## Author
[Abhijit Ghadshi](https://github.com/abhijitghadshi)
