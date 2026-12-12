USE master;
GO
IF DB_ID('AutomotiveFinancialAnalysis') IS NULL
CREATE DATABASE AutomotiveFinancialAnalysis;
GO
USE AutomotiveFinancialAnalysis;
GO
CREATE TABLE Companies (CompanyID INT NOT NULL PRIMARY KEY, CompanyName VARCHAR(150) NOT NULL,
Country VARCHAR(100) NOT NULL);

CREATE TABLE CompanyFinancials (CompanyID INT NOT NULL, FiscalYear INT NOT NULL, Revenue DECIMAL(18,2) NULL,
GrossProfit DECIMAL(18,2) NULL, EBIT DECIMAL(18,2) NULL,AdjustedEBIT DECIMAL(18,2) NULL, 
NetProfit DECIMAL(18,2) NULL,PPEInvestments DECIMAL(18,2) NULL, RnDExpenditure DECIMAL(18,2) NULL,
DataNote NVARCHAR(1000) NULL,NetProfitContinuingOperations DECIMAL(18,2) NULL,
CONSTRAINT PK_CompanyFinancials PRIMARY KEY (CompanyID, FiscalYear),CONSTRAINT FK_CompanyFinancials_Companies 
FOREIGN KEY (CompanyID) REFERENCES Companies(CompanyID));

CREATE TABLE IndustrialMetrics (CompanyID INT NOT NULL,FiscalYear INT NOT NULL,IndustrialFCF DECIMAL(18,2) NULL,
AdjustedIndustrialFCF DECIMAL(18,2) NULL, NetIndustrialLiquidity DECIMAL(18,2) NULL,
DataNote NVARCHAR(1000) NULL, CONSTRAINT PK_IndustrialMetrics PRIMARY KEY (CompanyID, FiscalYear),
CONSTRAINT FK_IndustrialMetrics_Companies FOREIGN KEY (CompanyID) REFERENCES Companies(CompanyID))
