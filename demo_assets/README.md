# Demo assets

Smoke tests and a metadata layer for this demo, added 2026-11-30. Nothing in this folder is SML: AtScale
ignores it, so it does not change the deployed model.

| Path | What it is |
|---|---|
| `nlq_smoke_tests.sql` | One query per demo question (NLQ), plus checks, written against the raw BigQuery tables. Each has an `Expect:` line with the answer the demo should give. |
| `metadata/catalog.yaml` | Agent-readable description of the data: tables, columns, allowed values, joins, metric formulas, glossary, NLQ-to-field mapping. The source of truth for everything else in `metadata/` and `bigquery/`. |
| `metadata/catalog.json`, `dbt/`, `osi/`, `atlan/` | The same catalog rendered for other tools; see `metadata/README.md`. |
| `bigquery/05_metadata.sql` | Table and column COMMENTs for the existing BigQuery tables. Changes no data. |
| `bigquery/06_tags.sql` | Optional tags. |

## Smoke tests

Run from this folder: paste into the BigQuery console, or split the file and run each statement with `bq query --use_legacy_sql=false`.
Compare each result with its `Expect:` line; a difference is either a data change or a model bug.

**Last run:** BigQuery, 2026-11-28: all 19 statements returned rows and match their `Expect:` lines.

## Metadata

Applies comments only; it changes no data:

```bash
bq query --use_legacy_sql=false < bigquery/05_metadata.sql
# optional, needs policy-tag / label privileges:
bq query --use_legacy_sql=false < bigquery/06_tags.sql
```

`catalog.yaml` describes the model as deployed on demo2 on 2026-11-26. If this PR also changes model
metrics, the catalog notes about those issues describe the old behavior until the catalog is re-rendered
after redeploying. To change it, edit `catalog.yaml` and re-render with the `use-case-bundle-generator`
skill (`scripts/emit_metadata.py`); never edit the rendered files by hand.
