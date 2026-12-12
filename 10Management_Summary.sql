USE AutomotiveFinancialAnalysis;
GO

-- Project: Automotive Financial Performance & Risk Analysis
-- File: 10Management_Summary.sql
-- Purpose: Produce a compact 2025 management comparison.

SELECT C.CompanyName,F.FiscalYear,F.Revenue,F.EBIT,F.NetProfit,
ROUND(100.0 * F.EBIT / NULLIF(F.Revenue, 0), 2) AS EBITMarginPct,
ROUND(100.0 * F.NetProfit / NULLIF(F.Revenue, 0), 2) AS NetProfitMarginPct, 
I.IndustrialFCF, I.NetIndustrialLiquidity
FROM CompanyFinancials AS F INNER JOIN Companies AS C ON C.CompanyID = F.CompanyID
LEFT JOIN IndustrialMetrics AS I ON I.CompanyID = F.CompanyID AND I.FiscalYear = F.FiscalYear
WHERE F.FiscalYear = 2025 ORDER BY C.CompanyName;

-- Management interpretation:
-- Mercedes-Benz reported a lower 2025 EBIT margin than BMW.
-- Both companies' FCF measures weakened after 2023, but their reported
-- cash-flow scopes differ and should not be treated as perfectly comparable.
-- Investigate operating cost and other operating-item drivers before
-- attributing the margin gap to a specific cause.