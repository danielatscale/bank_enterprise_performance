-- 06_tags.sql: bank_enterprise_performance (databricks)
-- Classification tags rendered from metadata/catalog.yaml. OPT-IN: needs tag
-- privileges. Run with `load.sh --with-tags` or by hand after 05_metadata.sql.
-- Names resolved to se_library.bank_enterprise_performance (the demo schema).

ALTER TABLE se_library.bank_enterprise_performance.dim_date SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_calendar_day_2023-07-01_to_2026-06-30');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `date_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `day_of_week` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `day_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `day_of_month` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `month_num` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `month_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `year_month` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `quarter_num` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `quarter_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `year_num` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `is_weekend` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');
ALTER TABLE se_library.bank_enterprise_performance.dim_date ALTER COLUMN `is_month_end` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');

ALTER TABLE se_library.bank_enterprise_performance.dim_line_of_business SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_line_of_business_5_rows');
ALTER TABLE se_library.bank_enterprise_performance.dim_line_of_business ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_line_of_business ALTER COLUMN `lob_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_line_of_business ALTER COLUMN `segment` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.bank_enterprise_performance.dim_market SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_metro_market_30_rows');
ALTER TABLE se_library.bank_enterprise_performance.dim_market ALTER COLUMN `market_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_market ALTER COLUMN `market_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_market ALTER COLUMN `state` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_market ALTER COLUMN `region` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.bank_enterprise_performance.dim_branch SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_branch_1_000_rows');
ALTER TABLE se_library.bank_enterprise_performance.dim_branch ALTER COLUMN `branch_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_branch ALTER COLUMN `branch_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_branch ALTER COLUMN `branch_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_branch ALTER COLUMN `market_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.dim_branch ALTER COLUMN `state` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_branch ALTER COLUMN `region` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');

ALTER TABLE se_library.bank_enterprise_performance.dim_product SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_product_24_rows');
ALTER TABLE se_library.bank_enterprise_performance.dim_product ALTER COLUMN `product_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_product ALTER COLUMN `product_name` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_product ALTER COLUMN `product_category` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_product ALTER COLUMN `line_of_business` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_product ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');

ALTER TABLE se_library.bank_enterprise_performance.dim_risk_rating SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_risk-rating_grade_5_rows');
ALTER TABLE se_library.bank_enterprise_performance.dim_risk_rating ALTER COLUMN `risk_rating_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_risk_rating ALTER COLUMN `rating_grade` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_risk_rating ALTER COLUMN `regulatory_class` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_risk_rating ALTER COLUMN `is_nonperforming` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');

ALTER TABLE se_library.bank_enterprise_performance.dim_customer SET TAGS ('data_role' = 'dimension', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_customer_58_000_rows_50_000_consumer_8_000_commerci');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `customer_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `customer_key` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `customer_name` SET TAGS ('pii' = 'direct', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `customer_type` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `segment` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `industry_vertical` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `revenue_band` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `region` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `state` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.dim_customer ALTER COLUMN `acquisition_date` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');

ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_branch_x_deposit_product_x_customer_segment_x_month');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `deposit_snapshot_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `snapshot_date` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `branch_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `market_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `product_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `customer_segment` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `eom_balance` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `avg_daily_balance` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `account_count` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `accounts_opened` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `accounts_closed` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_deposit_snapshot ALTER COLUMN `interest_expense_mtd` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');

ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_consumer_loan_booked');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `loan_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `origination_date` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `customer_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `branch_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `market_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `product_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `loan_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `current_balance` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `interest_rate_pct` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `term_months` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `fico_band` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `ltv` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `vintage` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `delinquency_status` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_origination ALTER COLUMN `days_past_due` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');

ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_commercial_client_x_payments_product_x_month');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `payment_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `activity_month` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `customer_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `product_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `transaction_count` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `payment_volume_usd` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_payment_transaction ALTER COLUMN `fee_revenue_usd` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');

ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot SET TAGS ('data_role' = 'fact', 'synthetic' = 'true', 'domain' = 'banking', 'grain' = 'one_row_per_cre_middle-market_facility_x_month_snapshot_dated_t');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `facility_snapshot_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `snapshot_date` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `facility_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'attribute');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `customer_id` SET TAGS ('pii' = 'indirect', 'sensitivity' = 'confidential', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `product_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `lob_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `risk_rating_id` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'foreign_key');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `commitment_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `outstanding_balance` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `undrawn_amount` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `interest_income_mtd` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `nim_bps` SET TAGS ('pii' = 'none', 'sensitivity' = 'confidential', 'semantic_role' = 'measure');
ALTER TABLE se_library.bank_enterprise_performance.fact_loan_facility_snapshot ALTER COLUMN `is_nonperforming` SET TAGS ('pii' = 'none', 'sensitivity' = 'internal', 'semantic_role' = 'flag');

