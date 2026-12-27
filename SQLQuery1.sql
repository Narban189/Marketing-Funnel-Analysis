CREATE DATABASE MarketingFunnelDB;
USE MarketingFunnelDB;
GO
CREATE TABLE Marketing_Data
(
    Lead_ID VARCHAR(20),
    Date DATE,
    Source VARCHAR(50),
    Campaign VARCHAR(100),
    Device VARCHAR(30),
    Visitors INT,
    Leads INT,
    Qualified_Leads INT,
    Opportunities INT,
    Customers INT,
    Marketing_Cost DECIMAL(12,2),
    Revenue DECIMAL(12,2)
);
USE MarketingFunnelDB;

SELECT * 
FROM Marketing_Data;
SELECT name
FROM sys.databases
WHERE name = 'MarketingFunnelDB';

