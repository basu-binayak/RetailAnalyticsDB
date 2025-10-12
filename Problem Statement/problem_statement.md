# 🏬 Data Modeling Problem Statement for Shopora retail Pvt. Ltd.

## **1. Business Background**

**Company Name:** _Shopora Retail Pvt. Ltd._

**Industry:** Omnichannel Retail (Online + Physical Stores)

**Headquarters:** Bengaluru, India

**About the company:**

Shopora Retail Pvt. Ltd. is a mid-sized retail company that sells consumer goods — including electronics, home appliances, stationery, and personal care products — through both its **online e-commerce platform** and **brick-and-mortar stores** .

The company sources products from multiple **suppliers** , sells to **customers** across India, and employs **sales staff** and **managers** to handle operations and customer relations.

Shopora’s leadership wants to build a **Retail Analytics System** in PostgreSQL to unify sales, product, and customer data — and enable advanced insights on sales performance, customer retention, and product trends.

---

## **2. Business Need**

Shopora’s operations were previously handled in multiple disconnected spreadsheets and regional databases. As a result:

- Managers can’t get an accurate view of **sales performance** by region or product category.
- Finance lacks real-time data on **payments and refunds** .
- Inventory and shipment teams operate on **delayed data** , leading to stockouts.
- Leadership can’t track **employee sales performance** or **customer behavior trends** .

The goal is to design a **centralized data model** that supports:

1. **Accurate transaction recording** (orders, payments, shipments)
2. **Customer and product management**
3. **Analytical queries** (e.g., top customers, category-wise sales, delayed deliveries)
4. **Hierarchical reporting** (product categories, employee-manager relationships)
5. **Secure and scalable data access** for analysts and managers

---

## **3. Data Modeling Objectives**

The data model should enable:

| Business Question                                                  | Data Requirement                     |
| ------------------------------------------------------------------ | ------------------------------------ |
| Who are our top customers by revenue?                              | Customer + Order + Payment data      |
| Which products are best sellers in each category?                  | Product + Category + Order Items     |
| How many orders are pending or delayed?                            | Orders + Shipments                   |
| Which sales reps are performing best?                              | Orders + Employees                   |
| How much revenue is generated monthly and quarterly?               | Orders + Payments                    |
| Which suppliers provide the most profitable products?              | Suppliers + Products + Order Items   |
| How do subcategories perform within main categories?               | Recursive CTE on Categories          |
| How to simulate new orders and safely rollback in case of failure? | Transactions + Sequences + Rollbacks |

---

## **4. End Goal of the Model**

By the end of the project, Shopora’s PostgreSQL-based **Retail Analytics Database** will:

- Act as the **single source of truth** for all retail operations.
- Support **real-time analysis** through views and materialized views.
- Provide a **foundation for reporting dashboards** (Power BI / Tableau).
- Enable **secure, role-based access** for analysts and managers.
- Serve as a platform for **SQL optimization and automation** (CTEs, subqueries, transactions).

---

# ✅ **Outcome:**

This project demonstrates **complete end-to-end SQL data modeling and analytics capability** — covering design, normalization, transactions, subqueries, hierarchical queries, and optimization in a real-world retail business context.
