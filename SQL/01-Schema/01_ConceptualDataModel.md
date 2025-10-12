# 🧩 **Conceptual Data Model — RetailAnalyticsDB (Refined Version)**

## **1. Business Context**

**Company:** _Shopora Retail Pvt. Ltd._
**Domain:** Retail, E-Commerce, and Physical Store Operations

**Objective:**
Shopora operates across India, selling products both through online channels and retail outlets.
The goal is to build a **centralized Retail Analytics Database** that captures all operational and transactional data for:

- Monitoring **sales performance**
- Tracking **customer behavior and order patterns**
- Managing **inventory and supplier relationships**
- Analyzing **employee performance and fulfillment efficiency**

This conceptual data model outlines _what_ data the system manages and _how_ core business entities relate at a high level.

---

## **2. Core Business Entities**

**_(5 categories - ROLES, EVENTS, LOCATIONS, TANGIBLE THINGS, CONCEPTS)_**

| **Entity**     | **Category**       | **Reasoning**                                                                          |
| -------------- | ------------------ | -------------------------------------------------------------------------------------- |
| **Customer**   | **Role**           | Represents a person or organization interacting with the business (buyer).             |
| **Supplier**   | **Role**           | Represents external parties who provide goods — another interacting entity.            |
| **Employee**   | **Role**           | Represents internal personnel performing business operations.                          |
| **Order**      | **Event**          | Represents a business transaction event — a purchase occurring at a point in time.     |
| **Order Item** | **Tangible Thing** | Represents a physical or countable element in an order (specific products purchased).  |
| **Payment**    | **Event**          | Represents the act of money transfer — a transactional occurrence.                     |
| **Shipment**   | **Event**          | Represents the delivery action — an operational event.                                 |
| **Product**    | **Tangible Thing** | Represents physical goods sold or stocked.                                             |
| **Category**   | **Concept**        | Represents a logical grouping or classification of products (not a real-world object). |

---

## **3. Business-Level Relationships**

| **Relationship**                  | **Type** | **Business Description**                      |
| --------------------------------- | -------- | --------------------------------------------- |
| **Customer → Order**              | 1:N      | Each customer can place multiple orders.      |
| **Order → Order Item**            | 1:N      | An order can contain multiple items.          |
| **Order Item → Product**          | N:1      | Each order item corresponds to one product.   |
| **Product → Category**            | N:1      | Each product belongs to one category.         |
| **Product → Supplier**            | N:1      | Each product is supplied by one supplier.     |
| **Order → Payment**               | 1:1      | Each order can have one payment               |
| **Order → Shipment**              | 1:1      | Each order typically has one shipment record. |
| **Employee → Order**              | 1:N      | Employees handle multiple orders.             |
| **Employee → Employee (Manager)** | 1:N      | Employees may report to a manager.            |

---

## **4. Conceptual Diagram**

**_Note: Keep the background black_**

![Conceptual Data Model Diagram](./Diagrams/Conceptual%20Data%20Model.png)

---

## **5. Business Rules**

1. A **customer** must exist before placing an **order**.
2. An **order** must contain at least one **order item**.
3. Each **product** must belong to a **category** and be supplied by at least one **supplier**.
4. An **employee** must exist to process an **order**, even if they are assigned later.
5. **Payments** must correspond to valid **orders** and must not exceed the order total.
6. **Shipments** are created only for **orders** that have been confirmed or paid.
7. **Categories** can be nested hierarchically (e.g., _Electronics → Mobile Phones → Smartphones_).
8. **Managers** oversee multiple **employees** but are themselves employees.

---

## **6. Scope**

**In-Scope:**

- ✔ Customer Management
- ✔ Order Management
- ✔ Payment and Shipment Tracking
- ✔ Inventory and Supplier Relations (via Product & Category hierarchy)
- ✔ Employee and Role Management

**Out of Scope (for current phase):**

- ❌ Marketing Campaigns
- ❌ Warehouse Logistics Optimization
- ❌ Advanced Inventory Forecasting
- ❌ Financial Accounting Integrations

---

## **7. Business Outcomes Supported**

- **Sales Analysis:** Track revenue trends, top-selling products, regional performance.
- **Customer Analytics:** Identify high-value customers, retention patterns, and order frequency.
- **Supplier Performance:** Measure fulfillment reliability and cost impact.
- **Employee Efficiency:** Assess orders processed and store performance.
- **Category Insights:** Monitor product hierarchy sales at multiple category levels.

---

## ✅ **Quick Reference**

![Quick ERD Reference](./Diagrams/ERD_Relationship_Symbols_Quick_Reference-1.png)

---
