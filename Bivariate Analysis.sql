SELECT industry, SUM(total_laid_off) AS layoffs
FROM project_cleaning.layoff_staging
GROUP BY industry
ORDER BY layoffs DESC;

SELECT country, COUNT(*) AS companies, SUM(total_laid_off) AS layoffs
FROM project_cleaning.layoff_staging
GROUP BY country
ORDER BY layoffs DESC;


SELECT DATE_FORMAT(date_of_layoff, '%Y-%m') AS month, SUM(total_laid_off) AS layoffs
FROM project_cleaning.layoff_staging
GROUP BY DATE_FORMAT(date_of_layoff, '%Y-%m')
ORDER BY month;