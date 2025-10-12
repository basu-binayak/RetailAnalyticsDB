# 🧩 **Logical Data Model — RetailAnalyticsDB**

## **1. Objective**

The **Logical Data Model (LDM)** for _RetailAnalyticsDB_ defines:

- The **entities, attributes, and relationships** that form the foundation of Shopora’s retail data system.
- **Normalization** (up to 3NF) to reduce redundancy.
- **Hierarchical** , **transactional** , and **analytical** readiness for later PostgreSQL implementation.

---

## **2. Entities and Attributes**

Below are the entities identified from the conceptual model, expanded with their key attributes.

---

### 🧍 **Customers**

**Purpose:** Stores details about people or organizations purchasing from Shopora.

**Primary Key:** `customer_id`

| Attribute                | Description                 |
| ------------------------ | --------------------------- |
| `customer_id`            | Unique ID for each customer |
| `first_name`             | Customer’s first name       |
| `last_name`              | Customer’s last name        |
| `email`                  | Unique email ID             |
| `phone`                  | Contact number              |
| `city`,`state`,`country` | Geographic info             |
| `created_at`             | Record creation timestamp   |

**Relationships:**

- 1:N with **Orders** (A customer can place many orders)

---

### 🏷️ **Categories**

**Purpose:** Hierarchical classification of products.

**Primary Key:** `category_id`

| Attribute            | Description                                    |
| -------------------- | ---------------------------------------------- |
| `category_id`        | Unique ID for each category                    |
| `category_name`      | Name of the category                           |
| `parent_category_id` | Self-referencing attribute (for subcategories) |

**Relationships:**

- 1:N self-relation (`parent_category_id`)
- 1:N with **Products**

---

### 🏭 **Suppliers**

**Purpose:** Vendors providing products to Shopora.

**Primary Key:** `supplier_id`

| Attribute                | Description        |
| ------------------------ | ------------------ |
| `supplier_id`            | Unique supplier ID |
| `supplier_name`          | Supplier name      |
| `contact_email`          | Contact email      |
| `phone`,`city`,`country` | Location info      |

**Relationships:**

- 1:N with **Products**

---

### 📦 **Products**

**Purpose:** Represents each sellable item.

**Primary Key:** `product_id`

| Attribute        | Description               |
| ---------------- | ------------------------- |
| `product_id`     | Unique product identifier |
| `product_name`   | Product name              |
| `category_id`    | Links to `categories`     |
| `supplier_id`    | Links to `suppliers`      |
| `unit_price`     | Selling price per unit    |
| `stock_quantity` | Units available           |
| `created_at`     | Date added to catalog     |

**Relationships:**

- N:1 with **Categories**
- N:1 with **Suppliers**
- 1:N with **Order Items**

---

### 👩‍💼 **Employees**

**Purpose:** Tracks store, warehouse, and administrative staff.

**Primary Key:** `employee_id`

| Attribute                        | Description                                  |
| -------------------------------- | -------------------------------------------- |
| `employee_id`                    | Unique employee identifier                   |
| `first_name`,`last_name`,`email` | Employee details                             |
| `manager_id`                     | Self-referencing key for reporting structure |
| `hire_date`                      | Employment start date                        |
| `role`                           | Job role (`Sales Rep`,`Manager`,`Admin`)     |

**Relationships:**

- 1:N self-relation (`manager_id`)
- 1:N with **Orders** (employees process orders)

---

### 🧾 **Orders**

**Purpose:** Captures a customer purchase transaction.

**Primary Key:** `order_id`

| Attribute      | Description                             |
| -------------- | --------------------------------------- |
| `order_id`     | Unique order ID                         |
| `customer_id`  | Links to `customers`                    |
| `employee_id`  | Employee who handled the order          |
| `order_date`   | Timestamp of order                      |
| `status`       | Order state (`Pending`,`Shipped`, etc.) |
| `total_amount` | Total order value                       |

**Relationships:**

- N:1 with **Customers**
- N:1 with **Employees**
- 1:N with **Order Items**
- 1:N with **Payments**
- 1:1 with **Shipments**

---

### 🧮 **Order Items**

**Purpose:** Details each item within an order.

