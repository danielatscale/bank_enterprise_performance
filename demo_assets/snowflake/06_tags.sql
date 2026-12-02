-- 06_tags.sql: bank_enterprise_performance (snowflake)
-- Classification tags rendered from metadata/catalog.yaml. OPT-IN: needs tag
-- privileges. Run with `load.sh --with-tags` or by hand after 05_metadata.sql.
-- Names resolved to SE_DEMO_LIBRARY.BANK_ENTERPRISE_PERFORMANCE (the demo schema) by the USE SCHEMA line below.

USE SCHEMA SE_DEMO_LIBRARY.BANK_ENTERPRISE_PERFORMANCE;

CREATE TAG IF NOT EXISTS pii ALLOWED_VALUES 'none', 'indirect', 'direct' COMMENT = 'Personal data class';
CREATE TAG IF NOT EXISTS sensitivity ALLOWED_VALUES 'public', 'internal', 'confidential', 'restricted' COMMENT = 'Data sensitivity';
CREATE TAG IF NOT EXISTS semantic_role ALLOWED_VALUES 'key', 'foreign_key', 'attribute', 'measure', 'time', 'flag' COMMENT = 'Column role in the star schema';
CREATE TAG IF NOT EXISTS data_role ALLOWED_VALUES 'fact', 'dimension', 'bridge' COMMENT = 'Table role in the star schema';
CREATE TAG IF NOT EXISTS synthetic ALLOWED_VALUES 'true', 'false' COMMENT = 'Synthetic demo data';

ALTER TABLE dim_date SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_date MODIFY COLUMN date_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE dim_date MODIFY COLUMN day_of_week SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN day_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN day_of_month SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN month_num SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN month_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN year_month SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN quarter_num SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN quarter_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN year_num SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_date MODIFY COLUMN is_weekend SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'flag';
ALTER TABLE dim_date MODIFY COLUMN is_month_end SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'flag';

ALTER TABLE dim_line_of_business SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_line_of_business MODIFY COLUMN lob_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE dim_line_of_business MODIFY COLUMN lob_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_line_of_business MODIFY COLUMN segment SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE dim_market SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_market MODIFY COLUMN market_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE dim_market MODIFY COLUMN market_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_market MODIFY COLUMN state SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_market MODIFY COLUMN region SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE dim_branch SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_branch MODIFY COLUMN branch_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE dim_branch MODIFY COLUMN branch_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_branch MODIFY COLUMN branch_type SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_branch MODIFY COLUMN market_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE dim_branch MODIFY COLUMN state SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_branch MODIFY COLUMN region SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';

ALTER TABLE dim_product SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_product MODIFY COLUMN product_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE dim_product MODIFY COLUMN product_name SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_product MODIFY COLUMN product_category SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_product MODIFY COLUMN line_of_business SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_product MODIFY COLUMN lob_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';

ALTER TABLE dim_risk_rating SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_risk_rating MODIFY COLUMN risk_rating_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE dim_risk_rating MODIFY COLUMN rating_grade SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_risk_rating MODIFY COLUMN regulatory_class SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_risk_rating MODIFY COLUMN is_nonperforming SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'flag';

ALTER TABLE dim_customer SET TAG data_role = 'dimension', synthetic = 'true';
ALTER TABLE dim_customer MODIFY COLUMN customer_id SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'key';
ALTER TABLE dim_customer MODIFY COLUMN customer_key SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN customer_name SET TAG pii = 'direct', sensitivity = 'confidential', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN customer_type SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN segment SET TAG pii = 'indirect', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN industry_vertical SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN revenue_band SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN region SET TAG pii = 'indirect', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN state SET TAG pii = 'indirect', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE dim_customer MODIFY COLUMN acquisition_date SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'attribute';

ALTER TABLE fact_deposit_snapshot SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN deposit_snapshot_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN snapshot_date SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN branch_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN market_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN product_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN customer_segment SET TAG pii = 'indirect', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN eom_balance SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN avg_daily_balance SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN account_count SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN accounts_opened SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN accounts_closed SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_deposit_snapshot MODIFY COLUMN interest_expense_mtd SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';

ALTER TABLE fact_loan_origination SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE fact_loan_origination MODIFY COLUMN loan_id SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'key';
ALTER TABLE fact_loan_origination MODIFY COLUMN origination_date SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_origination MODIFY COLUMN customer_id SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_origination MODIFY COLUMN branch_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_origination MODIFY COLUMN market_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_origination MODIFY COLUMN product_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_origination MODIFY COLUMN loan_amount SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_origination MODIFY COLUMN current_balance SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_origination MODIFY COLUMN interest_rate_pct SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_origination MODIFY COLUMN term_months SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE fact_loan_origination MODIFY COLUMN fico_band SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'attribute';
ALTER TABLE fact_loan_origination MODIFY COLUMN ltv SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_origination MODIFY COLUMN vintage SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'attribute';
ALTER TABLE fact_loan_origination MODIFY COLUMN delinquency_status SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'attribute';
ALTER TABLE fact_loan_origination MODIFY COLUMN days_past_due SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';

ALTER TABLE fact_payment_transaction SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE fact_payment_transaction MODIFY COLUMN payment_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE fact_payment_transaction MODIFY COLUMN activity_month SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_payment_transaction MODIFY COLUMN customer_id SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'foreign_key';
ALTER TABLE fact_payment_transaction MODIFY COLUMN product_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_payment_transaction MODIFY COLUMN transaction_count SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_payment_transaction MODIFY COLUMN payment_volume_usd SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_payment_transaction MODIFY COLUMN fee_revenue_usd SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';

ALTER TABLE fact_loan_facility_snapshot SET TAG data_role = 'fact', synthetic = 'true';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN facility_snapshot_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'key';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN snapshot_date SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN facility_id SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'attribute';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN customer_id SET TAG pii = 'indirect', sensitivity = 'confidential', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN product_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN lob_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN risk_rating_id SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'foreign_key';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN commitment_amount SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN outstanding_balance SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN undrawn_amount SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN interest_income_mtd SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN nim_bps SET TAG pii = 'none', sensitivity = 'confidential', semantic_role = 'measure';
ALTER TABLE fact_loan_facility_snapshot MODIFY COLUMN is_nonperforming SET TAG pii = 'none', sensitivity = 'internal', semantic_role = 'flag';

