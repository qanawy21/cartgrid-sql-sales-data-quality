# CartGrid E-Commerce: Executive Sales Report & Data Quality Audit (PostgreSQL)

![PostgreSQL Case Study Overview](linkedin_cover.jpg)

A PostgreSQL reporting and data-quality case study analyzing high-value customer revenue across e-commerce tables while auditing structural integrity anomalies (orphan order records).

---

## Business Problem
1. **Executive Sales Reporting:** The VP of Operations requested an end-of-month report consolidating `customers`, `orders`, and `products` to identify high-value customers (**total spend > $50**) with **completed** purchases in **Tech** product categories.
2. **Data Quality Investigation:** Customer service flagged disconnected transactions. Because `orders.customer_id` lacked an enforced foreign key constraint, standard `INNER JOIN` reports were silently dropping unlinked ("orphan") orders.

---

## Database Schema
- **`customers`** (`id SERIAL PRIMARY KEY`, `first_name`, `last_name`, `email`, `registration_date`) — 20 seeded customer profiles
- **`products`** (`id SERIAL PRIMARY KEY`, `product_name`, `category`, `price`) — 15 products across Tech, Office, Fitness, Apparel, and Home Goods
- **`orders`** (`id SERIAL PRIMARY KEY`, `customer_id`, `product_id REFERENCES products(id)`, `status`, `order_date`) — 50 total orders

---

## Key Findings
- **Attributed High-Value Tech Revenue:** **18 qualifying customers** generated **$11,670.00** in completed `Tech%` purchases (top customer: Emma Smith at **$1,820.00**).
- **Orphan Record Audit (`LEFT JOIN` + `IS NULL`):** Uncovered **3 orphan orders** (`order_id` `48`, `49`, `50`) referencing non-existent customer IDs (`999`, `888`, `777`).
- **Reporting Impact:** All 3 orphan records were completed `Tech` orders totaling **$950.00** ($350.00 + $150.00 + $450.00) that were silently excluded from standard `INNER JOIN` reporting—reducing joined order volume from **50** to **47** rows and understating total completed Tech sales (**$12,620.00**).

---

## Repository Structure
```text
├── cartgrid_setup.sql        # PostgreSQL DDL & seeded dataset (SERIAL primary keys)
├── sales_report_queries.sql  # Multi-table INNER JOIN aggregation & LEFT JOIN orphan check
├── report_export.csv         # Exported executive sales report (18 high-value customers)
├── vp_email_reply.txt        # Executive summary of findings & JOIN methodology impact
└── sql_syntax_guide.md       # CartGrid SQL style & aliasing standards
```

---

## How to Run Locally
1. Open **pgAdmin 4** (or `psql`) and execute `cartgrid_setup.sql` to create and seed the tables.
2. Run `sales_report_queries.sql` to generate both the consolidated executive sales report and the orphan-record audit.