**Primary Key:** `order_item_id`

| Attribute       | Description                     |
| --------------- | ------------------------------- |
| `order_item_id` | Unique order-item record        |
| `order_id`      | Parent order                    |
| `product_id`    | Product ordered                 |
| `quantity`      | Units purchased                 |
| `unit_price`    | Price per unit                  |
| `subtotal`      | Derived (quantity × unit_price) |

**Relationships:**

- N:1 with **Orders**
- N:1 with **Products**

---

### 💰 **Payments**

**Purpose:** Captures how orders were paid for.

**Primary Key:** `payment_id`

| Attribute      | Description                                |
| -------------- | ------------------------------------------ |
| `payment_id`   | Unique payment identifier                  |
| `order_id`     | Associated order                           |
| `payment_date` | Timestamp of payment                       |
| `amount`       | Payment amount                             |
| `method`       | Payment method (`UPI`,`Credit Card`, etc.) |

**Relationships:**

- N:1 with **Orders**

---

### 🚚 **Shipments**

**Purpose:** Tracks delivery details for each order.

**Primary Key:** `shipment_id`

| Attribute         | Description                     |
| ----------------- | ------------------------------- |
| `shipment_id`     | Unique shipment ID              |
| `order_id`        | Order being shipped             |
| `shipped_date`    | Dispatch date                   |
| `delivery_date`   | Delivered date                  |
| `carrier`         | Delivery carrier name           |
| `tracking_number` | Unique shipment tracking number |

**Relationships:**

- 1:1 with **Orders**

---

## **3. Normalization Overview**

| **Normalization Level** | **Implementation**                                                                |
| ----------------------- | --------------------------------------------------------------------------------- |
| **1NF**                 | Each table has atomic columns, unique primary keys.                               |
| **2NF**                 | Non-key attributes depend fully on their PK (e.g., subtotal derived, not stored). |
| **3NF**                 | No transitive dependencies — supplier, category, and customer data isolated.      |

---

## **4. Relationship Summary**

| **Relationship**              | **Type** | **Resolved In**   |
| ----------------------------- | -------- | ----------------- |
| Customer → Order              | 1:N      | FK in Orders      |
| Order → Order Item            | 1:N      | FK in Order Items |
| Product → Order Item          | 1:N      | FK in Order Items |
| Category → Product            | 1:N      | FK in Products    |
| Supplier → Product            | 1:N      | FK in Products    |
| Employee → Order              | 1:N      | FK in Orders      |
| Employee → Employee (Manager) | 1:N      | FK in Employees   |
| Order → Payment               | 1:N      | FK in Payments    |
| Order → Shipment              | 1:1      | FK in Shipments   |
| Category → Category (Parent)  | 1:N      | FK in Categories  |

---

## **5. Logical Model Diagram (Textual Form)**

```
CUSTOMERS (1) ───< ORDERS (N) ───< ORDER_ITEMS (N) >─── PRODUCTS (1)
                                                   │          │
                                                   │          ├───< SUPPLIERS (1)
                                                   │          └───< CATEGORIES (1)
ORDERS ───< PAYMENTS (N)
ORDERS ───< SHIPMENTS (1)
EMPLOYEES (1) ───< ORDERS (N)
EMPLOYEES (1) ───< EMPLOYEES (N)   [Manager Relationship]
CATEGORIES (1) ───< CATEGORIES (N)  [Subcategory Hierarchy]
```

---

## **6. Business Advantages of the Logical Model**

- **Scalable:** Hierarchical and self-referencing entities support complex business structures.
- **Auditable:** Clear separation of transactional (Orders, Payments) and master data (Customers, Products).
- **Analytically Ready:** Supports advanced SQL (subqueries, joins, and hierarchical queries).
- **ACID-Oriented:** Each transaction can be implemented atomically using PostgreSQL transaction control.

---

## ✅ **Next Step: Physical Data Model**

In the **Physical Data Model** , we’ll:

- Map entities to **PostgreSQL schema definitions** (with data types, sequences, and indexes).
- Define **foreign keys** , **constraints** , and **default behaviors** .
- Prepare the structure for **views, subqueries, and hierarchical reports** .

---
