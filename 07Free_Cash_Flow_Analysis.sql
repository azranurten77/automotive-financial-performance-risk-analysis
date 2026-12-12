USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 07Free_Cash_Flow_Analysis.sql
-- Purpose: Review cash flow trends and net industrial liquidity.
-- Important: Mercedes Industrial Business FCF and BMW Automotive
-- Segment FCF have different reporting scopes; interpret with caution.

-- 1. Free cash flow and net industrial liquidity

SELECT C.CompanyName,I.FiscalYear, I.IndustrialFCF,I.AdjustedIndustrialFCF,I.NetIndustrialLiquidity
FROM IndustrialMetrics AS I INNER JOIN Companies AS C ON C.CompanyID = I.CompanyID
ORDER BY C.CompanyName, I.FiscalYear;

-- 2. Year-over-year FCF growth

WITH FCFTrend AS 
(SELECT C.CompanyName,I.CompanyID,I.FiscalYear, I.IndustrialFCF, I.AdjustedIndustrialFCF,
LAG(I.IndustrialFCF) OVER (PARTITION BY I.CompanyID ORDER BY I.FiscalYear) AS PreviousFCF,
LAG(I.AdjustedIndustrialFCF) OVER (PARTITION BY I.CompanyID ORDER BY I.FiscalYear) AS PreviousAdjustedFCF
FROM IndustrialMetrics AS I INNER JOIN Companies AS C ON C.CompanyID = I.CompanyID)

SELECT CompanyName,FiscalYear,IndustrialFCF,
ROUND( 100.0 * (IndustrialFCF - PreviousFCF) / NULLIF(PreviousFCF, 0), 2) AS FCFGrowthPct,
AdjustedIndustrialFCF,ROUND(100.0 * (AdjustedIndustrialFCF - PreviousAdjustedFCF)/ NULLIF(PreviousAdjustedFCF, 0), 2) 
AS AdjustedFCFGrowthPct
FROM FCFTrend ORDER BY CompanyName, FiscalYear;

-- 3. Mercedes net industrial liquidity trend

SELECT C.CompanyName,I.FiscalYear,I.NetIndustrialLiquidity
FROM IndustrialMetrics AS I INNER JOIN Companies AS C ON C.CompanyID = I.CompanyID
WHERE C.CompanyName = 'Mercedes-Benz Group AG' ORDER BY I.FiscalYear;