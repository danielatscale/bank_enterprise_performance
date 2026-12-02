-- nlq_smoke_tests.sql — bank_enterprise_performance (BigQuery Standard SQL)
-- One query per brief NLQ. Each is the SQL a semantic layer should generate for the
-- natural-language question. Target names are the resolved, literal fully-qualified
-- names for atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE — run directly in a BigQuery worksheet.
-- Current snapshot ("now", "this month", "this quarter", "YTD"): 2026-06 (window 2023-07-01..2026-06-30;
-- monthly snapshot rows are dated the 1st of the month, so the latest snapshot_date is 2026-06-01).
-- Names: literal (no substitution). Primary warehouse BigQuery; the same tables also live on Snowflake in
-- BANK_ENTERPRISE_PERFORMANCE_DEMO.BANK_ENTERPRISE_PERFORMANCE (schema checked 2026-11-28) — swap the qualifier to run there.
-- Run on BigQuery 2026-11-28: all 19 statements returned rows and match their Expect: lines.
-- Expect: lines are the real seed-42 results, checked locally with scripts/smoke_check_duckdb.py on 2026-11-26
-- (backfill, skill 1.7.0). Headline numbers also cross-checked against the AtScale demo2 model the same day.
--
-- Areas: [A] Retail Deposits  [B] Consumer Lending  [C] Commercial Payments
--        [D] CRE / Middle Market   [X] Cross-line-of-business (the unified-model payoff)

-- ============================================================
-- A1: "Show total deposit balances by region and product for the last 12 months."
-- Last 12 months = snapshots 2025-07-01..2026-06-01. eom_balance is semi-additive: one row per snapshot.
-- Expect: 192 rows (4 regions x 4 categories x 12 months); e.g. Great Lakes Money Market 2025-07 = $12,334.8M.
--   2026-06 totals by region: Great Lakes $35.85B, Northeast $31.56B, Rocky Mountains $30.21B, Pacific $19.91B
--   (AtScale demo2 model, 2026-11-26: same four values to the cent).
-- ============================================================
SELECT
  b.region,
  pr.product_category,
  s.snapshot_date,
  ROUND(SUM(s.eom_balance) / 1e6, 1) AS deposits_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` s
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_branch`  b  USING (branch_id)
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` pr USING (product_id)
WHERE s.snapshot_date >= DATE '2025-07-01'
GROUP BY b.region, pr.product_category, s.snapshot_date
ORDER BY s.snapshot_date, b.region, pr.product_category;

-- ============================================================
-- A2: "Which branches grew deposits fastest quarter-over-quarter?"
-- QoQ = snapshot 2026-06-01 vs 2026-03-01.
-- Expect: Denver CO and Boise ID branches fill the top (Denver CO Branch #23 10.9%, #05 10.6%, Boise ID #33 10.6%).
--   Over the full window those two markets grow ~191% vs ~42.8% for the rest of Rocky Mountains (story A3).
-- ============================================================
WITH q AS (
  SELECT s.branch_id, s.snapshot_date, SUM(s.eom_balance) bal
  FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` s
  WHERE s.snapshot_date IN (DATE '2026-03-01', DATE '2026-06-01')
  GROUP BY s.branch_id, s.snapshot_date
)
SELECT b.branch_name, b.market_id, m.market_name, m.region,
  ROUND(MAX(IF(q.snapshot_date = DATE '2026-06-01', q.bal, NULL)) /
        MAX(IF(q.snapshot_date = DATE '2026-03-01', q.bal, NULL)) - 1, 3) * 100 AS qoq_growth_pct
FROM q
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_branch` b USING (branch_id)
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_market` m USING (market_id)
GROUP BY b.branch_name, b.market_id, m.market_name, m.region
ORDER BY qoq_growth_pct DESC, b.branch_name  -- tie-breaker: same rows on every platform
LIMIT 20;

