# fabric-metadata-logistics-pipeline

End-to-end metadata-driven Medallion ETL pipeline built in **Microsoft Fabric** (Lakehouses, Data Warehouse, PySpark & Data Pipelines) using SQL control tables to ingest, standardize, and model **Account** and **Equipment** data into Gold star-schema tables.

## Architecture Overview

![Architecture Diagram](Architecture/Diagram.webp)

```mermaid
flowchart LR
    subgraph Control["DW.CONFIGURATION (Control Tables)"]
        Lock["pipeline_run_status"]
        CfgB["OBJECTS_CONFIGURATION_TABLE"]
        CfgS["SILVER_CONFIGURATION_TABLE & Column_Mapping"]
        CfgG["GOLD_OBJECTS_CONFIGURATION"]
    end

    subgraph Orch["Fabric Data Pipelines"]
        Master["file_data_master_pl"]
        Child["data_transfer_pipeline"]
    end

    subgraph Medallion["Microsoft Fabric OneLake"]
        Raw["Files/Raw/in/*.csv"]
        Bronze["Bronze Lakehouse<br/>dbo.Account, dbo.Equipment"]
        Archive["Files/Processed/<Object>/"]
        Silver["Silver Lakehouse<br/>silver.dbo.Account, silver.dbo.Equipment"]
        Gold["Gold Lakehouse<br/>DIM_ACCOUNT_DETAILS, FACT_EQUIPMENT"]
    end

    Master --> Lock
    Master --> Child
    Child --> Bronze
    Raw --> Bronze
    Bronze --> Archive
    CfgB -.-> Bronze
    Child --> Silver
    Bronze --> Silver
    CfgS -.-> Silver
    Child --> Gold
    Silver --> Gold
    CfgG -.-> Gold
```

## Repository Structure

```text
fabric-metadata-logistics-pipeline/
├── README.md
├── Architecture/
│   └── Diagram.webp
├── config/
│   ├── PIPELINE_RUN_STATUS.sql
│   ├── logistic_ddl_config.sql
│   ├── bronze_to_silver_config.sql
│   ├── column_mapping_silver.sql
│   └── silver_to_gold_config.sql
├── ddl/
│   ├── bronze_ddl.ipynb
│   ├── silver_ddl.ipynb
│   └── gold_ddl.ipynb
├── docs/
│   ├── file_data_master_pl.png
│   └── data_transfer_pipeline.png
├── notebooks/
│   ├── bronze_initial_full_load.ipynb
│   ├── bronze_to_silver_load.ipynb
│   └── silver_to_gold load.ipynb
├── pipeline/
│   ├── file_data_master_pl_json_code.txt
│   └── data_transfer_pipeline_json_code.txt
└── sample_data/
    ├── Account.csv
    └── Equipment.csv
```

## Setup & Execution Order

1. **Control tables (`config/`)**: Create and seed `pipeline_run_status`, `OBJECTS_CONFIGURATION_TABLE`, `SILVER_CONFIGURATION_TABLE`, `Column_Mapping`, and `GOLD_OBJECTS_CONFIGURATION` in `DW.CONFIGURATION`.
2. **Table DDLs (`ddl/`)**: Run `bronze_ddl.ipynb`, `silver_ddl.ipynb`, and `gold_ddl.ipynb` in their respective Lakehouses.
3. **Raw files (`sample_data/`)**: Stage `Account.csv` and `Equipment.csv` under `Files/Raw/in/Account/` and `Files/Raw/in/Equipment/`.
4. **Pipelines (`pipeline/`)**: Recreate or reference `file_data_master_pl` and `data_transfer_pipeline` with your workspace/warehouse IDs, then run `file_data_master_pl` to execute Bronze → Silver → Gold sequentially.

## Notes
- Exported pipeline JSON definitions retain workspace and artifact identifiers from the original Fabric export and are provided for reference.