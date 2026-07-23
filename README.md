# The Global Journey of Soya Bean Production 🌱

**Analysed by Kushala Nuwanthi**  
MSc Environmental Science & Agricultural Food Production — University of Hohenheim  
DataCamp Certified Data Analyst Associate

# Project Overview
A SQL-based analysis of global soybean production using FAO data spanning 62 years.  
Commissioned as a strategic report for the German Federal Ministry of Food and Agriculture (BMELV). (As a practical assessment of the Kiron data analysis associate certification course)

## Key Questions Answered
- Which countries dominate global soybean production?
- Who are the yield efficiency leaders?
- How concentrated is global output? (HHI & Gini coefficient)
- Which countries show the highest yield volatility and supply risk?
- Who are the breakout growth stories since 2000?

## Key Findings
- Top 3 producers (USA, Brazil, Argentina) account for **>70% of global output**
- Global production shows very high inequality (**Gini ~0.94**)
- Argentina shows significant yield volatility — elevated supply risk for Germany
- Germany increased soybean production by **63,600 tons** in the last 5 years

## SQL Skills Demonstrated
- Multi-table JOINs with star schema (fact + 3 dimension tables)
- Window functions: `RANK()`, `LAG()`, `ROW_NUMBER()`, rolling averages
- CTEs (up to 4 chained CTEs in one query)
- Statistical measures: standard deviation, coefficient of variation
- Market concentration: Herfindahl-Hirschman Index (HHI)
- Inequality measure: Gini coefficient calculation in pure SQL
- Year-over-year % change, 5-year average comparisons
  
## Files
| File | Description |
|---|---|
| `01_mapping_giants.sql` | Top 10 producers by total volume |
| `02_yield_champions.sql` | Efficiency leaders by yield |
| `03_global_shift_over_time.sql` | How global production changed yearly |
| `04_yield_volatility.sql` | Risk analysis using coefficient of variation |
| `05_inequality_distribution.sql` | HHI & Gini coefficient |
| `06_country_spotlight.sql` | YoY changes: USA, Brazil, Argentina, Germany |
| `07_elements_tracked.sql` | Data exploration — what FAO measures |
| `08_breakout_growth.sql` | Biggest YoY jumps since 2000 |
| `09_share_of_global_pie.sql` | Each country's % of world production by year |
| `10_rolling_averages.sql` | 3-year rolling average of world production |
| `11_yearly_champions.sql` | Who led production each year |
| `12_most_improved_5yr.sql` | Countries that improved most over 5 years |
| `Strategic_Report_Germany_Soybeans.pdf` | Full strategic report submitted to assignment |

## Data Source
[UN Food and Agriculture Organization (FAO)](https://www.fao.org/faostat)
