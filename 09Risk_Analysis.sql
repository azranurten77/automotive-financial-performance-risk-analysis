USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 09Risk_Analysis.sql
-- Purpose: Highlight selected profitability, investment and cash-flow
-- risk indicators. These are screening indicators, not proof of causation.

-- 1. Profitability deterioration

SELECT C.CompanyName,F.FiscalYear,F.Revenue,F.EBIT, ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct,
F.NetProfit,ROUND(100.0 * F.NetProfit / NULLIF(F.Revenue, 0), 2) AS NetProfitMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
WHERE F.FiscalYear IN (2024, 2025) ORDER BY C.CompanyName, F.FiscalYear;

-- 2. EBIT decline from 2024 to 2025

WITH EBITChange AS 
(SELECT C.CompanyName,F.FiscalYear,F.EBIT,LAG(F.EBIT) OVER (PARTITION BY F.CompanyID ORDER BY F.FiscalYear) AS PreviousEBIT
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID)

SELECT CompanyName, FiscalYear, EBIT, PreviousEBIT,
ROUND(100.0 * (EBIT - PreviousEBIT) / NULLIF(PreviousEBIT, 0), 2) AS EBITGrowthPct
FROM EBITChange WHERE FiscalYear = 2025
ORDER BY CompanyName

-- 3. Cash flow deterioration after 2023

WITH CashFlowChange AS 
(SELECT C.CompanyName,I.FiscalYear,I.IndustrialFCF,
LAG(I.IndustrialFCF) OVER (PARTITION BY I.CompanyID ORDER BY I.FiscalYear) AS PreviousFCF
FROM IndustrialMetrics AS I INNER JOIN Companies AS C ON C.CompanyID = I.CompanyID)

SELECT CompanyName, FiscalYear,IndustrialFCF,PreviousFCF,
ROUND(100.0 * (IndustrialFCF - PreviousFCF) / NULLIF(PreviousFCF, 0), 2) AS FCFGrowthPct
FROM CashFlowChange WHERE FiscalYear >= 2024 ORDER BY CompanyName, FiscalYear;

-- 4. R&D intensity alongside profitability

SELECT C.CompanyName,F.FiscalYear, 
ROUND(100.0 * F.RnDExpenditure / NULLIF(F.Revenue, 0), 2) AS RnDIntensityPct,
ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID ORDER BY C.CompanyName, F.FiscalYear;