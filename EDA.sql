-- Exploratory Data Analysis (EDA) Part
SELECT *
FROM layoffs_staging
LIMIT 10;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging;

# Missing values
SELECT 
	SUM(company IS NULL) AS Missing_Companies, 
    SUM(total_laid_off IS NULL) AS Missing_totals, 
    SUM(percentage_laid_off IS NULL) AS Missing_perc, 
    SUM(funds_raised_millions IS NULL) AS Missing_funds,
    SUM(location IS NULL) AS Missing_locations,
    SUM(industry IS NULL) AS Missing_industries
FROM layoffs_staging;

# The Most most layoffs By industry TOP 10
SELECT industry, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging
WHERE industry IS NOT NULL
GROUP BY industry
ORDER BY total_laid_off DESC
LIMIT 10;

# The most layoffs By Company Top 5
SELECT company, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging
WHERE company IS NOT NULL
GROUP BY company
ORDER BY total_laid_off DESC
LIMIT 5;

# The most layoffs by country Top 3
SELECT country, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_laid_off DESC;

# The most layoffs by dates all of them
SELECT `date`, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging
WHERE `date` AND total_laid_off IS NOT NULL
GROUP BY `date`
ORDER BY total_laid_off DESC;

SELECT *
FROM layoffs_staging
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;

SELECT company, SUM(total_laid_off) AS total
FROM layoffs_staging
GROUP BY company
ORDER BY 2 DESC
LIMIT 10;

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging; 
# Advanced date
SELECT MIN(STR_TO_DATE(`date`, '%Y-%m-%d')), MAX(STR_TO_DATE(`date`, '%Y-%m-%d'))
FROM layoffs_staging;

WITH Rolling_Total AS(
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS Totals
FROM layoffs_staging
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1
)
SELECT `MONTH`, Totals, SUM(Totals) 
OVER(ORDER BY `MONTH`) AS Rolling_totals
FROM Rolling_Total;