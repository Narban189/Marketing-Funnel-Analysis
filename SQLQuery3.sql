SELECT TOP (1000) [Lead_ID]
      ,[Date]
      ,[Source]
      ,[Campaign]
      ,[Device]
      ,[Visitors]
      ,[Leads]
      ,[Qualified_Leads]
      ,[Opportunities]
      ,[Customers]
      ,[Marketing_Cost]
      ,[Revenue]
  FROM [MarketingFunnelDB].[dbo].[Marketing_Funnel_Analysis]


  USE MarketingFunnelDB;

SELECT COUNT(*) AS Total_Rows
FROM dbo.Marketing_Funnel_Analysis;