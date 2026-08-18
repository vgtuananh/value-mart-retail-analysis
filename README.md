# ValueMart Retail Analytics

End-to-end retail analytics project using PostgreSQL, Amazon RDS, SQL, Python, Pandas, and Matplotlib.

The project started with raw point-of-sale data exported from a client's POS system. I designed and set up the analytical database locally in PostgreSQL, created a cloud-hosted PostgreSQL instance on Amazon RDS, validated and prepared the data, and then analysed customer, product, transaction, promotion, and operational patterns.

The goal was not only to answer predefined business questions, but also to turn the data into practical recommendations for inventory, promotions, staffing, and customer strategy.

## Project Overview

The project covers the full workflow from raw transactional data to business recommendations:

```text
Client POS Data
      |
      v
Data Cleaning and Validation
      |
      v
Local PostgreSQL Database
      |
      +-------------------+
      |                   |
      v                   v
SQL Analysis        Amazon RDS
      |             PostgreSQL
      v
Python / Pandas
      |
      v
Visualisations
      |
      v
Business Insights and Recommendations
```

## What I Did

### 1. Local Database Setup

I built a local PostgreSQL database from raw POS exports provided by the client.

This included:

- reviewing the supplied data structure
- cleaning lookup data where required
- designing the relational schema
- creating PostgreSQL tables
- loading the source data
- defining table relationships
- validating row counts and key relationships
- checking transaction-level calculations before analysis

### 2. Cloud Database Setup

I also created a cloud-hosted PostgreSQL database using Amazon RDS.

This provided a separate cloud database environment for the project and gave me hands-on experience working with PostgreSQL outside a purely local setup.

### 3. SQL and Python Analysis

After the database was prepared, I used SQL and Python to investigate a set of retail business questions covering:

- transaction value by shopping day
- product popularity and repeat purchasing
- category customer penetration
- product assortment optimisation
- promotional cost analysis
- customer revenue concentration
- department performance
- store traffic patterns
- inactive product catalogue items

### 4. Business Communication

The final outputs included:

- a detailed analytical report
- a business presentation
- supporting visualisations
- recommendations based on the analysis

## Dataset

The analysis was based on approximately:

| Metric | Volume |
|---|---:|
| Transaction line items | 1.66M |
| Completed checkouts | 163K+ |
| Customers | 10,000 |
| Products | 49,688 |
| Product categories | 134 |

The database contains five main entities:

- `transactions`
- `products`
- `categories`
- `departments`
- `day_of_week`

The product hierarchy is represented as:

```text
Department
    |
    v
Category
    |
    v
Product
    |
    v
Transaction Line Item
```

## Business Questions

### 1. Which shopping days generate the highest transaction value?

I calculated checkout-level transaction value before comparing average basket value across the week.

**Key finding:** Saturday had the highest average transaction value at approximately **$280.40**, followed by Friday at approximately **$269.24**.

This suggests that Friday and Saturday are particularly important for staffing, stock availability, and promotional planning.

### 2. Which products are purchased most frequently?

Product popularity was measured using distinct transaction counts rather than raw line-item counts.

**Key finding:** Bananas appeared in **24,449 transactions**, representing approximately **14.9% of all checkouts**.

I also compared transaction frequency with revenue contribution to show that the most frequently purchased product is not necessarily the highest-revenue product.

### 3. Which product categories reach the largest share of customers?

Customer penetration was calculated as:

```text
P(C) = n(C) / N
```

where:

- `n(C)` = unique customers purchasing category `C`
- `N` = total number of customers

**Key finding:** Fresh Fruits reached approximately **87.4% of customers**, making produce one of ValueMart's strongest customer touchpoints.

### 4. Can the coffee assortment be reduced without sacrificing most revenue?

I ranked coffee products by revenue and used cumulative revenue analysis to identify the smallest set of products responsible for at least 80% of coffee sales.

**Key finding:**

- 480 coffee products analysed
- 118 products retained
- 362 products identified as potential review or delisting candidates
- approximately **75.4% of the assortment** could be reviewed while preserving around **80.1% of coffee revenue**

This indicates a long-tail assortment with substantial opportunities for SKU rationalisation.

### 5. What would a proposed Tuesday promotion have cost historically?

The proposed promotion offered a 25% discount on Tuesday transactions containing products from at least five different categories.

I identified qualifying transactions, reconstructed transaction totals, and estimated the historical cost of applying the rule.

**Key finding:**

