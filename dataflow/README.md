# dataflow_urbancart: exported from DataFlow

- `configs/bronze_sources/`: 7 item(s)
- `configs/silver_configs/`: 7 item(s)
- `configs/gold_configs/`: 12 item(s)
- `configs/dashboards/`: 11 item(s)
- `bundle/`: Databricks Asset Bundle. See `bundle/README.md` (`databricks bundle validate`, then `deploy`).

The JSON files are the saved configs exactly as DataFlow stores them in the catalog's `metadata` schema.
Keep them in Git to track changes. No credentials are included: API keys stay in the Databricks secret scope.
