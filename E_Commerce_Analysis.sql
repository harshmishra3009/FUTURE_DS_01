create database E_Commerce;
use E_Commerce;

create table Sales_Data(
Invoice Varchar(50),
Stockcode varchar(50),
Description nvarchar(255),
Quantity int,
InvoiceDate datetime,
Price Float,
CustomerID Nvarchar(50),
Country nvarchar(100),
Total_Sales Float,
Sales_Type varchar(50),
PriceZeroType varchar(50)
);

select TOP 10 * from Sales_Data;
select count(*) As Totl_Row from Sales_Data;

--Total Sales 

select sum(Total_Sales) as total_revenue from Sales_Data;

--Total Orders, Customers aur Products

select COUNT(distinct Invoice) as Total_Order,
	   COUNT(distinct StockCode) as Total_Product,
	   COUNT(distinct [Customer ID]) as Total_Customers
	   from sales_data;

--Monthly Sales Trend

select FORMAT(InvoiceDate,'yyyy-MM') as Month,
	   SUM(Total_Sales) as Revenue
	   from sales_data
	   group by FORMAT(InvoiceDate,'yyyy-MM')
	   order by Month;

-- Best Selling Products

select top 10 stockcode as productid,
	   sum(quantity) as unit_sold,
	   sum(total_sales) as revenue
	   from Sales_Data
	   group by Stockcode
	   order by revenue desc;

-- Customer Purchase Frequency

select 
	[customer id], COUNT(distinct invoice) as total_purchase
	from Sales_Data 
	group by [customer id]
	order by total_purchase desc;

-- Repeat vs New Customers

SELECT 
    CustomerType,
    COUNT(*) AS TotalCustomers
	FROM (
    SELECT 
    [Customer ID],
    CASE 
    WHEN COUNT(DISTINCT Invoice) = 1 THEN 'New Customer'
    ELSE 'Repeat Customer'
    END AS CustomerType
    FROM Sales_Data
    GROUP BY [Customer ID]
	) A
	GROUP BY CustomerType;

-- Most Frequently Ordered Products

select top 10 
	   stockcode,
	   SUM(quantity) as total_units
	   from Sales_Data
	   group by Stockcode
	   order by total_units	desc;

-- Order Value Calculation

select invoice,
	   SUM(total_sales) as order_value
	   from Sales_Data
	   where total_sales > 0
	   group by Invoice;

-- Return Order Value Calculation

select
    Invoice,
    abs(SUM(total_sales)) as return_value
	from Sales_Data
	where total_sales < 0
	group by Invoice;

-- Per-customer Average Order Value (AOV)

select [customer id],
	   SUM(total_sales) as totalspent,
	   COUNT(distinct invoice) as orders,
	   SUM(total_sales)/COUNT(distinct invoice) as AOV
	   from Sales_Data
	   where Total_Sales>0
	   group by [customer id]
	   order by totalspent desc;

-- Top 10 High-Value Customers (Revenue-wise)

select top 10
	   [customer id],
	   SUM(total_sales) as revenue
	   from Sales_Data
	   where Total_Sales>0
	   group by [customer id]
	   order by revenue desc;

-- Most Returned Products

select stockcode,
	   abs(SUM(total_sales)) as total_return_value
	   from Sales_Data
	   where Total_Sales<0
	   group by stockcode
	   order by total_return_value desc;

-- Customer with the highest returns

select top 10
    [Customer id],
    SUM(total_sales) as ReturnAmount
	from Sales_Data
	where total_sales < 0
	group by [Customer ID]
	order by ReturnAmount asc;   

-- Average basket size (items per invoice)

select 
    AVG(ItemCount) as Avg_Items_Per_Order
	FROM (
    select Invoice, SUM(Quantity) as ItemCount
    from Sales_Data
    where Quantity > 0
    group by Invoice
	) A;

-- Most frequently bought products

select top 20
    StockCode,
    SUM(Quantity) as Units_Sold
	from Sales_Data
	where Quantity > 0
	group by StockCode
	order by Units_Sold desc;

-- Customers who only bought once (one-timers)

select COUNT(*) as OneTimeCustomers
	from (
    select [Customer ID], COUNT(distinct Invoice) as OrderCount
    from Sales_Data
    where total_sales > 0
    group by [Customer ID]
    having COUNT(distinct Invoice) = 1
	) A;

-- Customers who made more than 10 purchases


select count(*) as loyalcustomers
	   from (
	   select [customer id], COUNT(distinct Invoice) as ordercount
	   from Sales_Data 
	   group by [Customer ID]
	   having count(distinct invoice) > 10
	   ) A;

-- Yearly Sales Summary

select 
	  year(invoicedate) as year,
	  sum(total_sales) as totalsales
	  from Sales_Data
	  where Total_Sales >0
	  group by year(InvoiceDate)
	  order by year;

-- Month with highest returns

select top 1 
	   FORMAT(invoicedate,'yyyy-MM') as month,
	   SUM(total_sales) as returnamount
	   from Sales_Data
	   where Total_Sales<0
	   group by FORMAT(invoicedate, 'yyyy-MM')
	   order by returnamount asc;

-- Invoice with highest value

select top 1
	   invoice,
	   SUM(total_sales) as ordervalues
	   from Sales_Data
	   where Total_Sales>0
	   group by Invoice
	   order by ordervalues desc;