-- ============================================================
-- A3: "What is our deposit mix by customer segment?"
-- Expect (2026-06-01): Mass Market $51,353.2M 43.7%, Mass Affluent $36,039.9M 30.7%, Private / HNW $20,804.5M 17.7%,
--   Small Business $9,334.7M 7.9%. Total $117.5B.
-- ============================================================
SELECT
  s.customer_segment,
  ROUND(SUM(s.eom_balance) / 1e6, 1) AS deposits_musd,
  ROUND(SUM(s.eom_balance) / SUM(SUM(s.eom_balance)) OVER () * 100, 1) AS pct_of_book
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` s
WHERE s.snapshot_date = DATE '2026-06-01'
GROUP BY s.customer_segment
ORDER BY deposits_musd DESC;

-- ============================================================
-- A4: "Where is deposit attrition highest?"
-- Last quarter = snapshots 2026-04-01..2026-06-01.
-- Expect: Pacific / Mass Market 215,755 closures, ~2.9x the next (Great Lakes / Mass Market 74,866). Its monthly
--   closure rate jumps from 0.8% to 4.3% of accounts from 2026-03 (story A2).
-- ============================================================
SELECT b.region, s.customer_segment,
  SUM(s.accounts_closed) AS accounts_closed_last_qtr
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` s
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_branch` b USING (branch_id)
WHERE s.snapshot_date >= DATE '2026-04-01'
GROUP BY b.region, s.customer_segment
ORDER BY accounts_closed_last_qtr DESC, b.region, s.customer_segment
LIMIT 10;

-- ============================================================
-- B1: "What were home equity (HELOC) originations by state, this quarter vs last?"
-- This quarter = 2026-Q2, last = 2026-Q1 (shown back to 2025-Q3 for contrast).
-- Expect: 2026-Q2 OH 1,662 ($149.3M), PA 737, NY 709 lead. OH+NY+PA booked 2,959 (Q1) and 3,108 (Q2) HELOCs
--   vs ~850-930 a quarter during 2025 (story B1).
-- ============================================================
SELECT
  m.state,
  FORMAT_DATE('%Y-Q%Q', o.origination_date) AS orig_quarter,
  COUNT(*) AS heloc_originations,
  ROUND(SUM(o.loan_amount) / 1e6, 1) AS originated_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_origination` o
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` p USING (product_id)
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_market`  m USING (market_id)
WHERE p.product_name = 'Home Equity Line (HELOC)'
  AND o.origination_date >= DATE '2025-07-01'
GROUP BY m.state, orig_quarter
ORDER BY orig_quarter DESC, heloc_originations DESC;

-- ============================================================
-- B2: "Show 30/60/90-day delinquency rates by loan vintage."
-- Expect: 36 vintages. 2024-01..2024-06 run 14.4-15.7% any-DPD (30+60+90+) vs 5.56% for all other vintages
--   combined (2024-H1 pooled 14.66%; 90+ DPD 4.83% vs 1.79%) (story B2).
-- ============================================================
SELECT
  o.vintage,
  COUNT(*) AS loans,
  ROUND(COUNTIF(o.delinquency_status = '30 DPD') / COUNT(*) * 100, 2) AS pct_30dpd,
  ROUND(COUNTIF(o.delinquency_status = '60 DPD') / COUNT(*) * 100, 2) AS pct_60dpd,
  ROUND(COUNTIF(o.delinquency_status = '90+ DPD') / COUNT(*) * 100, 2) AS pct_90plus
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_origination` o
GROUP BY o.vintage
ORDER BY o.vintage;

-- ============================================================
-- B3: "Compare average loan size and rate across mortgage vs HELOC."
-- Expect: 30-Year Fixed $315,968 @ 6.39%; 15-Year Fixed $262,366 @ 5.83%; HELOC $88,451 @ 8.59%;
--   Home Equity Loan $51,590 @ 7.88%. (Average Loan Size = SUM(loan_amount)/COUNT, same as AVG.)
-- ============================================================
SELECT
  p.product_name,
  COUNT(*) AS loans,
  ROUND(AVG(o.loan_amount), 0) AS avg_loan_amount,
  ROUND(AVG(o.interest_rate_pct), 2) AS avg_rate_pct
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_origination` o
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` p USING (product_id)
WHERE p.product_category IN ('Mortgage', 'Home Equity')
GROUP BY p.product_name
ORDER BY avg_loan_amount DESC;

-- ============================================================
-- B4: "Which markets have the highest indirect auto loan volume?"
-- Expect: Cleveland OH 6,952 ($237.2M), Detroit MI 5,488, Columbus OH 4,572, Buffalo NY 3,822 are the top four
--   (34.7% of all 60,000 indirect auto loans) (story B4). Indirect auto any-DPD is 11.54%, the highest product
--   (story B3; AtScale demo2 model, 2026-11-26: Any-DPD Rate 0.11542).
-- ============================================================
SELECT m.market_name, m.state,
  COUNT(*) AS auto_loans,
  ROUND(SUM(o.loan_amount) / 1e6, 1) AS originated_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_origination` o
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` p USING (product_id)
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_market`  m USING (market_id)
WHERE p.product_name = 'Indirect Auto Loan'
GROUP BY m.market_name, m.state
ORDER BY auto_loans DESC, m.market_name, m.state
LIMIT 10;

