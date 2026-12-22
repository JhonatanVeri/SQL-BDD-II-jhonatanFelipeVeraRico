# 📊 SQL-BDD-II-jhonatanFelipeVeraRico

**Clean Execution | Customers DB**
Created: April 2026

---

## 📌 Description

This project corresponds to the development of the **Customers DB** database for the Database Systems II course, using PostgreSQL (psql).

The main focus is the organization and structuring of SQL scripts, including data definition, data manipulation, functions, triggers, and data loading processes.

---

## 🏗️ Project Structure

### 📂 Core Structure

* `Customers/ddl/` → Data Definition Language scripts (DDL)
* `Customers/dml/` → Data Manipulation Language scripts (DML)
* `Customers/data/` → Data load scripts
* `Customers/scripts/` → Auxiliary scripts
* `Customers/documents/` → Documentation

---

### ⚙️ Additional Scripts

* `Customers/scripts/functions/` → Database functions
* `Customers/scripts/triggers/` → Database triggers

---

### 📄 Documentation

* `Customers/documents/models/` → Entity Relationship Diagram (ERD) and schema definition
* `Customers/documents/` → Data dictionary and supporting documentation

---

## 🧱 Schema Architecture

| Schema | Responsibility                                 |
| ------ | ---------------------------------------------- |
| `ctg`  | Catalogs: categories, products, reference data |
| `cs`   | Customers and addresses                        |
| `pay`  | Orders and payment-related data                |
| `ship` | Shipment and delivery processes                |

---

## ⚙️ Execution Steps

### 1. Create database

Customers/ddl/01-ddl-customers_db.sql

---

### 2. Create schemas

Customers/ddl/02-ddl-ctg.sql
Customers/ddl/03-ddl-cs.sql
Customers/ddl/04-ddl-pay.sql
Customers/ddl/05-ddl-ship.sql

---

### 3. Create functions

Customers/scripts/functions/ctg_functions.sql
Customers/scripts/functions/pay_functions.sql

---

### 4. Create triggers

Customers/scripts/triggers/generic_triggers.sql
Customers/scripts/triggers/ctg_triggers.sql
Customers/scripts/triggers/ship_triggers.sql

---

### 5. Insert data — initial load

Catalogs
data/sql/catalogs/01-INSERT-DEPARTMENTS.sql
data/sql/catalogs/02-INSERT-MUNICIPALITIES.sql
data/sql/catalogs/03-INSERT-CATEGORIES.sql
data/sql/catalogs/04-INSERT-PRODUCTS.sql
data/sql/catalogs/05-PAYMENT-METHODS.sql

Customers
data/sql/customers/customers_20260320.sql
data/sql/customers/addresses_20260320.sql

Orders
data/sql/payments/orders_20260320.sql
data/sql/payments/orders_items_20260320.sql

Shipments
data/sql/shipments/06-INSERT-SHIP-COMPANY.sql
data/sql/shipments/shipment_orders_20260320.sql

---

### 6. Execute price conversion

SELECT ctg.convert_usd_to_cop();
-- Expected: Rows affected: 75

---

### 7. Calculate order totals

SELECT pay.update_total_orders();
-- Expected: Rows affected: 5680

---

### 8. Validate load

SELECT COUNT(*) FROM pay.orders WHERE total IS NULL;
-- Expected: 0

---

## 🔄 Incremental Loads

Incremental loads are delta files applied on top of the initial load.

### Delta 20260322

data/sql/customers/customers_20260322.sql
data/sql/customers/addresses_20260322.sql
data/sql/payments/orders_20260322.sql
data/sql/payments/orders_items_20260322.sql
data/sql/shipments/shipment_orders_20260322.sql

---

### Delta 20260323

data/sql/payments/orders_variety_20260323.sql
data/sql/payments/orders_items_variety_20260323.sql
data/sql/payments/orders_update_20260323.sql
data/sql/shipments/shipment_orders_variety_20260323.sql

---

### Delta 20260328

data/sql/customers/customers_20260328.sql
data/sql/customers/addresses_20260328.sql
data/sql/payments/orders_20260328.sql
data/sql/payments/orders_items_20260328.sql
data/sql/shipments/shipment_orders_20260328.sql

After each delta execution:

SELECT pay.update_total_orders();

SELECT COUNT(*) FROM pay.orders WHERE total IS NULL;
-- Expected: 0

---

## 🚀 Bulk Load (Summary)

The project includes a pipeline to optimize large-scale data insertion by converting individual INSERT statements into batch transactions and executing them in the correct order.

### 📂 Expected Directory Structure

data/sql/
├── bulk-load/
├── catalogs/
├── customers/
│   ├── customers_20260328.sql
│   └── addresses_20260328.sql
├── payments/
│   ├── orders_20260328.sql
│   └── orders_items_20260328.sql
├── shipments/
│   └── shipment_orders_20260328.sql
├── orders_variety_c20260328.sql
├── orders_items_variety_c20260328.sql
└── shipment_orders_variety_c20260328.sql

The pipeline executes SQL files respecting foreign key dependencies and supports both full and bulk-only execution modes.

To ensure optimal performance, indexes should be created on foreign key columns before executing bulk loads.

---

## 🎯 Objective

* Design and implement the Customers DB database
* Apply best practices in SQL and database design
* Maintain a clean and scalable structure
* Ensure correct execution order of scripts

---

## 🚧 Project Status

🔧 In progress — full database pipeline implemented including DDL, functions, triggers, initial load, incremental loads, and bulk load optimization.

---

## 👨‍💻 Author

**Jhonatan Vera**
Systems Engineering Student
Universidad de Pamplona
