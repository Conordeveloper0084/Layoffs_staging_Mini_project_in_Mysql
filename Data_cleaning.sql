-- Data Cleaning Mini Project in MySQL

-- 1. Remove Duplicates
-- 2. Standardize the Data
-- 3. Null Values or Blank Values
-- 4. Remove unimportant columns

SELECT *
FROM layoffs;

# New tables for analysing the dataset without changing the real dataset
CREATE TABLE layoffs_staging 
LIKE layoffs;

INSERT layoffs_staging
SELECT *
FROM layoffs;

-- 1. Remove Duplicates
SELECT *
FROM layoffs_staging;

SELECT *,
ROW_NUMBER() OVER(partition by company, location,  industry, total_laid_off, percentage_laid_off, `date`) AS row_num
FROM layoffs_staging;

WITH duplicate_cte AS(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`) AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;

SELECT company , Trim(company)	
FROM layoffs_staging;

# Standardization
SELECT *
FROM layoffs_staging;

UPDATE layoffs_staging
SET company = Trim(company);

SELECT DISTINCT industry
FROM layoffs_staging
ORDER BY 1;

SELECT *
FROM layoffs_staging
WHERE industry LIKE 'crypto%';

UPDATE layoffs_staging
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%'; 

SELECT DISTINCT industry
FROM layoffs_staging;

SELECT DISTINCT location
FROM layoffs_staging
ORDER BY 1;

SELECT DISTINCT country
FROM layoffs_staging
ORDER BY 1;

SELECT *
FROM layoffs_staging
WHERE country LIKE 'United States%';

SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging
ORDER BY 1; 

UPDATE layoffs_staging
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

SELECT *
FROM layoffs_staging;

SELECT `date`,
str_to_date(`date`, '%m/%d/%Y') AS Formated_date
FROM layoffs_staging;

UPDATE layoffs_staging
SET `date` = str_to_date(`date`, '%m/%d/%Y');

SELECT `date`
FROM layoffs_staging;

-- Null Values or Blank Values and Removing inimportant tables
SELECt *
FROM layoffs_staging
WHERE total_laid_off IS NULL
AND Percentage_laid_off IS NULL;

SELECT *
FROM layoffs_staging
WHERE industry IS NULL
OR industry = '';

SELECT *
FROM layoffs_staging
WHERE company = 'Airbnb';