USE MarketingFunnelDB;
GO

SELECT COUNT(*) AS Total_Rows
FROM dbo.Marketing_Funnel_Analysis;

SELECT
    SUM(Visitors) AS Total_Visitors,
    SUM(Leads) AS Total_Leads,
    SUM(Qualified_Leads) AS Total_Qualified_Leads,
    SUM(Opportunities) AS Total_Opportunities,
    SUM(Customers) AS Total_Customers
FROM dbo.Marketing_Funnel_Analysis;

SELECT
    SUM(Leads) * 100.0 / NULLIF(SUM(Visitors),0) AS Lead_Conversion_Rate,
    SUM(Qualified_Leads) * 100.0 / NULLIF(SUM(Leads),0) AS Qualification_Rate,
    SUM(Customers) * 100.0 / NULLIF(SUM(Visitors),0) AS Customer_Conversion_Rate
FROM dbo.Marketing_Funnel_Analysis;

SELECT
    Source,
    SUM(Visitors) AS Total_Visitors,
    SUM(Leads) AS Total_Leads,
    SUM(Customers) AS Total_Customers,
    SUM(Revenue) AS Total_Revenue
FROM dbo.Marketing_Funnel_Analysis
GROUP BY Source
ORDER BY Total_Customers DESC;

SELECT
    Campaign,
    SUM(Visitors) AS Total_Visitors,
    SUM(Leads) AS Total_Leads,
    SUM(Customers) AS Total_Customers,
    SUM(Marketing_Cost) AS Total_Cost,
    SUM(Revenue) AS Total_Revenue
FROM dbo.Marketing_Funnel_Analysis
GROUP BY Campaign
ORDER BY Total_Revenue DESC;

SELECT
    Source,
    SUM(Marketing_Cost) AS Total_Cost,
    SUM(Customers) AS Total_Customers,
    SUM(Marketing_Cost) * 1.0 / NULLIF(SUM(Customers),0) AS CAC
FROM dbo.Marketing_Funnel_Analysis
GROUP BY Source;

SELECT
    Source,
    SUM(Revenue) AS Total_Revenue,
    SUM(Marketing_Cost) AS Total_Cost,
    SUM(Revenue) * 1.0 / NULLIF(SUM(Marketing_Cost),0) AS ROAS
FROM dbo.Marketing_Funnel_Analysis
GROUP BY Source;