# 🏬 RetailAnalyticsDB

**RetailAnalyticsDB** is an advanced **PostgreSQL-based data modeling and analytics project** built for a fictitious retail company — **Shopora Retail Pvt. Ltd.**
The goal of this project is to design, implement, and optimize a **real-world retail database** that supports analytics, transactions, and reporting while showcasing advanced SQL features such as **subqueries, CTEs, hierarchical queries, sequences, transactions, and rollbacks**.

---

## 📘 Project Overview

**Company:** Shopora Retail Pvt. Ltd.
**Industry:** Omnichannel Retail (E-commerce + Physical Stores)
**Location:** Bengaluru, India

Shopora Retail aims to unify its operational and analytical data under one PostgreSQL system — enabling real-time insights on customers, sales, products, and employee performance.

This project demonstrates a complete **end-to-end SQL workflow**, from **data modeling and schema design** to **complex analytical queries and optimization**.

---

## 🎯 Objectives

- Design a **normalized and scalable** retail database schema in PostgreSQL.
- Implement **sequences**, **constraints**, and **referential integrity** to ensure data quality.
- Support **hierarchical and recursive queries** for product and employee structures.
- Demonstrate **real-world transactions** with rollback and savepoint mechanisms.
- Build **views, materialized views, and subqueries** for analytics and reporting.
- Apply **performance tuning** using indexes, partitions, and query plans.
- Implement **role-based access control (RLS)** for secure data access.

---

## 🧩 Database Schema Overview

### **Key Entities**

| Entity        | Description                                                            |
| ------------- | ---------------------------------------------------------------------- |
| `customers`   | Stores customer details (name, contact, location).                     |
| `categories`  | Defines hierarchical product categories (e.g., Electronics → Mobiles). |
| `suppliers`   | Contains vendor details providing products.                            |
| `products`    | Product catalog linked to suppliers and categories.                    |
| `employees`   | Sales reps and managers with a hierarchical structure.                 |
| `orders`      | Customer order details linked to employees and customers.              |
| `order_items` | Line items for each order with quantities and subtotals.               |
| `payments`    | Transaction details for each order.                                    |
| `shipments`   | Shipment tracking details for each order.                              |

---

## 🧠 Conceptual ER Diagram

```

Customers ───< Orders ───< Order_Items >─── Products >── Categories

│            │             │

│            │             └── Shipments

│            └── Payments

│

Employees (sales reps)

Products >── Suppliers

```

---

## 🧮 Key Features Demonstrated

### **1. Advanced SQL Modeling**

- 3NF normalization with foreign keys, check constraints, and generated columns.
- Sequences for surrogate keys.
- Cascading rules for referential integrity.

### **2. Analytical SQL**

- Complex subqueries (correlated and non-correlated).
- Recursive CTEs for category and employee hierarchies.
- Window functions for ranking and trend analysis.
- Views and materialized views for business dashboards.

### **3. Transaction Management**

- Multi-step transactional order processing.
- Rollback and savepoint demonstrations.
- Sequence manipulation and synchronization.

### **4. Security and Performance**

- Role-based access control (`analyst`, `data_entry`, `admin`).
- Row-Level Security (RLS) for region-based data filtering.
- Indexing and query optimization using `EXPLAIN ANALYZE`.
- Table partitioning for large datasets.

---

## 🧱 Project Milestones

| Milestone                                    | Description                                                                        |
| -------------------------------------------- | ---------------------------------------------------------------------------------- |
| **1. Database Design & Setup**               | Define schema, create tables, and initialize sequences with realistic constraints. |
| **2. Core Querying (Views + Subqueries)**    | Write analytical queries and build reusable reporting views.                       |
| **3. Transactions & Rollbacks**              | Simulate real-world transactions and handle errors gracefully.                     |
| **4. Advanced Queries (CTEs + Hierarchies)** | Use recursive queries and window functions for analytics.                          |
| **5. Access Control & Security**             | Implement roles, permissions, and row-level security.                              |
| **6. Optimization & Indexing**               | Analyze query performance and apply indexing strategies.                           |
| **7. Reporting & Analytics**                 | Create final dashboards and materialized views for insights.                       |