- 13,520 qualifying transactions
- estimated historical discount cost of approximately **$1.07M**
- average discount of approximately **$78.90 per qualifying transaction**

The result shows the potential cost exposure of the promotion. It does not prove whether the promotion would increase future customer spending, since the dataset does not contain an experimental treatment group.

## Additional Insights

### Customer Revenue Concentration

The analysis found that approximately **14.5% of customers generated 50% of total revenue**.

This supports a more targeted customer retention and loyalty strategy rather than applying broad discounts to the full customer base.

### Department Revenue Concentration

Produce and Dairy/Eggs together generated approximately **43.6% of total revenue**.

This highlights the operational importance of availability, replenishment, and stock quality in these departments.

### Low-Traffic Store Hours

Transaction volumes dropped significantly during the overnight period, particularly between midnight and 6 AM.

This creates potential opportunities for more efficient staffing, maintenance, and shelf replenishment.

### Inactive Products

Of the 49,688 products in the catalogue, **13,724 had no recorded transactions** in the analysed dataset.

These products should be investigated further before any delisting decision, since the available data cannot distinguish between newly introduced products, discontinued products, and genuine low-demand items.

## Technologies Used

- PostgreSQL
- Amazon RDS
- SQL
- Python
- Pandas
- NumPy
- Matplotlib
- SQLAlchemy
- Jupyter Notebook

## SQL Techniques Used

The analysis includes practical use of:

- `JOIN`
- `GROUP BY`
- `COUNT(DISTINCT ...)`
- Common Table Expressions
- window functions
- cumulative sums
- ranking
- conditional filtering
- transaction-level aggregation
- customer-level aggregation
- revenue contribution analysis

## Repository Structure

```text
value-mart-retail-analysis/
|
|-- README.md
|-- requirements.txt
|-- .gitignore
|
|-- sql/
|   |-- 01_schema.sql
|   |-- 02_load_data.sql
|   `-- 03_analysis_queries.sql
|
|-- notebooks/
|   `-- valuemart_analysis.ipynb
|
|-- docs/
|   |-- ValueMart_Analysis_Report.pdf
|   `-- ValueMart_Presentation.pdf
|
|-- images/
|   `-- project visualisations
|
`-- data/
    `-- README.md
```

## Data Availability

The original dataset was exported from the client's POS system and is **not included in this public repository**.

This is intentional. The public repository contains the analytical workflow, database schema, SQL, notebook, visualisations, and project documentation without exposing the client's underlying transactional data.

Anyone reproducing the project will need to provide compatible source data or adapt the loading scripts to their own dataset.

## Running the Project

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/value-mart-retail-analysis.git
cd value-mart-retail-analysis
```

### 2. Create a Python environment

```bash
python -m venv .venv
source .venv/bin/activate
```

On Windows:

```bash
.venv\Scripts\activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure PostgreSQL

Create a PostgreSQL database and set your connection string as an environment variable.

Example:

```bash
export DATABASE_URL="postgresql://username:password@localhost/valuemart"
```

Do not commit passwords or database credentials to GitHub.

### 5. Create the database schema

Run:

```text
sql/01_schema.sql
```

Then load your own compatible source data using the loading workflow documented in:

```text
sql/02_load_data.sql
```

### 6. Run the analysis

Open:

```text
notebooks/valuemart_analysis.ipynb
```

and run the notebook after configuring the database connection.

## Project Outputs

The repository includes two business-facing deliverables:

- **ValueMart Analysis Report**, containing methodology, analysis, findings, limitations, and recommendations
- **ValueMart Presentation**, summarising the most important findings for a business audience

## Key Takeaways

The analysis showed that ValueMart's performance is concentrated across a relatively small number of products, departments, customers, and shopping periods.

The strongest opportunities identified were:

- review the long tail of the coffee assortment
- protect availability in high-revenue departments
- focus retention efforts on high-value customers
- reconsider the financial design of the proposed Tuesday promotion
- use low-traffic periods more efficiently for store operations
- investigate inactive catalogue items before continuing to carry them

## Skills Demonstrated

This project demonstrates practical experience in:

- relational database design
- PostgreSQL database setup
- cloud database deployment with Amazon RDS
- SQL analysis
- data validation
- Python-based analysis
- data visualisation
- retail analytics
- business problem solving
- communicating technical findings to non-technical stakeholders

## Notes

This repository is a portfolio version of the project. Client data and credentials have been excluded for confidentiality and security reasons.