-- ============================================================
-- C1: "Show commercial payments fee revenue by product and industry vertical, YTD."
-- YTD = activity_month 2026-01-01..2026-06-01.
-- Expect: Healthcare and Technology take the top two rows (Healthcare / Domestic Wire $28.23M, Technology /
--   Domestic Wire $20.36M). YTD fee revenue by vertical: Healthcare $102.52M, Technology $81.72M, Industrial $57.46M.
--   By product, Domestic Wire ($100.63M) and Commercial Card ($71.64M) lead YTD (story C1).
-- ============================================================
SELECT
  c.industry_vertical,
  p.product_name,
  ROUND(SUM(t.fee_revenue_usd) / 1e6, 2) AS fee_revenue_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` t
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product`  p USING (product_id)
WHERE t.activity_month >= DATE '2026-01-01'
GROUP BY c.industry_vertical, p.product_name
ORDER BY fee_revenue_musd DESC, c.industry_vertical, p.product_name
LIMIT 25;

-- C1 check: the vertical and product totals the C1 story quotes (the query above is capped at 25 rows).
-- Expect: BigQuery, run 2026-11-28: vertical Healthcare 102.52, Technology 81.72, Industrial 57.46;
--         product Domestic Wire 100.63, Commercial Card 71.64 ($M, YTD 2026-01..06).
SELECT 'vertical' AS cut, c.industry_vertical AS name, ROUND(SUM(t.fee_revenue_usd) / 1e6, 2) AS fee_revenue_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` t
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
WHERE t.activity_month >= DATE '2026-01-01'
GROUP BY c.industry_vertical
UNION ALL
SELECT 'product', p.product_name, ROUND(SUM(t.fee_revenue_usd) / 1e6, 2)
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` t
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` p USING (product_id)
WHERE t.activity_month >= DATE '2026-01-01'
GROUP BY p.product_name
ORDER BY cut, fee_revenue_musd DESC;

-- ============================================================
-- C2: "Which treasury / payment products are growing fastest year-over-year?"
-- Growth = last 12 months (2025-07..2026-06) vs first 12 months (2023-07..2024-06) of fee revenue.
-- Expect: Real-Time Payments +109.4% ($4.90M -> $10.27M), Commercial Card +72.6% ($78.14M -> $134.84M), then
--   Merchant Services +34.6% (story C2).
-- ============================================================
SELECT
  p.product_name,
  ROUND(SUM(IF(t.activity_month < DATE '2024-07-01', t.fee_revenue_usd, 0)) / 1e6, 2) AS first_12mo_musd,
  ROUND(SUM(IF(t.activity_month >= DATE '2025-07-01', t.fee_revenue_usd, 0)) / 1e6, 2) AS last_12mo_musd,
  ROUND(SAFE_DIVIDE(
    SUM(IF(t.activity_month >= DATE '2025-07-01', t.fee_revenue_usd, 0)),
    SUM(IF(t.activity_month < DATE '2024-07-01', t.fee_revenue_usd, 0))) - 1, 3) * 100 AS growth_pct
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` t
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` p USING (product_id)
GROUP BY p.product_name
ORDER BY growth_pct DESC;

-- ============================================================
-- C3: "What is payments revenue growth year-over-year?"
-- Added in the 2026-11-26 backfill: this brief NLQ had no query. YoY = last 12 months (2025-07..2026-06) vs the
-- prior 12 months (2024-07..2025-06); YTD 2026 (Jan-Jun) vs the same months of 2025 shown alongside.
-- Expect: $723.4M vs $619.2M = +16.8% YoY; YTD $373.4M vs $320.6M = +16.5%. DATA FINDING: use_case.md story C3
--   says ~15% "first-12mo -> last-12mo"; first-12 -> last-12 is actually +36.5% ($530.1M -> $723.4M, two years
--   apart). The ~15% figure matches the year-over-year growth (16.8%), not the first-to-last comparison.
-- ============================================================
SELECT
  ROUND(SUM(IF(t.activity_month >= DATE '2024-07-01' AND t.activity_month < DATE '2025-07-01', t.fee_revenue_usd, 0)) / 1e6, 1) AS prior_12mo_musd,
  ROUND(SUM(IF(t.activity_month >= DATE '2025-07-01', t.fee_revenue_usd, 0)) / 1e6, 1) AS last_12mo_musd,
  ROUND((SAFE_DIVIDE(
    SUM(IF(t.activity_month >= DATE '2025-07-01', t.fee_revenue_usd, 0)),
    SUM(IF(t.activity_month >= DATE '2024-07-01' AND t.activity_month < DATE '2025-07-01', t.fee_revenue_usd, 0))) - 1) * 100, 1) AS yoy_growth_pct,
  ROUND(SUM(IF(t.activity_month >= DATE '2025-01-01' AND t.activity_month < DATE '2025-07-01', t.fee_revenue_usd, 0)) / 1e6, 1) AS ytd_2025_musd,
  ROUND(SUM(IF(t.activity_month >= DATE '2026-01-01', t.fee_revenue_usd, 0)) / 1e6, 1) AS ytd_2026_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` t;

