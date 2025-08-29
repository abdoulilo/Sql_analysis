SELECT 
  SUM(CASE WHEN country IS NULL OR country = '' THEN 1 ELSE 0 END) AS empty_country,
  SUM(CASE WHEN industry IS NULL OR industry = '' THEN 1 ELSE 0 END) AS empty_industry,
  SUM(CASE WHEN company IS NULL OR company = '' THEN 1 ELSE 0 END) AS empty_company
FROM project_cleaning.layoff_staging;
