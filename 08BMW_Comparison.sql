USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 08BMW_Comparison.sql
-- Purpose: Directly compare Mercedes-Benz and BMW financial KPIs.
-- Amounts are in EUR million. 2021 net profit comparison uses the
-- available reported net profit values; see README for Mercedes scope caveat.

-- 1. Annual KPI comparison

SELECT F.FiscalYear,C.CompanyName,F.Revenue,F.EBIT,F.NetProfit,
ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct,
ROUND(100.0 * F.NetProfit / NULLIF(F.Revenue, 0), 2) AS ReportedNetProfitMarginPct,
ROUND(100.0 * F.GrossProfit / NULLIF(F.Revenue, 0), 2) AS GrossProfitMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
ORDER BY F.FiscalYear, C.CompanyName;

-- 2. 2025 side-by-side comparison

SELECT F.FiscalYear,
MAX(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' THEN F.Revenue END) AS MercedesRevenue,
MAX(CASE WHEN C.CompanyName = 'BMW Group AG' THEN F.Revenue END) AS BMWRevenue,
MAX(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' THEN F.EBIT END) AS MercedesEBIT,
MAX(CASE WHEN C.CompanyName = 'BMW Group AG' THEN F.EBIT END) AS BMWEBIT,
MAX(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' THEN F.NetProfit END) AS MercedesNetProfit,
MAX(CASE WHEN C.CompanyName = 'BMW Group AG' THEN F.NetProfit END) AS BMWNetProfit,
MAX(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG'
THEN ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) END) AS MercedesEBITMarginPct,
MAX(CASE WHEN C.CompanyName = 'BMW Group AG'
THEN ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) END) AS BMWEBITMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
WHERE F.FiscalYear = 2025 GROUP BY F.FiscalYear;

-- 3. 2025 ranking by EBIT margin

WITH CompanyMargins AS 
(SELECT C.CompanyName, F.FiscalYear,
ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID WHERE F.FiscalYear = 2025)

SELECT CompanyName, EBITMarginPct,
RANK() OVER (ORDER BY EBITMarginPct DESC) AS EBITMarginRank FROM CompanyMargins;