
USE agri_data;

SELECT 
    year,
    state_name,
    SUM(production_tons) AS total_rice_production
FROM crop_stats
WHERE crop_name = 'Rice'
GROUP BY year, state_name
ORDER BY year, total_rice_production DESC
LIMIT 3;

SELECT 
    dist_name,
    (MAX(yield_kg_per_ha) - MIN(yield_kg_per_ha)) AS yield_increase
FROM crop_stats
WHERE crop_name = 'Wheat'
  AND year BETWEEN 2016 AND 2020
GROUP BY dist_name
ORDER BY yield_increase DESC
LIMIT 5;

SELECT 
    state_name,
    ROUND(
        (
            (SUM(CASE WHEN year BETWEEN 2016 AND 2020 THEN production_tons END) -
             SUM(CASE WHEN year BETWEEN 2011 AND 2015 THEN production_tons END))
             / SUM(CASE WHEN year BETWEEN 2011 AND 2015 THEN production_tons END)
        ) * 100, 2
    ) AS growth_rate_percent
FROM crop_stats
WHERE crop_name = 'Oilseeds'
GROUP BY state_name
ORDER BY growth_rate_percent DESC
LIMIT 5;


SELECT 
    crop_name,
    dist_name,
    ROUND(CORR(area_ha, production_tons), 3) AS correlation
FROM crop_stats
WHERE crop_name IN ('Rice', 'Wheat', 'Maize')
GROUP BY crop_name, dist_name
ORDER BY correlation DESC;

SELECT 
    year,
    state_name,
    SUM(production_tons) AS total_cotton_production
FROM crop_stats
WHERE crop_name = 'Cotton'
GROUP BY year, state_name
ORDER BY total_cotton_production DESC
LIMIT 5;

SELECT 
    dist_name,
    state_name,
    production_tons AS groundnut_production
FROM crop_stats
WHERE crop_name = 'Groundnut'
  AND year = 2020
ORDER BY groundnut_production DESC
LIMIT 10;

SELECT
    year,
    ROUND(AVG(yield_kg_per_ha), 2) AS avg_maize_yield
FROM crop_stats
WHERE crop_name = 'Maize'
GROUP BY year
ORDER BY year;

SELECT 
    state_name,
    ROUND(SUM(area_ha), 2) AS total_oilseed_area
FROM crop_stats
WHERE crop_name = 'Oilseeds'
GROUP BY state_name
ORDER BY total_oilseed_area DESC;

SELECT 
    dist_name,
    state_name,
    ROUND(AVG(yield_kg_per_ha), 2) AS avg_rice_yield
FROM crop_stats
WHERE crop_name = 'Rice'
GROUP BY dist_name, state_name
ORDER BY avg_rice_yield DESC
LIMIT 10;

SELECT 
    state_name,
    crop_name,
    year,
    ROUND(SUM(production_tons), 2) AS total_production
FROM crop_stats
WHERE crop_name IN ('Rice', 'Wheat')
  AND year BETWEEN 2011 AND 2020
GROUP BY state_name, crop_name, year
ORDER BY state_name, year;
