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

## High-level architecture

```mermaid
flowchart LR
    DDL["DDL<br/>Customers/ddl"] --> DB[("customers_db<br/>PostgreSQL")]
    FN["Functions and triggers"] --> DB
    DATA["Initial and delta loads"] --> DB
    DB --> Q["Queries<br/>Customers/dml"]
    CI["GitHub Actions<br/>ci/load.sh"] -->|"rebuilds on every push"| DB
```

## Entity-relationship model

```mermaid
erDiagram
    cs_addresses {
        integer id PK
        varchar customer_id_number FK
        varchar municipality_code FK
        varchar street
        varchar detail
        varchar postal_code
        varchar additional_comments
        timestamp created_at
        timestamp updated_at
    }
    cs_customers {
        integer id PK
        varchar id_number
        date birth_date
        varchar phone_number
        varchar name
        varchar email
        timestamp created_at
    }
    ctg_categories {
        integer id PK
        varchar name
        timestamp created_at
    }
    ctg_departments {
        varchar code PK
        varchar name
    }
    ctg_municipalities {
        varchar code PK
        varchar name
        varchar department_code FK
    }
    ctg_payment_methods {
        integer id PK
        varchar name
        timestamp create_at
    }
    ctg_products {
        integer id PK
        varchar name
        numeric usd_price
        numeric cop_price
        integer category_id FK
    }
    pay_order_items {
        integer id PK
        varchar order_id FK
        integer product_id FK
        integer quantity
    }
    pay_orders {
        varchar id PK
        varchar customer_id_number FK
        timestamp order_date
        numeric total
        integer payment_method_id FK
    }
    ship_ship_company {
        integer id PK
        varchar name
        varchar nit
        varchar address
        varchar phone
        varchar email
        timestamp created_at
    }
    ship_shipment_orders {
        varchar id PK
        integer ship_company_id FK
        varchar order_id FK
        varchar tracking_code
        varchar status
        timestamp shipped_at
        timestamp delivered_at
        timestamp created_at
        timestamp updated_at
    }
    cs_customers ||--o{ cs_addresses : "customer_id_number"
    cs_customers ||--o{ pay_orders : "customer_id_number"
    ctg_categories |o--o{ ctg_products : "category_id"
    ctg_departments ||--o{ ctg_municipalities : "department_code"
    ctg_municipalities ||--o{ cs_addresses : "municipality_code"
    ctg_payment_methods ||--o{ pay_orders : "payment_method_id"
    ctg_products ||--o{ pay_order_items : "product_id"
    pay_orders ||--o{ pay_order_items : "order_id"
    pay_orders ||--o{ ship_shipment_orders : "order_id"
    ship_ship_company ||--o{ ship_shipment_orders : "ship_company_id"
```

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
