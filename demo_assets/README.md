# Demo assets

Smoke tests and a metadata layer for this demo, added 2026-11-30 and extended to Snowflake and
Databricks on 2026-12-01. Nothing in this folder is SML: AtScale ignores it, so it does not change the
deployed model.

The demo data is loaded, with identical rows, in all three platforms:

| Platform | Location |
|---|---|
| BigQuery | `atscale-sales-demo.BANK_ENTERPRISE_PERFORMANCE` |
| Snowflake | `SE_DEMO_LIBRARY.BANK_ENTERPRISE_PERFORMANCE` |
| Databricks | `se_library.bank_enterprise_performance` |

| Path | What it is |
|---|---|
| `nlq_smoke_tests.sql` | One query per demo question (NLQ), plus checks, written against the raw BigQuery tables. Each has an `Expect:` line with the answer the demo should give. |
| `<platform>/nlq_smoke_tests.sql` | The same questions, in the same order, in each platform's dialect with that platform's table names. `bigquery/` is identical to the root file. The `Expect:` lines are the same everywhere. |
| `metadata/catalog.yaml` | Agent-readable description of the data: tables, columns, allowed values, joins, metric formulas, glossary, NLQ-to-field mapping. The source of truth for everything else in `metadata/` and the platform folders. |
| `metadata/catalog.json`, `dbt/`, `osi/`, `atlan/` | The same catalog rendered for other tools; see `metadata/README.md`. |
| `<platform>/05_metadata.sql` | Table and column comments for that platform's tables. Changes no data. |
| `<platform>/06_tags.sql` | Optional tags. |

## Smoke tests

Run each platform's file from this folder:

- BigQuery: paste into the console, or split the file and run each statement with `bq query --use_legacy_sql=false`.
- Snowflake: `snow sql -c <connection> -f snowflake/nlq_smoke_tests.sql`, or paste into a worksheet.
- Databricks: paste into the SQL editor.

Compare each result with its `Expect:` line; a difference is either a data change or a model bug.

**Last run:** 2026-12-01, all 19 statements returned rows on BigQuery, Snowflake and Databricks, and the
three platforms (plus duckdb over the source CSVs) returned identical results.

## Metadata

Applies comments only; it changes no data. Already applied on all three platforms.

```bash
bq query --use_legacy_sql=false < bigquery/05_metadata.sql
snow sql -c <connection> -f snowflake/05_metadata.sql
# Databricks: run databricks/05_metadata.sql in the SQL editor (one statement per column)
# optional, needs tag / label privileges: the matching 06_tags.sql
```

`catalog.yaml` describes the model as deployed on demo2 on 2026-11-26. If this PR also changes model
metrics, the catalog notes about those issues describe the old behavior until the catalog is re-rendered
after redeploying. To change it, edit `catalog.yaml` and re-render with the `use-case-bundle-generator`
skill (`scripts/emit_metadata.py`); never edit the rendered files by hand.
