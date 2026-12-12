USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 04Profitability_Analysis.sql
-- Purpose: Evaluate gross, operating and net profitability.
-- Percentages are calculated from reported EUR million values.
-- 1. Profitability margins across years

SELECT C.CompanyName, F.FiscalYear, ROUND(100.0 * F.GrossProfit / NULLIF(F.Revenue, 0), 2) AS GrossProfitMarginPct,
ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct,
ROUND(100.0 *CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' AND F.FiscalYear = 2021 THEN F.NetProfitContinuingOperations
ELSE F.NetProfit END / NULLIF(F.Revenue, 0),2) AS ComparableNetProfitMarginPct
FROM CompanyFinancials AS F
INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
ORDER BY C.CompanyName, F.FiscalYear;

-- 2. Profitability comparison in 2025

SELECT C.CompanyName, F.Revenue,F.GrossProfit,F.EBIT,F.NetProfit,
ROUND(100.0 * F.GrossProfit / NULLIF(F.Revenue, 0), 2) AS GrossProfitMarginPct,
ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct,
ROUND(100.0 * F.NetProfit / NULLIF(F.Revenue, 0), 2) AS NetProfitMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
WHERE F.FiscalYear = 2025 ORDER BY C.CompanyName