-- ============================================================
-- C4: "Who are our top fee-income commercial clients this quarter?"
-- This quarter = activity_month 2026-04-01..2026-06-01.
-- Expect: Technology Group 05845 $0.57M, Technology Holdings 07334 $0.43M, Technology Systems 00715 $0.40M,
--   Healthcare Partners 00182 $0.38M lead. DATA FINDING: the planted 12 marquee clients (9x fee multiplier) do not
--   stand out as a clear break: the top 15 decline smoothly from $0.57M to $0.29M, and the top 12 clients over the
--   whole window earn 2.5% of fee revenue, averaging 12.8x the other clients (story C4).
-- ============================================================
SELECT
  c.customer_name, c.industry_vertical, c.segment,
  ROUND(SUM(t.fee_revenue_usd) / 1e6, 2) AS fee_revenue_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_payment_transaction` t
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
WHERE t.activity_month >= DATE '2026-04-01'
GROUP BY c.customer_name, c.industry_vertical, c.segment
ORDER BY SUM(t.fee_revenue_usd) DESC, c.customer_name  -- unrounded value + name: no ties at the LIMIT
LIMIT 15;

-- ============================================================
-- D1: "Show loan commitments and outstandings by sector and region (current)."
-- Current = snapshot 2026-06-01 (commitment/outstanding are semi-additive).
-- Expect: 28 rows (7 verticals x 4 customer regions); Healthcare / Great Lakes leads at $5.70B committed,
--   $4.42B outstanding. Totals: $91.41B committed, $69.40B outstanding.
-- ============================================================
SELECT
  c.industry_vertical,
  c.region,
  ROUND(SUM(f.commitment_amount) / 1e9, 2) AS commitments_busd,
  ROUND(SUM(f.outstanding_balance) / 1e9, 2) AS outstanding_busd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` f
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
WHERE f.snapshot_date = DATE '2026-06-01'
GROUP BY c.industry_vertical, c.region
ORDER BY outstanding_busd DESC;

-- ============================================================
-- D2: "What is the credit-quality (risk rating) mix of the portfolio?"
-- Expect (2026-06-01): Pass 84.2% (4-6 Acceptable $36.11B 52.0%, 1-3 Strong $22.34B 32.2%), Criticized 9.7%
--   ($6.70B), Classified 6.2% (Substandard $3.59B 5.2%, Doubtful $0.66B 1.0%) (story D2; AtScale demo2 model,
--   2026-11-26: Pass $58.45B, Criticized $6.70B, Classified $4.25B).
-- ============================================================
SELECT
  r.regulatory_class, r.rating_grade,
  ROUND(SUM(f.outstanding_balance) / 1e9, 2) AS outstanding_busd,
  ROUND(SUM(f.outstanding_balance) / SUM(SUM(f.outstanding_balance)) OVER () * 100, 1) AS pct
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` f
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_risk_rating` r USING (risk_rating_id)
WHERE f.snapshot_date = DATE '2026-06-01'
GROUP BY r.regulatory_class, r.rating_grade
ORDER BY outstanding_busd DESC;

