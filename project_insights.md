# Project Insights: Electric Vehicle Data Analysis

Based on 3,000 vehicle records (model years 2015–2024). The data appears synthetic, so these findings show the analysis approach rather than real market behaviour.

## Summary
| Metric | Value |
|---|---|
| Total vehicles | 3,000 |
| Average battery capacity | 74.81 kWh |
| Average driving range | 374 km (121–713 km) |
| Average battery health | 85% |
| Average charging power | 129.3 kW |

## Business questions and findings

### 1. What is most closely linked to driving range?
Battery capacity (correlation 0.94). Battery health and charging power show almost no linear relationship with range or with battery capacity.

**Recommendation:** when range matters most, compare battery capacity first.

### 2. Which manufacturer performs best?
BMW has the highest average range (386 km) and Volkswagen the lowest (361 km). Tesla has the highest average battery health (86%). The gaps are small.

**Recommendation:** do not choose a manufacturer from these averages alone.

### 3. How are vehicles spread across regions?
| Region | Vehicles |
|---|---|
| Australia | 794 |
| Asia | 747 |
| North America | 740 |
| Europe | 719 |

The spread is fairly even. These are record counts, not sales figures.

### 4. Does vehicle type affect range?
Only slightly. Sedans average 383 km, SUVs 377 km, trucks 371 km and hatchbacks 367 km.

### 5. Do newer vehicles have healthier batteries or longer range?
No clear trend appears. Yearly average battery health stays near 84–85%, and average range moves between about 357 and 383 km. Real batteries usually degrade with age, which is another sign the data is synthetic.

### 6. How many vehicles are above average on all three measures?
350 vehicles (about 12%) are above average in range, battery health and charging power.

**Recommendation:** use this group as a shortlist for further comparison.

## Limitations
- The data source and collection method are not documented.
- Some make, model and vehicle type combinations are unrealistic.
- There is no price, sales or mileage data.
- Correlation does not prove cause.

## Next steps
- Use a documented real-world dataset.
- Add price data to compare range per rupee.
- Add CTEs and `PARTITION BY` queries, such as the top 3 models by range for each manufacturer.
