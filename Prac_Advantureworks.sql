select top 5 * from DimAccount

select name from sys.databases where name like '%adventureworks%';

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;



--Q27. Count the total number of employees in each department.
select * from DimEmployee


select DepartmentName,count(*) 
from dbo.DimEmployee
group by DepartmentName;

--Q28. Calculate the total BaseRate for each department.

select DepartmentName,sum(BaseRate) as totalBaseRate
from DimEmployee
group by DepartmentName;

--Q29. Calculate the average BaseRate department-wise.

select DepartmentName, avg(BaseRate) as averageBaserate
from DimEmployee
group by DepartmentName

--Q30. Find the minimum and maximum BaseRate for each department.

select DepartmentName , min(BaseRate) as minBaserate , max(BaseRate) as maxBaserate
from DimEmployee
group by DepartmentName

--Q31. Count employees based on both DepartmentName and Gender.

select DepartmentName,Gender,count(*) as TotalEmployee
from DimEmployee
group by DepartmentName,Gender

--Q32. Display departments having more than 5 employees.

select DepartmentName,count(*) as counts
from DimEmployee
group by DepartmentName
having count(*) >5;

--Q33.Display sales territories whose total sales amount is greater than 1,000,000.
select * from FactInternetSales


select SalesTerritoryKey,sum(SalesAmount) as totalSales
from FactInternetSales
group by SalesTerritoryKey
having sum(SalesAmount)>1000000;

--Using dbo.FactInternetSales, write a query that:
--1. Considers only records where OrderQuantity > 1.
--2. Groups records by SalesTerritoryKey.
--3. Displays territories having more than 100 records.
--4. Sorts the result by number of records, highest to lowest.

select SalesTerritoryKey ,count(*) record
from FactInternetSales 
where OrderQuantity >1
group by SalesTerritoryKey
having count(*) >100 
order by  record desc;

--Find ProductKey and OrderDateKey combinations that appear more than once.

select ProductKey,OrderDateKey,count(*) as total_record
from FactInternetSales
group by ProductKey,OrderDateKey
having count(*)>1;

--JOINS

--INNER JOIN

select f.ProductKey,
    p.EnglishProductName,
    f.SalesAmount
from FactInternetSales as f
inner join  DimProduct as p
on f.ProductKey = p.ProductKey;

select top 10
    ProductKey,
    EnglishProductName,
    Color
from DimProduct


select top 10
    ProductKey,
    OrderQuantity,
    SalesAmount
from FactInternetSales

SELECT
    p.ProductKey,
    p.EnglishProductName,
    f.SalesAmount
FROM dbo.FactInternetSales AS f
RIGHT JOIN dbo.DimProduct AS p
    ON f.ProductKey = p.ProductKey;


--Q1. Display ProductKey, EnglishProductName and SalesAmount.

select 
    p.ProductKey,
    p.EnglishProductName,
    f.SalesAmount
from FactInternetSales as f
inner join DimProduct as p
on f.ProductKey=p.ProductKey;

--Q2. Display ProductKey, EnglishProductName, OrderQuantity and SalesAmount.

select 
    p.productkey,
    p.EnglishProductName,
    f.OrderQuantity,
    f.SalesAmount
from FactInternetSales as f
inner join DimProduct as p
on f.ProductKey = p.ProductKey;

--Q3. Display product names and their total sales amount. (Use SUM().)

select  p.EnglishProductName,sum(f.SalesAmount) as total
from FactInternetSales as f
join DimProduct as p
on f.ProductKey= p.ProductKey
group by p.EnglishProductName

--Q4. Display product names and sales records where SalesAmount is greater than 1000.

select top 10 * from DimProduct
select top 10 * from FactInternetSales

select p.EnglishProductName ,f.SalesAmount 
from DimProduct as p
join FactInternetSales as f
on p.ProductKey = f.ProductKey
where f.SalesAmount>3578;

--Display product names and total sales amount. Show only products whose total sales exceed 100000.

select p.ProductKey,p.EnglishProductName ,sum(f.SalesAmount) as total_sales 
from DimProduct as p
join FactInternetSales as f
on p.ProductKey=f.ProductKey
group by p.ProductKey,p.EnglishProductName
having sum(f.SalesAmount)>100000; 


--Display:
--- ProductKey
--- EnglishProductName
--- SalesAmount
--Condition: Show only individual sales transactions where SalesAmount > 1000.

select p.ProductKey,p.EnglishProductName,f.SalesAmount
from DimProduct as p
join FactInternetSales as f
on p.ProductKey =f.ProductKey
where f.SalesAmount>1000;

--Display:
--1. CustomerKey
--2. FirstName
--3. LastName
--4. SalesAmount

select top 10 f.CustomerKey,d.FirstName,d.LastName,f.SalesAmount 
from DimCustomer as d
inner join FactInternetSales as f
on d.CustomerKey=f.CustomerKey

--Task: Display:
--1. SalesTerritoryKey
--2. SalesAmount
--3. OrderQuantity
--4. SalesTerritoryRegion

select top 10 f.SalesTerritoryKey,f.SalesAmount,f.OrderQuantity,t.SalesTerritoryRegion
from FactInternetSales as f
inner join DimSalesTerritory as t
on f.SalesTerritoryKey=t.SalesTerritoryKey

--Task: Display all products from DimProduct, including products that have no matching sales records.
--LEFT JOIN
--Display:
--1. ProductKey
--2. EnglishProductName
--3. SalesAmount

select top 10 d.ProductKey,d.EnglishProductName,f.SalesAmount
from DimProduct as d
left join FactInternetSales as f
on d.ProductKey=f.ProductKey

--Task: Display only products that have no matching sales records.

--Use:
--- DimProduct
--- FactInternetSales
--- LEFT JOIN
--- IS NULL
--Display ProductKey and EnglishProductName.

