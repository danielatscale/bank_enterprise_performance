# Metadata: Bank Enterprise Performance

Semantic metadata for the `bank_enterprise_performance` demo bundle, rendered from `catalog.yaml` by
`scripts/emit_metadata.py`. `catalog.yaml` is the source of truth. Change it and
re-render; never edit the rendered files.

## For agents

Read `catalog.yaml` (or `catalog.json`) first. `agent_context` holds the standing
rules for querying this data, including what "now" means. `metrics` holds every
KPI's exact formula and aggregation behavior. `nlqs` maps each demo question to
the metrics, dimensions and filters that answer it.

## Loading each target

| Target | File | How to load |
|---|---|---|
| bigquery comments | `../bigquery/05_metadata.sql` | This bundle's `load.sh` predates metadata: run the file by hand after loading, with the same CLI, connection and variables `load.sh` uses for 02_ddl.sql (exact command in the bundle README, Metadata section). |
| bigquery tags | `../bigquery/06_tags.sql` | Optional, same way as 05_metadata.sql; needs tag privileges. |
| dbt | `dbt/sources.yml` | Copy into a dbt project's `models/`; `dbt test --select source:bank_enterprise_performance` runs the data tests. |
| OSI | `osi/bank_enterprise_performance.osi.yaml` | Import with any OSI-compatible tool. |
| Atlan | `atlan/` | Crawl the warehouse into Atlan first, then: `python atlan/load_atlan.py --help`. |
| Anything else | `catalog.json` | Read directly. |
