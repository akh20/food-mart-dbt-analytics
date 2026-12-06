# Food Mart & Grocery Analytics (dbt Core + BigQuery + GitHub Actions)

An end-to-end Analytics Engineering pipeline built with **dbt Core**, **Google BigQuery**, and **GitHub Actions CI/CD**. It transforms raw grocery retail data into a tested, documented Star Schema ready for BI reporting.

## Architecture & Data Lineage
- **Warehouse:** Google BigQuery (ood_mart_dev)
- **Seeds (seeds/):** Raw CSV extracts for stores, customers, products, and order line items
- **Staging (models/staging/):** Views handling type casting, string standardization, and timestamp parsing
- **Intermediate (models/intermediate/):** Ephemeral transformations enriching line items with product margins and store metadata via custom Jinja macros
- **Marts (models/marts/):**
  - dim_customers: Customer Lifetime Value (LTV), order frequency, and loyalty tiers
  - dim_products: SKU pricing, unit margins, and perishability flags
  - ct_sales: Incremental fact table at the order line-item grain

## Key Engineering Highlights
- **Incremental Modeling:** ct_sales processes only newly arrived order timestamps via is_incremental()
- **Custom Jinja Macros:** Standardized profit calculation via calculate_net_margin
- **Automated Data Quality:** unique, 
ot_null, ccepted_values, and referential integrity (elationships) tests
- **CI/CD Automation:** Every push or pull request triggers GitHub Actions to run dbt build directly against BigQuery

## Quickstart
```bash
git clone https://github.com
cd food-mart-dbt-analytics
python -m venv venv
source venv/bin/activate  # Windows: .\venv\Scripts\activate
pip install -r requirements.txt
dbt build
dbt docs generate && dbt docs serve
```