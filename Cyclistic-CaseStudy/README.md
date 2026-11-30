# Cyclistic Bike-Share Analysis

## Project Overview

This project analyzes historical bike-share data from Cyclistic, a fictional bike-sharing company based in Chicago. The objective is to understand how annual members and casual riders use Cyclistic bikes differently and identify opportunities to convert casual riders into annual members.

The project follows an end-to-end data analytics workflow, covering data preparation, data quality assessment, data cleaning, exploratory data analysis, visualization, and business recommendations.

## Business Task

Cyclistic's marketing team wants to increase annual memberships. To support this objective, the analysis explores differences in riding behaviour between casual riders and annual members.

**Business Question:**

How do annual members and casual riders use Cyclistic bikes differently?

## Dataset

- **Source:** Cyclistic historical bike-trip data
- **Analysis Period:** November 2025 – October 2026
- **Initial Dataset Size:** Approximately 6.3 million records
- **Data Format:** Monthly CSV files

The dataset contains individual trip records, including bike types, ride timestamps, start and end station information, geographic coordinates, and membership type.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data preparation and exploratory data analysis |
| Pandas & NumPy | Data manipulation and analysis |
| Google Colab | Python development environment |
| Google BigQuery (SQL) | Data inspection, quality assessment, cleaning, and validation |
| Tableau Public | Data visualization and dashboard development |

## Project Workflow

### 1. Data Preparation – Python

**File:** `Cyclistic_DataPreparation.ipynb`

The monthly CSV files were combined into a single CSV dataset using Python in Google Colab.

The preparation stage also included an initial inspection of the combined dataset to understand its structure, dimensions, and available variables.

### 2. Data Quality Assessment & Cleaning – SQL (Google BigQuery)

**SQL Scripts:**

| File | Description |
|---|---|
| `01_initial_data_inspection.sql` | Examining the dataset structure, column values, record counts, and data types. |
| `02_data_quality_checks.sql` | Checking for missing values, duplicate records, invalid timestamps, and unusual ride durations. |
| `03_data_cleaning.sql` | Removing duplicate records and trips with invalid timestamps, while retaining missing station information where appropriate. |
| `04_post_cleaning_validation.sql` | Verifying the cleaned dataset, checking record counts, and confirming that data quality issues had been addressed. |

The combined dataset was uploaded to Google BigQuery, where SQL was used to perform a structured data cleaning process.

Additional analytical fields, including ride duration and day of the week, were also calculated using SQL.

### 3. Exploratory Data Analysis – Python

**File:** `Cyclistic_DataAnalysis.ipynb`

The cleaned dataset was exported from BigQuery and analyzed using Python.

The analysis began with an overview of the dataset to understand the distribution of key variables, including:

- Membership type distribution
- Bike type distribution
- Day-of-week distribution
- Ride duration distribution
- Other relevant dataset characteristics

This initial exploration helped establish a better understanding of the data and informed the subsequent analysis.

### 4. In-Depth Analysis – Python

**File:** `Cyclistic_DataAnalysis.ipynb`

The main analysis focused on seven areas of riding behaviour:

1. **Ride Distribution:** Comparing the number and proportion of rides taken by members and casual riders.
2. **Bike Preferences:** Examining differences in classic and electric bike usage.
3. **Ride Duration:** Comparing average and median ride durations between rider groups.
4. **Weekly Riding Patterns:** Investigating how usage varies across days of the week.
5. **Hourly Riding Patterns:** Identifying differences in riding activity throughout the day.
6. **Monthly Riding Trends:** Exploring seasonal variations in usage.
7. **Estimated Distance:** Comparing straight-line distances between trip start and end coordinates.

### 5. Data Visualization – Tableau Public

[**Tableau Public**](https://public.tableau.com/app/profile/basak.kaya/viz/CyclisticRide-ShareAnalysis/CyclisticRide-ShareAnalysis)

Tableau Public was used to communicate the analytical findings through interactive dashboards.

The dashboards are organized into two main sections:

- **Usage Overview:** Ride distribution, bike preferences, average ride duration, and estimated distance.
- **Riding Patterns:** Weekly, hourly, and monthly usage trends.

### 6. Reporting & Presentation

The final stage of the project includes preparing a written analytical report and a presentation slide deck.

These deliverables will summarize the methodology, key findings, business implications, and recommendations for Cyclistic's marketing strategy.

## Key Findings

1. **Ride Distribution:** Annual members accounted for 64.42% of all rides, while casual riders accounted for 35.58%.

2. **Bike Preferences:** Both rider groups preferred electric bikes. The preference was stronger among casual riders (76.06%) than members (69.84%).

3. **Ride Duration:** Casual riders had a longer average ride duration (20.13 minutes) compared with annual members (12.26 minutes).

4. **Weekly Patterns:** Casual riders showed stronger weekend usage, particularly on Saturdays and Sundays. Members demonstrated a more consistent weekday riding pattern.

5. **Hourly Patterns:** Member rides were concentrated around afternoon commuting hours, with additional morning activity. Casual rides were more concentrated in the afternoon and evening.

6. **Monthly Trends:** Both groups showed higher usage during warmer months and lower usage during winter. Casual riders demonstrated stronger seasonal variation.

7. **Estimated Distance:** Members travelled slightly longer straight-line distances on average (2.22 km) than casual riders (2.14 km).

## Business Recommendations

Based on the differences identified between annual members and casual riders, three strategies are proposed to help Cyclistic increase annual membership conversions:

1. **Highlight Membership Benefits for Longer Rides**
   - Casual riders have a longer average ride duration (20.13 minutes) than annual members (12.26 minutes).
   - Communicate the potential financial and practical benefits of annual membership to casual riders whose usage patterns may make membership more cost-effective.
   - Provide cost comparisons between casual usage and annual membership at different usage frequencies.

2. **Target Casual Riders During Their Most Active Periods**
   - Casual riders show stronger weekend activity, particularly on Saturdays, and are more concentrated in the afternoon and evening.
   - Schedule targeted membership promotions around these periods to reach casual riders when they are most actively using the service.

3. **Introduce Seasonal Membership Campaigns**
   - Casual riding activity peaks during the warmer months, particularly July and August, with a more pronounced seasonal variation than among annual members.
   - Strengthen membership promotion efforts during peak riding months and emphasize the potential value of annual membership for customers who intend to ride regularly beyond the summer season.

*Note: These recommendations are based on observed trip-level usage patterns. Their effectiveness in increasing membership conversions would need to be evaluated through future campaigns and customer-level analysis.*

## Limitations

- The dataset contains trip-level records rather than customer-level annual usage histories.
- Individual customer behaviour and motivations cannot be determined from the available trip records.
- Missing station information limits some geographical analyses.
- Estimated distances are calculated using the Haversine formula and represent straight-line distances, not actual cycling routes.
- The analysis covers one 12-month period and does not establish long-term trends across multiple years.

## Conclusion

The analysis reveals distinct differences in how annual members and casual riders use Cyclistic bikes. Members demonstrate more consistent riding patterns, while casual riders show stronger weekend and seasonal usage and have longer average ride durations.

These findings provide a starting point for developing data-driven marketing strategies to encourage casual riders to consider annual memberships.

---

**Project Type:** Google Data Analytics Professional Certificate – Capstone Case Study  
**Focus Areas:** SQL, Python, Tableau, Data Preparation, Data Quality Assessment, Exploratory Data Analysis, Data Visualization, Business Analysis
