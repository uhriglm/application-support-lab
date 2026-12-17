# Northstar — Application Support SQL Lab

A hands-on SQL investigation project simulating common database troubleshooting scenarios handled by Application Support Engineers.

The project uses a fictional order-management application to investigate data inconsistencies, payment outcomes, and referential integrity issues using SQLite.

## Project Objectives

- Practice SQL queries in realistic application support scenarios.
- Investigate inconsistencies across related database tables.
- Analyze transaction counts and monetary values.
- Identify orphaned records and validate referential integrity.
- Document findings, potential causes, and recommended troubleshooting steps.

## Technologies

- **Database:** SQLite
- **Language:** SQL
- **Documentation:** Markdown
- **Version Control:** Git

## Database Structure

The database contains two related tables:

**users**
- User ID (Primary Key)
- Username
- Email
- Account Status

**orders**
- Order ID (Primary Key)
- User ID (Foreign Key)
- Order Date
- Order Status
- Total Amount
- Payment Status

The relationship between `users` and `orders` is one-to-many: a user can have multiple orders.

## Investigations

### 001 — Orders Stuck in Pending

Identifies orders where payment was successful but the order remains pending.

**SQL concepts:** INNER JOIN, WHERE, AND.

**Finding:** Two potentially inconsistent orders were identified.

[Read investigation report](incidents/001-stuck-orders.md)

### 002 — Payment Status Breakdown

Summarizes transaction counts and monetary values grouped by payment status.

**SQL concepts:** GROUP BY, COUNT(), SUM(), ORDER BY.

**Finding:** Payment outcomes were summarized across paid, failed, pending, and refunded transactions.

[Read investigation report](incidents/002-payment-discrepancies.md)

### 003 — Referential Integrity

Identifies orders referencing nonexistent users.

**SQL concepts:** LEFT JOIN, IS NULL, foreign-key constraints.

**Finding:** No orphaned records were present in the original dataset. A controlled test demonstrated how invalid references can be introduced when SQLite foreign-key enforcement is disabled, and how to detect them.

[Read investigation report](incidents/003-data-integrity.md)

## Project Structure

```text
.
├── data/
│   └── northstar.db  # Generated locally; excluded from Git
├── incidents/
│   ├── 001-stuck-orders.md
│   ├── 002-payment-discrepancies.md
│   └── 003-data-integrity.md
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   └── investigations.sql
├── .gitignore
└── README.md
```

The SQLite database file is excluded from version control. It can be recreated using the SQL scripts.

## Getting Started

### Requirements

- SQLite 3

### 1. Create the database

From the project root:

```bash
mkdir -p data
sqlite3 data/northstar.db
```

### 2. Enable foreign-key enforcement and create the schema

Inside the SQLite prompt:

```sql
.read sql/schema.sql
```

### 3. Populate the database

```sql
.read sql/seed.sql
```

### 4. Run the investigations

```sql
.read sql/investigations.sql
```

### 5. Validate referential integrity

```sql
PRAGMA foreign_key_check;
```

An empty result indicates that no foreign-key violations were found.

**Note:** SQLite foreign-key enforcement is connection-specific. The schema script enables it for the current connection. Enable it again whenever opening a new application connection.

## Key Takeaways

This project demonstrates practical SQL usage for application support and troubleshooting, including:

- Querying and joining relational data.
- Aggregating transaction information.
- Identifying potentially inconsistent application states.
- Detecting orphaned records.
- Understanding and validating referential integrity.
- Documenting investigation findings and recommended next steps.

All data is fictional and intended for educational purposes.
