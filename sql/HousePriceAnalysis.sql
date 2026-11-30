-- ============================================================
-- PROJECT: HOUSE PRICE ANALYSIS (PRCP-1020)
-- TOOL: MySQL
-- DATASET: Ames Housing Dataset
-- PURPOSE: Analyze house prices by quality, area, neighborhood and features
-- ============================================================

-- ============================================================
-- 1. SELECT DATABASE
-- ============================================================

USE houseprice;

-- ============================================================
-- 2. DATABASE VERIFICATION
-- ============================================================

SHOW DATABASES;

SELECT DATABASE();

-- ============================================================
-- 3. PREVIEW DATA
-- ============================================================

SELECT *
FROM data
LIMIT 10;

-- ============================================================
-- 4. TOTAL NUMBER OF RECORDS
-- ============================================================

SELECT COUNT(*) AS total_houses
FROM data;

-- ============================================================
-- 5. DATASET STRUCTURE
-- ============================================================

DESCRIBE data;

-- ============================================================
-- 6. CHECK MISSING VALUES
-- ============================================================

SELECT
    SUM(Id IS NULL) AS id_missing,
    SUM(SalePrice IS NULL) AS saleprice_missing,
    SUM(OverallQual IS NULL) AS overallqual_missing,
    SUM(GrLivArea IS NULL) AS grlivarea_missing,
    SUM(LotArea IS NULL) AS lotarea_missing,
    SUM(GarageCars IS NULL) AS garagecars_missing,
    SUM(TotalBsmtSF IS NULL) AS totalbsmt_missing
FROM data;

-- ============================================================
-- 7. CHECK DUPLICATE RECORDS
-- ============================================================

SELECT
    Id,
    COUNT(*) AS duplicate_count
FROM data
GROUP BY Id
HAVING COUNT(*) > 1;

-- ============================================================
-- 8. HOUSE PRICE STATISTICS
-- ============================================================

SELECT
    MIN(SalePrice) AS minimum_price,
    MAX(SalePrice) AS maximum_price,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data;

-- ============================================================
-- 9. NEIGHBORHOOD-WISE HOUSE COUNT
-- ============================================================

SELECT
    Neighborhood,
    COUNT(*) AS total_houses
FROM data
GROUP BY Neighborhood
ORDER BY total_houses DESC;

-- ============================================================
-- 10. NEIGHBORHOOD-WISE AVERAGE PRICE
-- ============================================================

SELECT
    Neighborhood,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY Neighborhood
ORDER BY average_price DESC;

-- ============================================================
-- 11. TOP 10 EXPENSIVE NEIGHBORHOODS
-- ============================================================

SELECT
    Neighborhood,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY Neighborhood
ORDER BY average_price DESC
LIMIT 10;

-- ============================================================
-- 12. TOP 10 AFFORDABLE NEIGHBORHOODS
-- ============================================================

SELECT
    Neighborhood,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY Neighborhood
ORDER BY average_price ASC
LIMIT 10;

-- ============================================================
-- 13. TOP 10 MOST EXPENSIVE HOUSES
-- ============================================================

SELECT
    Id,
    Neighborhood,
    OverallQual,
    GrLivArea,
    SalePrice
FROM data
ORDER BY SalePrice DESC
LIMIT 10;

-- ============================================================
-- 14. TOP 10 CHEAPEST HOUSES
-- ============================================================

SELECT
    Id,
    Neighborhood,
    OverallQual,
    GrLivArea,
    SalePrice
FROM data
ORDER BY SalePrice ASC
LIMIT 10;

-- ============================================================
-- 15. PRICE BASED ON OVERALL QUALITY
-- ============================================================

SELECT
    OverallQual,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY OverallQual
ORDER BY OverallQual;

-- ============================================================
-- 16. PRICE BASED ON OVERALL CONDITION
-- ============================================================

SELECT
    OverallCond,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY OverallCond
ORDER BY OverallCond;

-- ============================================================
-- 17. PRICE BASED ON LIVING AREA
-- ============================================================

SELECT
    CASE
        WHEN GrLivArea < 1000 THEN 'Small'
        WHEN GrLivArea < 2000 THEN 'Medium'
        ELSE 'Large'
    END AS house_size,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY house_size
ORDER BY average_price DESC;

-- ============================================================
-- 18. PRICE BASED ON BEDROOMS
-- ============================================================

SELECT
    BedroomAbvGr AS bedrooms,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY BedroomAbvGr
ORDER BY bedrooms;

