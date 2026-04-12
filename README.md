# 📊 SQL-BDD-II-jhonatanFelipeVeraRico

**Clean Execution | Customers DB**
Created: April 2026

---

## 📌 Description

This project corresponds to the development of the **Customers DB** database for the Database Systems II course, using PostgreSQL (psql).

The main focus is the organization and structuring of SQL scripts, including data definition, data manipulation, functions, and triggers.

---

## 🏗️ Project Structure

The project is organized according to the type of SQL scripts:

### 📂 Core Structure

* `Customers/ddl/` → Data Definition Language scripts (DDL)
* `Customers/dml/` → Data Manipulation Language scripts (DML)
* `Customers/data/` → Initial or test data
* `Customers/scripts/` → Auxiliary scripts

---

### ⚙️ Additional Scripts

* `Customers/scripts/functions/` → Database functions
* `Customers/scripts/triggers/` → Database triggers

---

## 🧱 Schema Overview

The database is logically organized into schemas, each with a specific responsibility:

| Schema | Responsibility                                 |
| ------ | ---------------------------------------------- |
| `ctg`  | Catalogs: categories, products, reference data |
| `cs`   | Customers and addresses                        |
| `pay`  | Orders and payment-related data                |
| `ship` | Shipment and delivery processes                |

---

## ⚙️ Execution Steps

### 1. Create database

Execute the initial script:

```sql
Customers/ddl/01-ddl-customers_db.sql
```

---

### 2. Create schemas

```sql
Customers/ddl/02-ddl-ctg.sql  
Customers/ddl/03-ddl-cs.sql  
Customers/ddl/04-ddl-pay.sql  
Customers/ddl/05-ddl-ship.sql
```

---

### 3. Create functions

```sql
Customers/scripts/functions/ctg_functions.sql  
Customers/scripts/functions/pay_functions.sql
```

---

### 4. Create triggers

```sql
Customers/scripts/triggers/generic_triggers.sql  
Customers/scripts/triggers/ctg_triggers.sql  
Customers/scripts/triggers/ship_triggers.sql
```

---

## 🎯 Objective

* Design and implement the Customers DB database
* Apply best practices in SQL and database design
* Maintain a clean and scalable structure
* Ensure correct execution order of scripts

---

## 🚧 Project Status

🔧 In progress — initial structure, DDL scripts, functions, and triggers implemented.

---

## 👨‍💻 Author

**Jhonatan Vera**
Systems Engineering Student
Universidad de Pamplona
