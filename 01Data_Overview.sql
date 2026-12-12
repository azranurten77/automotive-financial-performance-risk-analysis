USE AutomotiveFinancialAnalysis;
GO
-- Project: Automotive Financial Performance & Risk Analysis
-- File: 01Data_Overview.sql
-- Purpose: Review company coverage and dataset availability.
-- 1. Company and year coverage
SELECT C.CompanyName, C.Country, COUNT(F.FiscalYear) AS AvailableYears, MIN(F.FiscalYear) AS FirstYear, MAX(F.FiscalYear) AS LastYear
FROM Companies AS C INNER JOIN CompanyFinancials AS F
ON C.CompanyID = F.CompanyID GROUP BY C.CompanyName, C.Country ORDER BY C.CompanyName;

-- 2. Financial metric coverage (COUNT(column) excludes NULL values)
SELECT C.CompanyName, COUNT(*) AS TotalRecords, COUNT(F.Revenue) AS RevenueRecords, COUNT(F.GrossProfit) AS GrossProfitRecords,
COUNT(F.EBIT) AS EBITRecords,COUNT(F.AdjustedEBIT) AS AdjustedEBITRecords,
COUNT(F.NetProfit) AS NetProfitRecords,
COUNT(F.PPEInvestments) AS PPEInvestmentRecords,COUNT(F.RnDExpenditure) AS RnDRecords
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
GROUP BY C.CompanyName ORDER BY C.CompanyName;

-- 3. Industrial metric coverage
SELECT C.CompanyName, COUNT(*) AS TotalRecords, COUNT(I.IndustrialFCF) AS IndustrialFCFRecords,
COUNT(I.AdjustedIndustrialFCF) AS AdjustedFCFRecords, COUNT(I.NetIndustrialLiquidity) AS NetIndustrialLiquidityRecords
FROM IndustrialMetrics AS I INNER JOIN Companies AS C
ON C.CompanyID = I.CompanyID GROUP BY C.CompanyName ORDER BY C.CompanyName;
