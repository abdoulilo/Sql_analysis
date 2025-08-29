SELECT company, (total_laid_off / percentage_laid_off) AS estimated_size
FROM project_cleaning.layoff_staging
WHERE percentage_laid_off IS NOT NULL;

SELECT YEAR(date_of_layoff) AS year, MONTH(date_of_layoff) AS month, SUM(total_laid_off) AS layoffs
FROM project_cleaning.layoff_staging
GROUP BY year, month
ORDER BY year, month;

