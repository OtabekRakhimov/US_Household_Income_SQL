# US Household Income Data Cleaning
USE US_Project;

SELECT *
FROM USHouseholdIncome;

SELECT * 
FROM ushouseholdincome_statistics;

# Identifying Duplicates
SELECT id, COUNT(id)
FROM USHouseholdIncome
GROUP BY id
HAVING COUNT(id) > 1;

# Removing Duplicates
DELETE FROM USHouseholdIncome
WHERE row_id IN (
  SELECT row_id 
  FROM (
    SELECT row_id,
    id,
    ROW_NUMBER() OVER(PARTITION BY id ORDER BY id) row_num
    FROM USHouseholdIncome
    ) duplicates
  WHERE row_num > 1)
;

# Checking Duplicates for Other Table
SELECT id, COUNT(id)
FROM ushouseholdincome_statistics
GROUP BY id
HAVING COUNT(id) > 1;

# Fixing Spelling Problems
SELECT DISTINCT State_Name
FROM USHouseholdIncome;

SET SQL_SAFE_UPDATES = 0;

UPDATE USHouseholdIncome
SET State_Name = "Georgia"
WHERE State_Name = "georia";

SELECT Type, COUNT(Type)
FROM USHouseholdIncome
GROUP BY Type;

UPDATE USHouseholdIncome
SET Type = "Borough"
WHERE Type = "Boroughs";














