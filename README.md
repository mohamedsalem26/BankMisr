# 🏦 Bank Misr Banking Performance Analytics

A banking analytics project designed to explore **customer behavior, account balances, loans, transactions, and branch performance** using SQL Server and Microsoft Excel.

The project demonstrates how raw banking data can be structured into a relational database, analyzed using SQL queries and views, and transformed into meaningful business insights.

---

## 📌 Project Overview

This project simulates a banking analytics environment for **Bank Misr**, covering several core banking operations:

- 🏦 Branches
- 👥 Customers
- 💳 Accounts
- 💰 Loans
- 🔄 Transactions

The analysis focuses on understanding:

- Customer financial profiles
- Account balances and account types
- Loan distribution and status
- Transaction activity and channels
- Branch performance
- Banking customer and financial KPIs

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **SQL Server** | Database creation, data management & analysis |
| **SQL** | Queries, Joins, Aggregations & Views |
| **Microsoft Excel** | Data analysis & dashboarding |
| **Power Query** | Data preparation and transformation |
| **Pivot Tables** | Aggregation and KPI analysis |
| **Data Visualization** | Presenting banking insights |

---

## 🗄️ Database Design

The database was designed using a relational structure consisting of five main tables:

### 1. BRANCHES
Contains information about bank branches.

**Key fields:**
- Branch_ID
- Branch_Name
- City
- Employees_Count
- Open_Date

### 2. CUSTOMERS
Contains customer demographic and financial information.

**Key fields:**
- Customer_ID
- Full_Name
- Gender
- Birth_Date
- City
- Job_Title
- Monthly_Income
- Segment
- Join_Date

### 3. ACCOUNTS
Contains customer account information.

**Key fields:**
- Account_ID
- Customer_ID
- Branch_ID
- Account_Type
- Open_Date
- Balance
- Interest_Rate

### 4. LOANS
Contains customer loan information.

**Key fields:**
- Loan_ID
- Customer_ID
- Loan_Type
- Loan_Amount
- Interest_Rate
- Installment_Value
- Loan_Status
- Start_Date
- End_Date

### 5. TRANSACTIONS
Contains banking transaction records.

**Key fields:**
- Transaction_ID
- Account_ID
- Transaction_Date
- Transaction_Type
- Channel
- Amount

---

## 🔗 Database Relationships

```text
BRANCHES
   │
   └──< ACCOUNTS >── CUSTOMERS
                       │
                       └──< LOANS

ACCOUNTS
   │
   └──< TRANSACTIONS
```

### Main Relationships

- One **Customer** can have multiple Accounts.
- One **Branch** can have multiple Accounts.
- One **Customer** can have multiple Loans.
- One **Account** can have multiple Transactions.

Primary keys and foreign keys were used to maintain data integrity.

---

# 📊 SQL Analysis

The SQL Server part of the project includes database creation, data loading, relational joins, filtering, aggregation, and reusable analytical views.

### 🔹 Customer Overview

Created a `Customer_Overview` view to combine customer information with:

- Total number of accounts
- Total account balance
- Total number of loans
- Total loan amount

This provides a consolidated financial overview for each customer.

### 🔹 Transaction Details

Created a `Transaction_Details` view combining:

- Transaction information
- Account information
- Customer name
- Branch name

This makes transaction-level analysis easier without repeatedly writing multiple joins.

### 🔹 Branch Performance

Created a `Branch_Performance` view to evaluate branches based on:

- Total accounts
- Total branch balance
- Branch location
- Number of employees

The results can be used to compare branches and identify higher-performing locations.

### 🔹 Loan Summary

Created a `Loan_Summary` view containing:

- Customer information
- Loan type
- Loan amount
- Installment value
- Loan status
- Start date
- End date

The view also allows filtering loans by status, such as active loans.

---

## 📈 Excel Analysis & Dashboard

The Excel analysis was used to transform the banking data into business-focused metrics and visual summaries.

The analysis covers areas such as:

- 🏦 Branch Balance
- 💰 Total Account Balance
- 💳 Transaction Amount
- 💵 Total Loan Amount
- 🔄 Transaction Channels
- 📊 Average Transaction Amount
- 🏢 Branch Performance

The dashboard is designed to provide a high-level view of the bank's financial and operational performance.

![Bank Misr Banking Performance Dashboard](2-bankmisr-dash.jpg)

---

## 🎯 Business Questions

This project was designed to answer questions such as:

1. Which branches have the highest total balances?
2. How much money is held across customer accounts?
3. What is the total value of loans?
4. Which transaction channels generate the highest transaction volume/value?
5. What is the average transaction amount?
6. How are customers distributed across different financial segments?
7. Which branches have the highest number of accounts?
8. What is the distribution of active and other loan statuses?
9. How can customer account and loan information be combined to understand customer value?

---

## 💡 Key Analytical Areas

### Customer Analytics
Understanding customer demographics, income levels, segments, accounts and loans.

### Branch Analytics
Comparing branches based on account counts and total balances.

### Loan Analytics
Analyzing loan amounts, loan types, installments and loan statuses.

### Transaction Analytics
Analyzing transaction amounts, transaction types and banking channels.

---

## 📁 Project Structure

```text
Bank-Misr-Banking-Analytics/
│
├── BANK MISR(1).sql
├── Bank Misr(1).xlsx
└── README.md
```

---

## 🚀 How to Run the SQL Project

### Step 1 — Open SQL Server

Open the SQL script:

```text
BANK MISR(1).sql
```

### Step 2 — Create the Database

The script creates the database:

```sql
CREATE DATABASE Bank_misrDB;
```

### Step 3 — Create the Tables

The script creates the following tables:

```text
BRANCHES
CUSTOMERS
ACCOUNTS
LOANS
TRANSACTIONS
```

### Step 4 — Load the Data

The script uses `BULK INSERT` to load the CSV files into SQL Server.

> Make sure the CSV file paths in the SQL script match the location of your local files before executing the `BULK INSERT` statements.

### Step 5 — Run the Analysis

After loading the data, execute the analytical queries and views to explore the banking data.

---

## 📚 SQL Concepts Demonstrated

- `CREATE DATABASE`
- `CREATE TABLE`
- Primary Keys
- Foreign Keys
- Constraints
- `BULK INSERT`
- `SELECT`
- `WHERE`
- `JOIN`
- `LEFT JOIN`
- `GROUP BY`
- Aggregate Functions
- `COUNT`
- `SUM`
- `ISNULL`
- `DISTINCT`
- `ORDER BY`
- SQL Views
- Relational Data Modeling

---

## 🎓 Learning Outcomes

Through this project, I practiced:

- Designing a relational database
- Working with multiple related tables
- Writing SQL queries for business analysis
- Creating reusable SQL Views
- Combining customer, account, loan and transaction data
- Performing financial and branch-level analysis
- Preparing analytical data for visualization
- Building business-focused dashboards

---

## 👨‍💻 Author

**Mohamed Saeed Mohamed Salem**

Aspiring Data Analyst | SQL | Excel | Power BI

Currently developing practical skills in:

- SQL Server
- Microsoft Excel
- Power BI
- Data Cleaning
- Data Analysis
- Data Visualization
- Business Intelligence

---

## ⭐ Project Purpose

This project is part of my **Data Analytics learning journey**, with a focus on building practical projects that combine **SQL database analysis with business-oriented reporting and visualization**.

If you find this project useful, feel free to ⭐ the repository.
