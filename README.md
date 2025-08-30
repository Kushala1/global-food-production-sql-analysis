# global-food-production-sql-analysis
This repository contains a collection of SQL queries exploring **global food production data** using a star-schema database.   The goal is to practice advanced SQL concepts — joins, aggregation, window functions, subqueries, and CTEs — while answering real-world style questions. 

## 📊 Database Schema  

The database follows a star schema with one fact table and supporting dimension tables:  

- **fact_production** → numerical data about production, yield, or area harvested  
- **dim_country** → country/region information  
- **dim_item** → type of crop (e.g., Wheat, Rice, Maize)  
- **dim_element** → measurement type (Production, Yield, Area Harvested)  

---

## 📘 Chapters & Exercises  

Each SQL file corresponds to a chapter/exercise:  

1. **Getting Started**  
   - Explore the list of food items.  

2. **Farming Nations**  
   - Find which countries produce wheat.  

3. **Yield Hunters**  
   - Compare agricultural efficiency by yield.  

4. **Who Produces the Most?**  
   - List the top 5 countries by total wheat production.  

5. **Yield Rankings**  
   - Rank maize yields across countries using `RANK()`.  

6. **Year-over-Year Change**  
   - Calculate annual % change in wheat production for the USA using `LAG()`.  

7. **Filtering on Aggregates**  
   - Find countries with wheat production over 10 million tonnes using `HAVING`.  

8. **Categorizing with CASE**  
   - Classify countries into Low, Medium, High wheat producers.  

9. **Subqueries for Insight**  
   - Find the year Germany had its highest wheat production.  

10. **Rolling Averages**  
    - Show Germany’s wheat production with a 3-year rolling average using window functions.  

---

## 🚀 Key SQL Skills Practiced  

- `JOIN` across multiple dimension tables  
- Aggregation with `SUM()`, `AVG()`, `MAX()`  
- Ranking with `RANK()` and `ROW_NUMBER()`  
- Year-over-year comparisons using `LAG()`  
- Rolling averages with window functions  
- Filtering with `HAVING`  
- Categorizing with `CASE WHEN`  
- Subqueries for isolating top values  

---

## 📂 Repo Structure  

food-production-sql-analysis/
├── chapter1_getting_started.sql # List all food items
├── chapter2_farming_nations.sql # Countries with wheat production
├── chapter3_yield_hunters.sql # Yield comparisons
├── chapter4_who_produces_the_most.sql # Top wheat producers
├── chapter5_yield_rankings.sql # Rank maize yields
├── chapter6_yoy_change.sql # Year-over-year production changes
├── chapter7_filtering_having.sql # Filtering aggregates with HAVING
├── chapter8_case_categorization.sql # Categorize countries by production level
├── chapter9_peak_production.sql # Peak production year for Germany
└── chapter10_rolling_averages.sql # 3-year rolling averages
