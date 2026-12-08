# Aircraft Turnaround & Disruption Intelligence

A data pipeline for analyzing US airline delays, cancellations and gaps between consecutive flights operated by the same aircraft. The January–March 2025 run processed 1,645,503 flight records.

## Features

- Ingests and validates monthly flight data.
- Stores data in Parquet, DuckDB and PostgreSQL.
- Calculates delays, cancellations and inferred aircraft turnaround intervals.
- Uses dbt for SQL models and data checks.
- Displays results in Streamlit, with optional Airflow orchestration.

## Results

January–March 2025:

- 1,645,503 flight records processed.
- 80.3% of measured arrivals were on time.
- 30,640 flights were canceled.
- 1,432,291 eligible aircraft intervals identified.

![Flight dashboard](docs/assets/dashboard-live-q1-2025.png)

## Tech stack

Python, SQL, DuckDB, PostgreSQL, Parquet, dbt, Airflow, Streamlit and Docker.

## Run locally

Start Docker Desktop with WSL 2 and run in PowerShell:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\setup.ps1 -Profile lite
.\scripts\run-demo.ps1
```

Open http://localhost:8501 and select Demo.

For the full quarter:

```powershell
docker compose --profile tools run --rm pipeline run --mode live --start 2025-01 --end 2025-03
```

Select Live in the dashboard. For Airflow setup and additional commands, see [operations](docs/OPERATIONS.md).

## Data

[US Bureau of Transportation Statistics](https://www.transtats.bts.gov/DL_SelectFields.aspx?QO_fu146_anzr=b0-gvzr&gnoyr_VQ=FGJ). The dataset covers reporting airlines, not all US flights. Turnaround intervals are inferred from reported flights, not measured ground servicing times.

The full-quarter run used Docker CLI; Airflow was tested separately on the demo. See [findings](docs/FINDINGS.md), [verification](docs/LOCAL_VERIFICATION.md) and [data notices](DATA_NOTICE.md).
