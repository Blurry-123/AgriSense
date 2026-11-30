--Q1.What is the overall agricultural production and average crop yield across Odisha?
SELECT
    COUNT(DISTINCT "District") AS total_districts,
    COUNT(DISTINCT "Crop") AS total_crops,
    SUM("Production") AS total_production,
    ROUND(AVG("Yield")::numeric, 2) AS average_yield
FROM crop_data
WHERE "Production" IS NOT NULL
  AND "Yield" IS NOT NULL;
--Q2. Which crops contribute the most to Odisha's total agricultural production?
WITH crop_production AS (
    SELECT
        "Crop",
        SUM("Production") AS total_production
    FROM crop_data
    WHERE "Production" IS NOT NULL
    GROUP BY "Crop"
)
SELECT
    "Crop",
    ROUND(total_production::numeric, 2) AS total_production,
    ROUND(
        (total_production * 100.0 /
        SUM(total_production) OVER ())::numeric,
        2
    ) AS production_share_percentage
FROM crop_production
ORDER BY total_production DESC
LIMIT 10;
--Q3.Which crops have the highest average yield?
SELECT
    "Crop",
    ROUND(AVG("Yield")::numeric, 2) AS average_yield,
    COUNT(*) AS total_records
FROM crop_data
WHERE "Yield" IS NOT NULL
GROUP BY "Crop"
HAVING COUNT(*) >= 10
ORDER BY average_yield DESC
LIMIT 10;
--Q4. Which districts contribute the most to Odisha's agricultural production?
SELECT
    "District",
    SUM("Production") AS total_production,
    ROUND(AVG("Yield")::numeric, 2) AS average_yield
FROM crop_data
WHERE "Production" IS NOT NULL
GROUP BY "District"
ORDER BY total_production DESC
LIMIT 10;
--Q5. Which districts demonstrate the highest average crop yield?
SELECT
    "District",
    ROUND(AVG("Yield")::numeric, 2) AS average_yield,
    COUNT(*) AS total_records
FROM crop_data
WHERE "Yield" IS NOT NULL
GROUP BY "District"
HAVING COUNT(*) >= 10
ORDER BY average_yield DESC
LIMIT 10;
--Q6. Which crops are the major contributors to production in individual districts?
WITH district_crop_production AS (
    SELECT
        "District",
        "Crop",
        SUM("Production") AS total_production,
        RANK() OVER (
            PARTITION BY "District"
            ORDER BY SUM("Production") DESC
        ) AS crop_rank
    FROM crop_data
    WHERE "Production" IS NOT NULL
    GROUP BY "District", "Crop"
)
SELECT
    "District",
    "Crop",
    total_production
FROM district_crop_production
WHERE crop_rank = 1
ORDER BY total_production DESC;
--Q7. How has agricultural production changed over the years?
SELECT
    "Year_y" AS year,
    ROUND(SUM("Production")::numeric, 2) AS total_production,
    ROUND(AVG("Yield")::numeric, 2) AS average_yield
FROM crop_data
WHERE "Production" IS NOT NULL
  AND "Yield" IS NOT NULL
GROUP BY "Year_y"
ORDER BY "Year_y";
--Q8. Which agricultural seasons contribute the most to total production?
SELECT
    "Season",
    SUM("Production") AS total_production,
    ROUND(AVG("Yield")::numeric, 2) AS average_yield
FROM crop_data
WHERE "Production" IS NOT NULL
GROUP BY "Season"
ORDER BY total_production DESC;
--Q9. Which crops have experienced the highest production growth between consecutive years?
WITH yearly_production AS (
    SELECT
        "Crop",
        "Year_y" AS year,
        SUM("Production") AS total_production
    FROM crop_data
    WHERE "Production" IS NOT NULL
    GROUP BY "Crop", "Year_y"
),
production_growth AS (
    SELECT
        "Crop",
        year,
        total_production,
        LAG(total_production) OVER (
            PARTITION BY "Crop"
            ORDER BY year
        ) AS previous_year_production
    FROM yearly_production
)
SELECT
    "Crop",
    year,
    ROUND(total_production::numeric, 2) AS current_production,
    ROUND(previous_year_production::numeric, 2) AS previous_year_production,
    ROUND(
        ((total_production - previous_year_production) * 100.0 /
        NULLIF(previous_year_production, 0))::numeric,
        2
    ) AS growth_percentage
FROM production_growth
ORDER BY "Crop", year;
--Q10 – Average rainfall by district
SELECT
    "District",
    ROUND(AVG("Manual Daily Rainfall (mm)")::numeric, 2)
        AS average_daily_rainfall_mm,
    COUNT(*) AS total_observations
FROM rainfall_data
WHERE "Manual Daily Rainfall (mm)" IS NOT NULL
GROUP BY "District"
ORDER BY average_daily_rainfall_mm DESC;
--Q11. Is there an observable relationship between rainfall and crop yield?
SELECT
    CORR(
        "Average_Kharif_Rainfall",
        "Yield_Calculated"
    ) AS rainfall_yield_correlation
FROM ml_data;
--Q12. Which districts have the highest average crop yield and rainfall?
SELECT
    "District",
    ROUND(AVG("Average_Kharif_Rainfall")::numeric, 2)
        AS average_rainfall,
    ROUND(AVG("Yield_Calculated")::numeric, 3)
        AS average_yield
FROM ml_data
GROUP BY "District"
ORDER BY average_yield DESC;
--Q13. What is the distribution of crop yield across different crops in the ML dataset?
SELECT
    "Crop",
    COUNT(*) AS observations,
    ROUND(AVG("Yield_Calculated")::numeric, 4)
        AS average_yield,
    ROUND(MIN("Yield_Calculated")::numeric, 4)
        AS minimum_yield,
    ROUND(MAX("Yield_Calculated")::numeric, 4)
        AS maximum_yield
FROM ml_data
GROUP BY "Crop"
ORDER BY average_yield DESC;
--Q14. Which districts have the highest number of observations in the ML dataset?
SELECT
    "District",
    COUNT(*) AS total_observations,
    COUNT(DISTINCT "Crop") AS number_of_crops,
    COUNT(DISTINCT "Year_Start") AS number_of_years
FROM ml_data
GROUP BY "District"
ORDER BY total_observations DESC;
--Q15. How is the ML dataset distributed across different years?
SELECT
    "Year_Start",
    COUNT(*) AS total_observations,
    COUNT(DISTINCT "District") AS districts_covered,
    COUNT(DISTINCT "Crop") AS crops_covered,
    ROUND(AVG("Yield_Calculated")::numeric, 4)
        AS average_yield
FROM ml_data
GROUP BY "Year_Start"
ORDER BY "Year_Start";

