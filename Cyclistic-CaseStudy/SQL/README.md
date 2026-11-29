# SQL Data Cleaning – Google BigQuery

SQL was used in Google BigQuery to perform data inspection, data quality assessment, cleaning, and post-cleaning validation.

## Files

| File | Description |
|---|---|
| `01_initial_data_inspection.sql` | Examines the dataset structure, column values, record counts, and data types. |
| `02_data_quality_checks.sql` | Identifies missing values, duplicate records, invalid timestamps, and unusual ride durations. |
| `03_data_cleaning.sql` | Removes duplicate records and trips with invalid timestamps, while retaining missing station information where appropriate. Calculates additional analytical fields. |
| `04_post_cleaning_validation.sql` | Validates the cleaned dataset and checks whether the identified data quality issues have been addressed. |

## Data Cleaning Process

The SQL workflow follows four main stages:

1. Initial Data Inspection
2. Data Quality Assessment
3. Data Cleaning
4. Post-Cleaning Validation

The final output is a cleaned dataset used as the input for further exploratory data analysis and in-depth analysis in Python.

## Tools & Technologies

- SQL
- Google BigQuery

## Purpose

The objective was to improve data quality, ensure consistency, and prepare a reliable dataset for subsequent analysis.
