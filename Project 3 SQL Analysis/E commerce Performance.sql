-- viewing table
select* from [dbo].[Cleaned$]



-- finding the Total Revenue
select sum(TotalPrice) as Total_Revenue
from [dbo].[Cleaned$]

-- finding the Average Order Value
select avg(TotalPrice) as Average_Revenue
from [dbo].[Cleaned$]

-- finding the Total Order
select count(OrderID) as Total_Order
from [dbo].[Cleaned$]



-- Analysis Questions

--1. Which Product Generates the Most Revenue?
select Product,
	   round(sum(TotalPrice),2) as Revenue
from [dbo].[Cleaned$]
group by Product
order by Revenue desc



--2. What is the Order Status Breakdown?
select OrderStatus,
	   count(OrderID) as Total_Order
from [dbo].[Cleaned$]
group by OrderStatus
order by Total_Order desc



--3. Which Month Had the Highest Revenue?
select 
	   Datename(Month,Date) as Month,
	   round(sum(TotalPrice),2) as Total_Revenue
from [dbo].[Cleaned$]
group by Datename(Month,Date)
Order by Total_Revenue desc



-- 4. Which Payment Method is Used the Most?
select PaymentMethod,
		count(OrderID) as Total_order
from [dbo].[Cleaned$]
group by PaymentMethod
order by Total_order desc
		

-- 5. Which Referral Source Brings the Most Customers?
select ReferralSource,
	   count(CustomerID) as Total_Customers
from [dbo].[Cleaned$]
group by ReferralSource
order by Total_Customers desc