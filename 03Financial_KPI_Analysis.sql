
USE AutomotiveFinancialAnalysis;
GO

-- Financial KPI Analysis
-- Amounts are in EUR million.

-- 1. Financial KPIs and profitability margins

SELECT C.CompanyName,F.FiscalYear,F.Revenue,F.GrossProfit,F.EBIT,F.NetProfit,
CAST(F.EBIT * 100.0 / NULLIF(F.Revenue, 0) AS DECIMAL(10,2)) AS EBITMarginPct,
CAST(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' AND F.FiscalYear = 2021 THEN F.NetProfitContinuingOperations
ELSE F.NetProfit END * 100.0 / NULLIF(F.Revenue, 0) AS DECIMAL(10,2)) AS ComparableNetProfitMarginPct
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
ORDER BY F.FiscalYear, C.CompanyName;

-- 2. Annual revenue and EBIT comparison

SELECT F.FiscalYear,
 MAX(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' THEN F.Revenue END) AS MercedesRevenue,
MAX(CASE WHEN C.CompanyName = 'BMW Group AG' THEN F.Revenue END) AS BMWRevenue,
MAX(CASE WHEN C.CompanyName = 'Mercedes-Benz Group AG' THEN F.EBIT END) AS MercedesEBIT,
MAX(CASE WHEN C.CompanyName = 'BMW Group AG' THEN F.EBIT END) AS BMWEBIT
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
GROUP BY F.FiscalYear ORDER BY F.FiscalYear;
