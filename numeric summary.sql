SELECT 
  MIN(total_laid_off) AS min_laid_off,
  MAX(total_laid_off) AS max_laid_off,
  AVG(total_laid_off) AS avg_laid_off,
  SUM(total_laid_off) AS sum_laid_off
FROM project_cleaning.layoff_staging;