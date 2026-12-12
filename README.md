# automotive-financial-performance-risk-analysis
Automotive Financial Performance & Risk Analysis
Project Overview
A five-year financial performance and selected risk-indicator comparison of Mercedes-Benz Group AG and BMW Group AG (2021–2025), using SQL Server and Excel.
The project examines profitability, revenue growth, R&D investment, free cash flow and selected financial risk indicators.

Repository Structure

Data/Companies.csv — company lookup data
Data/CompanyFinancials.csv — annual financial data (EUR million) 
Data/IndustrialMetrics.csv — free cash flow and net industrial liquidity data (EUR million)
SQL/ — SQL Server table creation, data validation and analysis scripts
Excel/ — Excel workbook containing raw data, financial analysis, charts and dashboard

How to Reproduce

1.	Open SQL Server Management Studio.
2.	Run 00_Create_Tables.sql to create the database and three tables.
3.	Import the CSV files from the Data/ folder into their corresponding tables:

o	Companies.csv → Companies
o	CompanyFinancials.csv → CompanyFinancials
o	IndustrialMetrics.csv → IndustrialMetrics

5.	Make sure numeric columns are imported using appropriate numeric data types.
6.	Run the remaining SQL scripts in numerical order, from 01 to 10.

CSV files use blank fields for SQL NULL values. Do not replace missing BMW metrics with zero.

Table Columns

Companies: CompanyID, CompanyName, Country

CompanyFinancials: CompanyID, FiscalYear, Revenue, GrossProfit, EBIT, AdjustedEBIT, NetProfit, PPEInvestments, RnDExpenditure, DataNote, NetProfitContinuingOperations

IndustrialMetrics: CompanyID, FiscalYear, IndustrialFCF, AdjustedIndustrialFCF, NetIndustrialLiquidity, DataNote

Units and Methodology
•	All financial amounts are expressed in EUR million.
•	Mercedes-Benz 2021 total net profit includes continuing and discontinued operations. For comparable continuing-operations analysis, the 2021 value is EUR 11,050 million; total reported net profit is EUR 23,396 million.
•	The 2021 Daimler Truck spin-off affects reporting-scope comparability. 2021 PPE investments and R&D include the commercial-vehicle business up to the spin-off/hive-down, as noted in the data.
•	BMW R&D expenditure is reported on an HGB basis.
•	Mercedes-Benz Industrial Business FCF and BMW Automotive Segment FCF have different reporting scopes; direct comparison requires caution.
•	BMW Adjusted EBIT, PPE investment, adjusted FCF and net industrial liquidity data are unavailable in this dataset and remain NULL.

Data Sources
The dataset was compiled from official company annual reports and annual-results publications:
•	Mercedes-Benz Group annual reports: https://group.mercedes-benz.com/investors/reports-news/annual-reports/download/
•	Mercedes-Benz FY2025 results: https://group.mercedes-benz.com/results-2025/
•	BMW Group company reports: https://www.bmwgroup.com/en/investor-relations/company-reports.html
•	BMW Group Report 2025: https://www.bmwgroup.com/en/report/2025/index.html

Important Interpretation Limits
This project is a descriptive financial analysis, not an investment recommendation. Differences in accounting basis, reporting scope and metric definitions mean that not every KPI is perfectly comparable.
Risk indicators identify areas for further investigation; they do not establish causal explanations.

