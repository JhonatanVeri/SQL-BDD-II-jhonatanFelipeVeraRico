# 📊 SQL-BDD-II-jhonatanFelipeVeraRico

**Clean Execution | Customers DB**
Created: April 2026

---

## 📌 Description

This project corresponds to the development of the **Customers DB** database for the Database Systems II course, using PostgreSQL (psql).

The main focus is the organization and structuring of SQL scripts, including data definition, data manipulation, functions, triggers, and data loading processes.

---

## 🏗️ Project Structure

The project is organized according to the type of SQL scripts:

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

The database is logically organized into schemas, each with a clearly defined responsibility:

| Schema | Responsibility                                 |
| ------ | ---------------------------------------------- |
| `ctg`  | Catalogs: categories, products, reference data |
| `cs`   | Customers and addresses                        |
| `pay`  | Orders and payment-related data                |
| `ship` | Shipment and delivery processes                |

---

## ⚙️ Execution Steps

### 1. Create database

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

Converts all usd_price values to cop_price using a fixed exchange rate.

```sql
SELECT ctg.convert_usd_to_cop();
-- Expected: Rows affected: 46
```

---

### 7. Calculate order totals

Populates the total field in pay.orders based on order items and product prices.

```sql
SELECT pay.update_total_orders();
-- Expected: Rows affected: 250
```

---

### 8. Validate load

```sql
SELECT COUNT(*)
FROM pay.orders
WHERE total IS NULL;
-- Expected: 0

SELECT 'cs.addresses'          AS table_name, COUNT(*) AS total FROM cs.addresses
UNION ALL SELECT 'cs.customers',              COUNT(*) FROM cs.customers
UNION ALL SELECT 'ctg.categories',            COUNT(*) FROM ctg.categories
UNION ALL SELECT 'ctg.departments',           COUNT(*) FROM ctg.departments
UNION ALL SELECT 'ctg.municipalities',        COUNT(*) FROM ctg.municipalities
UNION ALL SELECT 'ctg.payment_methods',       COUNT(*) FROM ctg.payment_methods
UNION ALL SELECT 'ctg.products',              COUNT(*) FROM ctg.products
UNION ALL SELECT 'pay.order_items',           COUNT(*) FROM pay.order_items
UNION ALL SELECT 'pay.orders',                COUNT(*) FROM pay.orders
UNION ALL SELECT 'ship.shipment_orders',      COUNT(*) FROM ship.shipment_orders
UNION ALL SELECT 'ship.ship_company',         COUNT(*) FROM ship.ship_company;
```

---

## 🎯 Objective

* Design and implement the Customers DB database
* Apply best practices in SQL and database design
* Maintain a clean and scalable structure
* Ensure correct execution order of scripts

---

## 🚧 Project Status

🔧 In progress — database structure, functions, triggers, and initial data load implemented.

---

## 👨‍💻 Author

**Jhonatan Vera**
Systems Engineering Student
Universidad de Pamplona