-- ============================================================
-- 19. PRICE BASED ON BATHROOMS
-- ============================================================

SELECT
    FullBath,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY FullBath
ORDER BY FullBath;

-- ============================================================
-- 20. PRICE BASED ON GARAGE CAPACITY
-- ============================================================

SELECT
    GarageCars,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY GarageCars
ORDER BY GarageCars;

-- ============================================================
-- 21. PRICE BASED ON KITCHEN QUALITY
-- ============================================================

SELECT
    KitchenQual,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY KitchenQual
ORDER BY average_price DESC;

-- ============================================================
-- 22. PRICE BASED ON FOUNDATION
-- ============================================================

SELECT
    Foundation,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY Foundation
ORDER BY average_price DESC;

-- ============================================================
-- 23. PRICE BASED ON HOUSE STYLE
-- ============================================================

SELECT
    HouseStyle,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY HouseStyle
ORDER BY average_price DESC;

-- ============================================================
-- 24. PRICE BASED ON ZONING
-- ============================================================

SELECT
    MSZoning,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY MSZoning
ORDER BY average_price DESC;

-- ============================================================
-- 25. PRICE BASED ON YEAR BUILT
-- ============================================================

SELECT
    YearBuilt,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY YearBuilt
ORDER BY YearBuilt DESC;

-- ============================================================
-- 26. PRICE BASED ON REMODELING YEAR
-- ============================================================

SELECT
    YearRemodAdd,
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY YearRemodAdd
ORDER BY YearRemodAdd DESC;

-- ============================================================
-- 27. YEAR-WISE HOUSE SALES
-- ============================================================

SELECT
    YrSold AS sale_year,
    COUNT(*) AS total_sales,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY YrSold
ORDER BY sale_year;

-- ============================================================
-- 28. MONTH-WISE HOUSE SALES
-- ============================================================

SELECT
    MoSold AS sale_month,
    COUNT(*) AS total_sales,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY MoSold
ORDER BY sale_month;

-- ============================================================
-- 29. PRICE BASED ON SALE TYPE
-- ============================================================

SELECT
    SaleType,
    COUNT(*) AS total_sales,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY SaleType
ORDER BY average_price DESC;

-- ============================================================
-- 30. PRICE BASED ON SALE CONDITION
-- ============================================================

SELECT
    SaleCondition,
    COUNT(*) AS total_sales,
    ROUND(AVG(SalePrice), 2) AS average_price
FROM data
GROUP BY SaleCondition
ORDER BY average_price DESC;

-- ============================================================
-- 31. HOUSES ABOVE AVERAGE PRICE
-- ============================================================

SELECT
    Id,
    Neighborhood,
    OverallQual,
    GrLivArea,
    SalePrice
FROM data
WHERE SalePrice > (
    SELECT AVG(SalePrice)
    FROM data
)
ORDER BY SalePrice DESC;

-- ============================================================
-- 32. AFFORDABLE HOUSES BELOW 150000
-- ============================================================

SELECT
    Id,
    Neighborhood,
    OverallQual,
    GrLivArea,
    BedroomAbvGr,
    SalePrice
FROM data
WHERE SalePrice < 150000
ORDER BY SalePrice ASC;

-- ============================================================
-- 33. PRICE PER SQUARE FOOT
-- ============================================================

SELECT
    Id,
    Neighborhood,
    GrLivArea,
    SalePrice,
    ROUND(SalePrice / GrLivArea, 2) AS price_per_sqft
FROM data
WHERE GrLivArea > 0
ORDER BY price_per_sqft DESC
LIMIT 10;

-- ============================================================
-- 34. BEST VALUE HOUSES
-- ============================================================

SELECT
    Id,
    Neighborhood,
    OverallQual,
    GrLivArea,
    GarageCars,
    SalePrice
FROM data
WHERE OverallQual >= 7
AND GrLivArea >= 1500
AND SalePrice < 250000
ORDER BY SalePrice ASC;

-- ============================================================
-- 35. FINAL HOUSE PRICE SUMMARY
-- ============================================================

SELECT
    COUNT(*) AS total_houses,
    ROUND(AVG(SalePrice), 2) AS average_price,
    ROUND(AVG(GrLivArea), 2) AS average_living_area,
    ROUND(AVG(LotArea), 2) AS average_lot_area,
    ROUND(AVG(OverallQual), 2) AS average_quality,
    ROUND(AVG(GarageCars), 2) AS average_garage_capacity
FROM data;