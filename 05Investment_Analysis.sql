USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 05Investment_Analysis.sql
-- Purpose: Analyze R&D and PPE investment intensity.
-- Note: BMW R&D is reported on an HGB basis. PPE investment values
-- are unavailable for BMW in this dataset and remain NULL.


USE AutomotiveFinancialAnalysis;
GO

-- Investment Analysis
-- BMW R&D is reported on an HGB basis.
-- BMW PPE investment data is unavailable.

-- 1. R&D and PPE investment intensity

SELECT C.CompanyName,F.FiscalYear,F.RnDExpenditure,ROUND(100.0 * F.RnDExpenditure / NULLIF(F.Revenue, 0), 2) AS RnDIntensityPct,
F.PPEInvestments, ROUND(100.0 * F.PPEInvestments / NULLIF(F.Revenue, 0), 2) AS PPEInvestmentIntensityPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
ORDER BY C.CompanyName, F.FiscalYear;

-- 2. Year-over-year change in PPE investment

WITH PPETrend AS (SELECT C.CompanyName, F.FiscalYear, F.PPEInvestments,LAG(F.PPEInvestments) 
OVER (PARTITION BY F.CompanyID ORDER BY F.FiscalYear) AS PreviousYearPPE
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID)

SELECT CompanyName,FiscalYear,PPEInvestments,PreviousYearPPE,
ROUND( 100.0 * (PPEInvestments - PreviousYearPPE)/ NULLIF(PreviousYearPPE, 0), 2) AS PPEGrowthPct
FROM PPETrend ORDER BY CompanyName, FiscalYear;
