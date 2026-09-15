create database Bank_misrDB;
go
use Bank_misrDB;
go
create table BRANCHES(
Branch_ID int primary key,
Branch_name varchar(100) not null,
city varchar(50),
Employees_count int,
Open_Date Date
);
--------
create table CUSTOMERS(
Customer_ID int primary key,
Full_Name varchar(150) not null,
Gender varchar(10),
Birth_Date date ,
City varchar(50),
Job_Title varchar(100),
Monthly_Income decimal(18,2),
Segment varchar(50),
Join_Date date 
);
--------
create table ACCOUNTS(
Account_ID int primary key,
Customer_ID int not null,
Branch_ID int not null,
Account_Type varchar(50),
OPEN_Date date,
Balance decimal(18,2),
Interest_Rate decimal(5,2),
foreign key (Customer_ID) REFERENCES CUSTOMERS(Customer_ID),
foreign key (Branch_ID) REFERENCES BRANCHES(Branch_ID)
);
--------
create table LOANS(
Loan_ID int primary key,
Customer_ID int not null,
Loan_Type varchar(50),
Loan_Amount decimal(18,2),
Interest_Rate decimal(5,2),
Start__Date date ,
End_Date date ,
Installment_Value decimal (18,2),
Loan_Status varchar(50),
foreign key (Customer_ID) REFERENCES CUSTOMERS(Customer_ID)
);
---------
create table TRANSACTIONS(
Transaction_ID int primary key,
Account_ID int not null,
Transaction_Date datetime ,
Transaction_Type varchar(50),
Channel varchar(50),
Amount decimal (18,2),
foreign key (Account_ID) REFERENCES ACCOUNTS(Account_ID)
);
--------------
BULK INSERT BRANCHES
FROM 'C:\data\Branches (1).csv'
with(
fieldterminator = ',',
rowterminator = '0x0a',
firstrow =2
);
----------------------------
BULK INSERT CUSTOMERS
FROM 'C:\data\Customers (1) (1).csv'
with(
fieldterminator = ',',
rowterminator = '0x0a',
firstrow =2
);
-------------------------
BULK INSERT ACCOUNTS
FROM 'C:\data\Accounts (1).csv'
with(
fieldterminator = ',',
rowterminator = '0x0a',
firstrow =2
);
------------------------
BULK INSERT LOANS
FROM 'C:\data\Loans (1).csv'
with(
fieldterminator = ',',
rowterminator = '0x0a',
firstrow =2
);
----------------------
BULK INSERT TRANSACTIONS
FROM 'C:\data\Transactions (1).csv'
with(
fieldterminator = ',',
rowterminator = '0x0a',
firstrow =2
);
----------------------
select [Full_Name],[Branch_name],[Account_Type],[Balance]
from [dbo].[ACCOUNTS] a
join [dbo].[CUSTOMERS] c on a.Customer_ID=c.Customer_ID
join [dbo].[BRANCHES] b on a.Branch_ID=b.Branch_ID
where [Balance] >25000;
--------------
create view Customer_Overview as
select c.[Customer_ID],[Full_Name],[City],[Job_Title],[Monthly_Income],count(distinct [Account_ID] )as total_Accounts,
isnull (sum([Balance]),0)as Total_Balance,count(distinct [Loan_ID] )as Total_Loans,
isnull(sum([Loan_Amount]),0)as Total_Loans_Amount
from [dbo].[CUSTOMERS] c
left join [dbo].[ACCOUNTS] a on c.Customer_ID=a.Customer_ID
left join [dbo].[LOANS] l on c.Customer_ID=l.Customer_ID
group by c.[Customer_ID],[Full_Name],[City],[Job_Title],[Monthly_Income]
select * from Customer_Overview;
------------------
create view Transaction_Details AS
SELECT 
    t.Transaction_ID,
    t.Transaction_Date,
    t.Transaction_Type,
    t.Amount,
    t.Channel,
    a.Account_ID,
    a.Account_Type,
    c.Full_Name AS Customer_Name,
    b.Branch_Name
FROM TRANSACTIONS t
JOIN ACCOUNTS a ON t.Account_ID = a.Account_ID
JOIN CUSTOMERS c ON a.Customer_ID = c.Customer_ID
JOIN BRANCHES b ON a.Branch_ID = b.Branch_ID;
GO
select * 
from Transaction_Details
where Transaction_Type ='Deposit';
-------------------------
create view Branch_Performance AS
SELECT 
    b.Branch_ID,
    b.Branch_Name,
    b.City,
    b.Employees_Count,
    COUNT(DISTINCT a.Account_ID) AS Total_Accounts,
    ISNULL(SUM(a.Balance), 0) AS Total_Branch_Balance
FROM BRANCHES b
LEFT JOIN ACCOUNTS a ON b.Branch_ID = a.Branch_ID
GROUP BY 
    b.Branch_ID, 
    b.Branch_Name, 
    b.City, 
    b.Employees_Count;
GO
select *
from Branch_Performance
order by Total_Branch_Balance desc;
--------------
create view Loan_Summary AS
SELECT 
    l.Loan_ID,
    c.Full_Name AS Customer_Name,
    c.Monthly_Income,
    l.Loan_Type,
    l.Loan_Amount,
    l.Installment_Value,
    l.Loan_Status,
    l.Start__Date,
    l.End_Date
FROM LOANS l
JOIN CUSTOMERS c ON l.Customer_ID = c.Customer_ID;
GO
select *
from Loan_Summary
where Loan_Status ='Active';
---------------
select * from[dbo].[Branch_Performance]
select * from[dbo].[Customer_Overview]
select * from[dbo].[Loan_Summary]
select * from[dbo].[Transaction_Details]