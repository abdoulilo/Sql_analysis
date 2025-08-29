SELECT 
  COUNT(*) AS total_rows,
  COUNT(DISTINCT company) AS unique_companies,
  COUNT(DISTINCT industry) AS unique_industries,
  COUNT(DISTINCT country) AS unique_countries,
  MIN(date_of_layoff) AS min_date,
  MAX(date_of_layoff) AS max_date,
  SUM(total_laid_off) AS total_layoffs
FROM project_cleaning.layoff_staging;