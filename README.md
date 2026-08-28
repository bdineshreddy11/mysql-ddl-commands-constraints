# MySQL DDL Commands & Constraints – Employee Database

## 📌 Project Overview

This repository contains a MySQL-based **Employee Database** created to practice and demonstrate fundamental **DDL (Data Definition Language) commands** and SQL constraints.

The database includes tables for:

* Departments
* Locations
* Employees

The project demonstrates how to create database structures, apply constraints, modify table structures, rename tables and columns, truncate tables, and remove database objects.

---

## 🎯 Objectives

The main objectives of this project are to:

* Create an Employee database and relational tables.
* Apply appropriate SQL constraints.
* Establish relationships between tables using foreign keys.
* Modify existing table structures using `ALTER TABLE`.
* Rename tables and columns.
* Remove table data using `TRUNCATE`.
* Remove database objects using `DROP`.
* Practice MySQL DDL commands in a relational database environment.

---

## 🗂️ Database Structure

### 1. Departments

The `departments` table stores department information.

| Column          | Data Type    | Constraint       |
| --------------- | ------------ | ---------------- |
| department_id   | INT          | PRIMARY KEY      |
| department_name | VARCHAR(200) | UNIQUE, NOT NULL |

### 2. Locations

The `locations` table stores employee work locations.

| Column      | Data Type   | Constraint                  |
| ----------- | ----------- | --------------------------- |
| location_id | INT         | PRIMARY KEY, AUTO_INCREMENT |
| location    | VARCHAR(30) | UNIQUE, NOT NULL            |

### 3. Employees

The `employees` table stores employee information and connects employees with departments and locations.

| Column        | Data Type     | Constraint           |
| ------------- | ------------- | -------------------- |
| employee_id   | INT           | PRIMARY KEY          |
| employee_name | VARCHAR(20)   | NOT NULL             |
| gender        | ENUM('M','F') | Restricted Values    |
| age           | INT           | CHECK (age >= 18)    |
| hire_date     | DATE          | DEFAULT CURRENT_DATE |
| designation   | VARCHAR(100)  | —                    |
| department_id | INT           | FOREIGN KEY          |
| location_id   | INT           | FOREIGN KEY          |
| salary        | DECIMAL(10,2) | —                    |

---

## 🔗 Relationships

The database uses foreign-key relationships to maintain referential integrity.

```text
Departments
    │
    │ department_id
    ▼
Employees
    ▲
    │ location_id
    │
Locations
```

### Relationships

* `employees.department_id` → `departments.department_id`
* `employees.location_id` → `locations.location_id`

These relationships ensure that employee records can be associated with valid departments and locations.

---

## 🛠️ DDL Commands Covered

### CREATE

Used to create the database and tables.

```sql
CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(200) UNIQUE NOT NULL
);
```

### ALTER

The project demonstrates:

* Adding a new column
* Modifying a column's data type
* Dropping a column
* Renaming a column

Example:

```sql
ALTER TABLE employees ADD email VARCHAR(100);

ALTER TABLE employees
MODIFY designation VARCHAR(240);

ALTER TABLE employees
DROP age;

ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;
```

### RENAME

Tables can be renamed using:

```sql
RENAME TABLE departments TO departments_info;
```

### TRUNCATE

Removes all records while keeping the table structure.

```sql
TRUNCATE TABLE employees;
```

### DROP

Removes database objects permanently.

```sql
DROP TABLE employees;

DROP DATABASE employee;
```

---

## 🔐 Constraints Implemented

The project demonstrates the following MySQL constraints:

### PRIMARY KEY

Ensures each record has a unique identifier.

```sql
department_id INT PRIMARY KEY
```

### UNIQUE

Prevents duplicate values.

```sql
department_name VARCHAR(200) UNIQUE
```

### NOT NULL

Ensures required fields contain a value.

```sql
employee_name VARCHAR(20) NOT NULL
```

### ENUM

Restricts gender values to:

```text
M
F
```

### CHECK

Ensures employee age is at least 18.

```sql
age INT CHECK (age >= 18)
```

### DEFAULT

Automatically assigns the current date when `hire_date` is not specified.

```sql
hire_date DATE DEFAULT (CURRENT_DATE)
```

### FOREIGN KEY

Maintains relationships between related tables.

```sql
FOREIGN KEY (department_id)
REFERENCES departments(department_id)
```

```sql
FOREIGN KEY (location_id)
REFERENCES locations(location_id)
```

---

## 💻 Tools Used

* **MySQL**
* **MySQL Workbench**
* **SQL**

---

## 📁 Repository Structure

```text
mysql-ddl-commands-constraints/
│
├── README.md
│
├── sql/
│   └── employee_database.sql
│


---

## ▶️ How to Run

### Step 1: Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### Step 2: Create the Database

Run:

```sql
CREATE DATABASE employee;
USE employee;
```

### Step 3: Create the Tables

Execute the table creation statements in the SQL file.

### Step 4: Verify the Tables

```sql
SHOW TABLES;
```

### Step 5: Check Table Structure

```sql
DESCRIBE departments;
DESCRIBE locations;
DESCRIBE employees;
```

### Step 6: Execute DDL Operations

Practice the `ALTER`, `RENAME`, `TRUNCATE`, and `DROP` commands.

---

## 📚 Key SQL Concepts Practiced

* Database creation
* Table creation
* Primary keys
* Foreign keys
* Unique constraints
* NOT NULL constraints
* CHECK constraints
* ENUM
* DEFAULT values
* AUTO_INCREMENT
* ALTER TABLE
* RENAME TABLE
* TRUNCATE TABLE
* DROP TABLE
* DROP DATABASE
* Referential integrity

---

## 📈 Learning Outcome

This project provides practical experience in designing a relational database structure and managing database objects using MySQL DDL commands.

It also demonstrates how constraints and foreign-key relationships can be used to maintain **data integrity, uniqueness, valid values, and relationships between tables**.

---

