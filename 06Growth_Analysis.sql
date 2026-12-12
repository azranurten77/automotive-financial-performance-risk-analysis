USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 06Growth_Analysis.sql
-- Purpose: Calculate year-over-year growth using LAG.

-- 1. Revenue, EBIT and net profit growth

WITH FinancialGrowth AS (SELECT C.CompanyName,F.CompanyID,F.FiscalYear,F.Revenue,
F.EBIT,F.NetProfit,
LAG(F.Revenue) OVER (PARTITION BY F.CompanyID ORDER BY F.FiscalYear) AS PreviousRevenue,
LAG(F.EBIT) OVER (PARTITION BY F.CompanyID ORDER BY F.FiscalYear) AS PreviousEBIT,
LAG(F.NetProfit) OVER (PARTITION BY F.CompanyID ORDER BY F.FiscalYear) AS PreviousNetProfit
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID)

SELECT CompanyName,FiscalYear,
ROUND(100.0 * (Revenue - PreviousRevenue) / NULLIF(PreviousRevenue, 0), 2) AS RevenueGrowthPct,
ROUND(100.0 * (EBIT - PreviousEBIT) / NULLIF(PreviousEBIT, 0), 2) AS EBITGrowthPct,
ROUND(100.0 * (NetProfit - PreviousNetProfit) / NULLIF(PreviousNetProfit, 0), 2) AS NetProfitGrowthPct
FROM FinancialGrowth ORDER BY CompanyName, FiscalYear


-- 2. Comparable net profit growth
-- Mercedes 2021 uses continuing operations as the comparison base.

WITH ComparableProfit AS 
(SELECT C.CompanyName,F.CompanyID,F.FiscalYear,
CASE
WHEN C.CompanyName = 'Mercedes-Benz Group AG' AND F.FiscalYear = 2021 THEN F.NetProfitContinuingOperations
ELSE F.NetProfit
END AS ComparableNetProfit
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID), ProfitTrend AS (
SELECT CompanyName,CompanyID,FiscalYear,ComparableNetProfit,
LAG(ComparableNetProfit) OVER ( PARTITION BY CompanyID ORDER BY FiscalYear) AS PreviousComparableNetProfit
FROM ComparableProfit)

SELECT CompanyName, FiscalYear,ComparableNetProfit,PreviousComparableNetProfit,
ROUND(100.0 * (ComparableNetProfit - PreviousComparableNetProfit)/ NULLIF(PreviousComparableNetProfit, 0), 2) AS ComparableNetProfitGrowthPct
FROM ProfitTrend ORDER BY CompanyName, FiscalYear;
