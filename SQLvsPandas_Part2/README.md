# SQL vs. Pandas: Advanced Data Manipulation Techniques (Part 2)

## Project Overview

This project explores how advanced data manipulation and analytical tasks can be performed using **SQL and Pandas**. Building on the fundamentals covered in Part 1, this project focuses on more complex operations using economic and environmental indicators from the World Bank.

Using two datasets, it investigates the relationship between economic development and environmental sustainability while comparing SQL queries in **Google BigQuery** with Python operations in **Google Colab**.

The goal is to demonstrate how similar analytical problems can be solved using two different tools and understand their approaches, syntax, and capabilities.

## Tools & Technologies

- **SQL:** Google BigQuery
- **Python:** Google Colab
- **Libraries:** Pandas, NumPy

## Datasets

The project uses two World Bank datasets covering the period 2010–2024.

### 1. World Bank Development Dataset

Contains economic and demographic indicators, including:
- GDP per capita
- Population
- Life expectancy
- Unemployment rate
- Urban population

### 2. World Bank Environmental Dataset

Contains environmental indicators, including:
- CO₂ emissions per capita
- Fossil fuel consumption
- Renewable energy consumption

Both datasets contain country codes, country names and years, allowing them to be combined for further analysis.

## Topics Covered

The project compares the following operations in SQL and Pandas:

| Operation | SQL | Pandas |
|---|---|---|
| Combining datasets | JOIN | `merge()` |
| Filtering using another query | Subqueries | Intermediate DataFrames / filtering |
| Organizing complex queries | CTEs (`WITH`) | Intermediate DataFrames |
| Ranking within groups | Window functions (`RANK()`, `DENSE_RANK()`) | `groupby().rank()` |
| Reshaping data | `PIVOT()` | `pivot()` / `pivot_table()` |

## Project Structure

```text
SQL-vs-Pandas/
│
├── data/
│   ├── world_bank_development.csv
│   └── world_bank_environmental.csv
│
├── SQL/
│   └── SQLqueries.sql
│
├── Python/
│   └── PandasCode.ipynb
│
└── README.md
```

## Key Takeaways

- Understanding how SQL JOINs and Pandas `merge()` combine datasets.
- Using subqueries and intermediate DataFrames to filter data based on calculated benchmarks.
- Organizing complex analytical workflows with CTEs and intermediate DataFrames.
- Applying window functions and grouped ranking methods.
- Reshaping datasets using SQL `PIVOT()` and Pandas `pivot()`.

## Related Article

[**Medium Blog:** SQL vs. Pandas: Advanced Data Manipulation Techniques (Part 2)](https://medium.com/@bskky001/sql-vs-pandas-advanced-data-manipulation-techniques-part-2-5aee297b66d3?postPublishedType=repub)

[**Part 1:** SQL vs. Pandas: Comparing Data Manipulation Techniques](https://medium.com/@bskky001/sql-vs-pandas-comparing-data-manipulation-techniques-8cce1e405925)

---

This project is part of my ongoing effort to strengthen my SQL and Python skills through practical, data-driven projects.