-- ============================================================
-- D3: "Which sectors have rising non-performing balances?"
-- Final 6 months = snapshots 2025-12-01..2026-06-01.
-- Expect: Real Estate non-performing balance rises from $421.6M (2025-12) to $1,440.7M (2026-06); every other
--   vertical moves by less than $70M. The jump lands in 2026-04 (facilities migrate to Special Mention in
--   2026-01..03, then to Substandard). Real Estate CRE Term + Bridge NPL share: 2.5% -> 20.5%; all Real Estate
--   CRE products: 2.9% -> 15.2% (story D1).
-- ============================================================
SELECT
  c.industry_vertical,
  f.snapshot_date,
  ROUND(SUM(IF(f.is_nonperforming, f.outstanding_balance, 0)) / 1e6, 1) AS nonperforming_musd
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` f
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
WHERE f.snapshot_date >= DATE '2025-12-01'
GROUP BY c.industry_vertical, f.snapshot_date
ORDER BY f.snapshot_date, nonperforming_musd DESC;

-- ============================================================
-- D4: "Show net interest margin (NIM) by loan type over the last 8 quarters."
-- nim_bps is a ratio — average it, never sum it. Last 8 quarters = Q3 2024..Q2 2026 (query returns all 12).
-- Expect: NIM is fixed per facility, so each product is flat across quarters: CRE Bridge ~539 bps (highest),
--   CRE Construction ~410, C&I Revolving ~367, C&I Term ~310, Equipment Finance ~289, CRE Term ~271 (lowest).
-- ============================================================
SELECT
  p.product_name,
  d.quarter_name,
  ROUND(AVG(f.nim_bps), 0) AS avg_nim_bps
FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` f
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_product` p USING (product_id)
JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_date`    d ON d.date_id = f.snapshot_date
GROUP BY p.product_name, d.quarter_name
ORDER BY p.product_name, d.quarter_name;

-- ============================================================
-- X1: "Show total balances across Consumer and Commercial by region."
-- The unified-model payoff: consumer deposits (by branch region) + commercial outstandings (by customer region)
-- as of 2026-06-01. Consumer loan balances are not included (fact_loan_origination.current_balance would add
-- Great Lakes $10.95B, Northeast $8.75B, Pacific $3.70B, Rocky Mountains $2.40B).
-- Expect: Great Lakes $35.85B / $23.68B, Northeast $31.56B / $20.81B, Pacific $19.91B / $14.01B,
--   Rocky Mountains $30.21B / $10.90B.
-- ============================================================
WITH consumer_deposits AS (
  SELECT b.region, SUM(s.eom_balance) AS bal
  FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` s
  JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_branch` b USING (branch_id)
  WHERE s.snapshot_date = DATE '2026-06-01'
  GROUP BY b.region
),
commercial_outstanding AS (
  SELECT c.region, SUM(f.outstanding_balance) AS bal
  FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` f
  JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
  WHERE f.snapshot_date = DATE '2026-06-01'
  GROUP BY c.region
)
SELECT
  COALESCE(cd.region, co.region) AS region,
  ROUND(COALESCE(cd.bal, 0) / 1e9, 2) AS consumer_deposits_busd,
  ROUND(COALESCE(co.bal, 0) / 1e9, 2) AS commercial_outstanding_busd
FROM consumer_deposits cd
FULL OUTER JOIN commercial_outstanding co USING (region)
ORDER BY region;

-- ============================================================
-- X2: "Which regions over-index on commercial vs consumer?"
-- Commercial share = commercial outstanding / (consumer deposits + commercial outstanding), 2026-06-01.
-- Expect: Pacific 41.3%, Great Lakes 39.8%, Northeast 39.7% commercial; Rocky Mountains 26.5% (consumer-heavy
--   after its deposit surge).
-- ============================================================
WITH consumer_bal AS (
  SELECT b.region, SUM(s.eom_balance) AS bal
  FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_deposit_snapshot` s
  JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_branch` b USING (branch_id)
  WHERE s.snapshot_date = DATE '2026-06-01' GROUP BY b.region
),
commercial_bal AS (
  SELECT c.region, SUM(f.outstanding_balance) AS bal
  FROM `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.fact_loan_facility_snapshot` f
  JOIN `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE.dim_customer` c USING (customer_id)
  WHERE f.snapshot_date = DATE '2026-06-01' GROUP BY c.region
)
SELECT cb.region,
  ROUND(kb.bal / (kb.bal + cb.bal) * 100, 1) AS commercial_share_pct,
  ROUND(cb.bal / (kb.bal + cb.bal) * 100, 1) AS consumer_share_pct
FROM consumer_bal cb JOIN commercial_bal kb USING (region)
ORDER BY commercial_share_pct DESC;
