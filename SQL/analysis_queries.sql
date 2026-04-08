

-- What is the total emission per country for the most recent year available?
SELECT e.country, SUM(e.emission) AS total_emission, MAX(e.year) AS recent_year
FROM emission_3 e
WHERE year = (SELECT MAX(e2.year)
			  FROM emission_3 e2
              WHERE e2.country = e.country)
GROUP BY country
ORDER BY total_emission DESC;

-- Which energy types contribute most to emissions across all countries?
SELECT energy_type, SUM(emission) AS total_emission
FROM emission_3
GROUP BY energy_type
ORDER BY total_emission DESC;

-- How have global emissions changed year over year?
SELECT
		year,
        SUM(emission) AS total_emission,
        COALESCE(LAG(SUM(emission)) OVER(ORDER BY year), 0) AS prev_year_emission,
        COALESCE(ROUND((SUM(emission) - LAG(SUM(emission)) OVER(ORDER BY year)) / LAG(SUM(emission)) OVER(ORDER BY year) * 100, 2), 0) AS pct_change
FROM emission_3
GROUP BY year
ORDER BY year;

-- How has population growth affected total emissions in each country?
WITH pop_emis_year AS (
SELECT 
		COALESCE(p.countries,e.country) AS country, 
        COALESCE(p.year, e.year) AS year, 
        COALESCE(ROUND(SUM(Value), 2), 0) AS total_population, 
        COALESCE(ROUND(SUM(emission), 2), 0) AS total_emission
FROM population p
LEFT JOIN emission_3 e
ON e.country = p.countries AND e.year = p.year
GROUP BY COALESCE(p.countries,e.country), COALESCE(p.year, e.year)
UNION
SELECT 
		COALESCE(p.countries,e.country), 
        COALESCE(p.year, e.year) AS year, 
        COALESCE(ROUND(SUM(Value), 2), 0) AS total_population, 
        COALESCE(SUM(emission), 0) AS total_emission
FROM population p
RIGHT JOIN emission_3 e
ON e.country = p.countries AND e.year = p.year
GROUP BY COALESCE(p.countries,e.country), COALESCE(p.year, e.year)
)
SELECT 
	country, 
    year, 
    total_population,
    total_emission,
    COALESCE(ROUND((total_population - LAG(total_population) OVER(PARTITION BY country ORDER BY year)) / LAG(total_population) OVER(PARTITION BY country ORDER BY year) * 100, 2), 0) AS pct_pop_grwth,
    COALESCE(ROUND((total_emission - LAG(total_emission) OVER(PARTITION BY country ORDER BY year)) / LAG(total_emission) OVER(PARTITION BY country ORDER BY year) * 100, 2), 0) AS pct_emis_grwth
FROM pop_emis_year
ORDER BY country, year;

-- Has energy consumption increased or decreased over the years for major economies?
WITH major_economies AS (
    SELECT 
        country,
        year,
        SUM(value) AS total_gdp,
        ROW_NUMBER() OVER (PARTITION BY country ORDER BY year DESC) AS rn
    FROM gdp_3
    GROUP BY country, year
),
ranked AS (
    SELECT 
        country,
        year,
        total_gdp,
        DENSE_RANK() OVER (ORDER BY total_gdp DESC) AS dns_ranked
    FROM major_economies
    WHERE rn = 1
    LIMIT 10
),
aggregated AS (
    SELECT 
        r.country AS country,
        c.year AS year,
        SUM(r.total_gdp) AS total_gdp,
        SUM(c.consumption) AS total_consumption
    FROM consumption c
    INNER JOIN ranked r               
	ON c.country = r.country       
    GROUP BY r.country, c.year
)
SELECT 
    country,
    year,
    total_gdp,
    LAG(total_gdp) OVER (PARTITION BY country ORDER BY year) AS prev_year_gdp,
    ROUND((total_gdp - LAG(total_gdp) OVER (PARTITION BY country ORDER BY year)) / NULLIF(LAG(total_gdp) OVER (PARTITION BY country ORDER BY year), 0) * 100, 2) AS pct_change_gdp,
    total_consumption,
    LAG(total_consumption) OVER (PARTITION BY country ORDER BY year) AS prev_year_consumption,
    ROUND((total_consumption - LAG(total_consumption) OVER (PARTITION BY country ORDER BY year)) / NULLIF(LAG(total_consumption) OVER (PARTITION BY country ORDER BY year), 0) * 100, 2)AS pct_change_consumption
FROM aggregated
ORDER BY total_gdp DESC, country, year;

-- What is the emission-to-GDP ratio for each country by year?
SELECT * FROM emission_3;
SELECT * FROM gdp_3;

SELECT 
		COALESCE(e.country, g.country) AS country,
        COALESCE(e.year, g.year) AS year,
        SUM(e.emission) AS total_emission,
        ROUND(SUM(g.Value), 2) AS total_gdp,
        ROUND((SUM(e.emission) / NULLIF(SUM(g.Value), 0)), 2) AS emission_gdp_ratio
FROM emission_3 e
LEFT JOIN gdp_3 g
ON e.country = g.country
GROUP BY COALESCE(e.country, g.country), COALESCE(e.year, g.year)
ORDER BY COALESCE(e.country, g.country), COALESCE(e.year, g.year);










