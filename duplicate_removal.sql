WITH duplicate_cte AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY company, location, industry, total_laid_off, date, stage, country, funds_raised_millions
            ORDER BY company -- You can ORDER BY any column, it just needs to be consistent
        ) AS row_num
    FROM project_cleaning.layoff_staging
)

DELETE FROM project_cleaning.layoff_staging
WHERE (company, location, industry, total_laid_off, date, stage, country, funds_raised_millions) IN (
    SELECT company, location, industry, total_laid_off, date, stage, country, funds_raised_millions
    FROM duplicate_cte
    WHERE row_num > 1
);
