SELECT industry, COUNT(*) AS count
FROM project_cleaning.layoff_staging
GROUP BY industry
ORDER BY count DESC;
