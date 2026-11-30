-- 06_tags.sql: bank_enterprise_performance (bigquery)
-- Classification tags rendered from metadata/catalog.yaml. OPT-IN: needs tag
-- privileges. Run with `load.sh --with-tags` or by hand after 05_metadata.sql.
-- Names resolved to atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE (the demo dataset).

-- BigQuery column classification needs a policy-tag taxonomy, which is
-- project-specific. Column pii/sensitivity live in metadata/catalog.yaml and the
-- Atlan/dbt targets. Table labels below.

ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_date` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "none")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_line_of_business` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "none")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_market` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "none")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_branch` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "none")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "none")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_risk_rating` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "none")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` SET OPTIONS (labels = [("data_role", "dimension"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "direct")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` SET OPTIONS (labels = [("data_role", "fact"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "indirect")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_origination` SET OPTIONS (labels = [("data_role", "fact"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "indirect")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` SET OPTIONS (labels = [("data_role", "fact"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "indirect")]);
ALTER TABLE `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` SET OPTIONS (labels = [("data_role", "fact"), ("synthetic", "true"), ("domain", "banking"), ("max_pii", "indirect")]);