---

## 🧰 Tech Stack

| Tool                              | Purpose                                 |
| --------------------------------- | --------------------------------------- |
| **PostgreSQL**                    | Core database engine                    |
| **pgAdmin / DBeaver**             | Database visualization and management   |
| **SQL**                           | Querying and data analysis              |
| **Power BI / Tableau (Optional)** | Visualization layer for reporting       |
| **Python (Optional)**             | Data loading and testing (future scope) |

---

## 🧪 Example Analytical Queries

```sql
-- Top 10 customers by total spend
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM retail.customers c
JOIN retail.orders o ON c.customer_id = o.customer_id
JOIN retail.payments p ON o.order_id = p.order_id
GROUP BY c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 10;

-- Find employees earning more than average in their department
SELECT e.first_name, e.last_name, e.role
FROM retail.employees e
WHERE e.employee_id IN (
    SELECT emp.employee_id
    FROM retail.employees emp
    WHERE emp.role = e.role
    AND emp.hire_date < CURRENT_DATE
    AND emp.employee_id NOT IN (
        SELECT manager_id FROM retail.employees WHERE manager_id IS NOT NULL
    )
);

-- Recursive CTE for category hierarchy
WITH RECURSIVE category_hierarchy AS (
    SELECT category_id, category_name, parent_category_id, 1 AS level
    FROM retail.categories
    WHERE parent_category_id IS NULL
    UNION ALL
    SELECT c.category_id, c.category_name, c.parent_category_id, ch.level + 1
    FROM retail.categories c
    JOIN category_hierarchy ch ON c.parent_category_id = ch.category_id
)
SELECT * FROM category_hierarchy;
```

---

## 📂 Project Structure

```
RetailAnalyticsDB/
│
├── 📁 Problem Statement/
│   ├── problem_statement.md
├── 📁 sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   ├── 03_views_and_subqueries.sql
│   ├── 04_transactions.sql
│   ├── 05_ctes_and_hierarchies.sql
│   ├── 06_security_and_roles.sql
│   ├── 07_performance_optimization.sql
│   └── 08_reporting_queries.sql
│
├── 📁 docs/
│   ├── ERD_Diagram.png
│   ├── Milestones.md
│   └── DataModel_Explanation.md
│
└── README.md
```

---

## 🧭 How to Use

1. **Clone the Repository**
   ```bash
   git clone https://github.com/<your-username>/RetailAnalyticsDB.git
   cd RetailAnalyticsDB
   ```
2. **Run Schema Script**
   ```sql
   \i sql/01_schema.sql
   ```
3. **Load Sample Data**
   ```sql
   \i sql/02_sample_data.sql
   ```
4. **Explore Queries**
   - Run analytical SQL from `/sql/03_views_and_subqueries.sql`
   - Test transaction handling from `/sql/04_transactions.sql`

---

## 🧑‍💻 Author

**Binayak Basu**

📧 [21f3000331@ds.study.iitm.ac.in](mailto:21f3000331@ds.study.iitm.ac.in)

💼 Aspiring Data & Business Analyst | SQL | PostgreSQL | Data Modeling | Analytics

---

## 🏁 Future Scope

- Extend database to include **inventory forecasting** and **returns management** .
- Build **ETL pipelines** using Python or Airflow.
- Integrate **BI dashboards** with Power BI or Streamlit.
- Deploy database on **AWS RDS** for cloud hosting demonstration.

---

## ⭐ Why This Project Matters

> This project showcases advanced **PostgreSQL expertise** — from schema design and normalization to transactions, subqueries, CTEs, indexing, and role-based security.
>
> It mirrors what real data teams build in production systems for retail analytics and operational intelligence.

---

## 🪪 License

This project is open-source under the **MIT License** .
