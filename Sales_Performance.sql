             --Data Cleaning-- 

SELECT *
FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]

ALTER TABLE [SALES_PERFORMANCE].[dbo].[SalesPerformance]
ALTER COLUMN Unit_Price DECIMAL(10,2);

ALTER TABLE [SALES_PERFORMANCE].[dbo].[SalesPerformance]
ALTER COLUMN Total_Sales DECIMAL(10,2);

            --Data Exploration-- 
            
SELECT COUNT(*) AS Total_rows
FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]

SELECT DISTINCT(Product) AS Products
FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
GROUP BY Product

SELECT Salesperson AS Employees
FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
GROUP BY Salesperson

SELECT
     MIN(Date) AS StartDate,
     MAX(Date) AS EndDate
FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]

             --KPIs Analysis--


SELECT 
    SUM(Total_Sales) AS TotalRevenue
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]


 SELECT Product, 
    SUM(Units_Sold) AS BestSellingProduct
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY Product
    ORDER BY BestSellingProduct DESC


 SELECT  
    SUM(Units_Sold) AS TotalProductSold
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]


 SELECT Product, 
    SUM(Total_Sales) AS HighestRevenueProduct
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY Product
    ORDER BY HighestRevenueProduct DESC
    

 SELECT Region, 
    SUM(Total_Sales) AS BestPerformingRegion
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY Region
    ORDER BY BestPerformingRegion DESC
    

 SELECT  
    AVG(Total_Sales) AS AverageSale
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]

  
 SELECT Date, 
    SUM(Total_Sales) AS DailySalesTrend
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY Date
     

SELECT Product, Region,
    SUM(Units_Sold) AS TotalUnitSold,
    SUM(Total_Sales) AS RevenueByProductAndRegion
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY  Product, Region
    ORDER BY Product
     

SELECT Top 5
    Date,
    SUM(Total_Sales) AS TopFiveSalesDays,
    RANK() OVER (ORDER BY SUM(Total_Sales) DESC) AS Rank 
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY Date
 
 
SELECT Product,
    SUM(Units_Sold) AS UnitsSoldByProduct
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY  Product
     ORDER BY UnitsSoldByProduct DESC
   

SELECT Product,Region,
    AVG(Unit_Price) AS AvgPricePerProduct
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY  Product,Region
    ORDER BY Product
    
  
SELECT 
    MONTH(Date) AS Month,
    SUM(Total_Sales) AS MonthlySales
    FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
    GROUP BY MONTH(Date)
    
 
SELECT Salesperson,
   SUM(Total_Sales) AS TopSalesperson,
   RANK() OVER (ORDER BY SUM(Total_Sales) DESC) AS RANK
   FROM [SALES_PERFORMANCE].[dbo].[SalesPerformance]
   GROUP BY Salesperson 