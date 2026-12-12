# SQL Programming

This repository contains my SQL practice queries and code examples. I created this repository to strengthen my understanding of relational database concepts, learn database management, and develop practical skills in writing SQL queries using MySQL.

---

## Repository Structure

```text
SQL-Programming/
│
├── Notebook/
│   ├── classname0.sql
│   ├── classname1.sql
│   ├── classname2.sql
│   ├── classname3.sql
│   ├── classname4.sql
│   ├── classname5.sql
│   ├── classname6 & web_project.sql
│   ├── classname7.sql
│   ├── classname8.sql
│   ├── classname9.sql
│   ├── classname10.sql
│   ├── classname11.sql
│   ├── classname12.sql
│   ├── classname13.sql
│   └── classname14.sql
│
└── README.md
```

---

## Topics Covered

### SQL Fundamentals

- Introduction to SQL and Relational Databases
- Database and Table Creation
- SQL Data Types
- Constraints (PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK)
- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Data Query Language (DQL)
- Data Control Language (DCL)
- Transaction Control Language (TCL)

### SQL Queries and Operations

- SELECT Statements
- WHERE Clause
- ORDER BY and GROUP BY
- HAVING Clause
- DISTINCT
- Aggregate Functions
- SQL Operators
- Joins (INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN)
- Subqueries
- Set Operations
- Views
- Indexes

### Advanced SQL Concepts

- Stored Procedures
- Stored Functions
- Triggers
- Transactions

---

## Technologies Used

- Query Language: SQL
- Database Management System: MySQL
- Database Tool: MySQL Workbench

---

## How to Run

### 1. Clone this repository:

   ```bash
   git clone <repository-url>
   ```

### 2. Navigate to the repository:

   ```bash
   cd SQL-Programming
   ```

You can execute the SQL queries in this repository using either **MySQL Workbench** or the **MySQL Command-Line Client**.

### 3. Using MySQL Workbench

1. Install and start MySQL Server.
2. Open MySQL Workbench and connect to your MySQL Server.
3. Open the required `.sql` file from the `Notebook/` folder in the SQL Editor.
4. Execute the `CREATE DATABASE` statement to create the database, if it does not already exist.
5. Execute the remaining SQL queries in the appropriate order.

### 4. Using MySQL Command-Line Client

1. Make sure MySQL Server is running.
2. Open Terminal or Command Prompt.
3. Connect to MySQL using:

   ```bash
   mysql -u root -p
   ```

4. Enter your MySQL password when prompted.
5. You can execute SQL queries directly or execute an entire `.sql` file using:

   ```bash
   mysql -u root -p < Notebook/classname0.sql
   ```

   Alternatively, if the database already exists, you can specify its name:

   ```bash
   mysql -u root -p database_name < Notebook/classname0.sql
   ```

**Note:** Replace `classname0.sql` with the required SQL filename and `database_name` with the actual database name. Ensure that the database and required tables are created before executing queries that depend on them. You may need to adjust file paths and database credentials according to your system.

---

## Learning Objectives

- Understand relational database concepts and SQL fundamentals.
- Learn to create and manage databases and tables.
- Practice SQL queries to insert, retrieve, update, and delete data.
- Understand relationships between tables using SQL joins.
- Develop practical database management and data manipulation skills.
- Strengthen query-writing and problem-solving abilities.

---

## Author

**Avinash Patidar**

This repository represents my continuous learning and hands-on practice in SQL programming using MySQL.

---

