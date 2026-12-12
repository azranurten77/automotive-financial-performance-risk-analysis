USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 02Data_Validation.sql
-- Purpose: Check record counts, duplicate company-year keys, missing values,
-- and invalid financial values. NULL values are intentionally preserved.

-- 1. Record counts
SELECT 'Companies' AS TableName, COUNT(*) AS TotalRecords FROM Companies UNION ALL
SELECT 'CompanyFinancials', COUNT(*) FROM CompanyFinancials UNION ALL
SELECT 'IndustrialMetrics', COUNT(*) FROM IndustrialMetrics;

-- 2. Duplicate company-year combinations in financial data (expected: no rows)
SELECT CompanyID, FiscalYear, COUNT(*) AS RecordCount FROM CompanyFinancials
GROUP BY CompanyID, FiscalYear HAVING COUNT(*) > 1;

-- 3. Duplicate company-year combinations in industrial metrics (expected: no rows)
SELECT CompanyID, FiscalYear, COUNT(*) AS RecordCount FROM IndustrialMetrics
GROUP BY CompanyID, FiscalYear HAVING COUNT(*) > 1;

-- 4. Missing values in selected financial metrics
SELECT C.CompanyName, COUNT(*) AS TotalYears,
USE AutomotiveFinancialAnalysis 
GO

-- 1. Count records in each table
SELECT 'Companies' AS TableName, COUNT(*) AS TotalRecords FROM Companies UNION ALL
SELECT 'CompanyFinancials', COUNT(*) FROM CompanyFinancials UNION ALL
SELECT 'IndustrialMetrics', COUNT(*) FROM IndustrialMetrics;

-- 2. Check duplicate records
SELECT CompanyID, FiscalYear, COUNT(*) AS RecordCount FROM CompanyFinancials
GROUP BY CompanyID, FiscalYear HAVING COUNT(*) > 1;

-- 3. Check missing financial data
SELECT C.CompanyName,COUNT(*) AS TotalRecords,COUNT(F.Revenue) AS RevenueRecords, COUNT(F.EBIT) AS EBITRecords,
COUNT(F.AdjustedEBIT) AS AdjustedEBITRecords,COUNT(F.PPEInvestments) AS PPERecords, 
COUNT(F.RnDExpenditure) AS RnDRecords FROM CompanyFinancials AS F INNER JOIN Companies AS C
ON C.CompanyID = F.CompanyID GROUP BY C.CompanyName;

-- 4. Check missing industrial data
SELECT C.CompanyName,COUNT(I.IndustrialFCF) AS FCFRecords,COUNT(I.AdjustedIndustrialFCF) AS AdjustedFCFRecords,
COUNT(I.NetIndustrialLiquidity) AS LiquidityRecords FROM IndustrialMetrics AS I
INNER JOIN Companies AS C ON C.CompanyID = I.CompanyID GROUP BY C.CompanyName;
