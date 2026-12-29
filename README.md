# Financial Transaction Data Platform

## Overview

This is a personal data engineering project focused on building an end-to-end financial data platform. The goal is to simulate how a large financial institution processes, stores and manages credit card transaction data across multiple systems.

I started this project to gain more practical experience with data engineering, particularly database architecture, distributed processing, cloud platforms and building reliable data pipelines.

The project will use over one million synthetic financial transactions, along with customer, account, merchant and risk event data.

## Business Questions

- Which merchant categories generate the most transaction volume?
- What factors are associated with declined transactions?
- How do customer spending patterns change over time?
- Which transactions show potentially suspicious activity?
- Which customers are approaching their credit limits?
- How does transaction activity vary across geographic regions?

## Engineering Goals

- Integrate data from relational databases, NoSQL databases and APIs.
- Build automated, incremental ETL pipelines.
- Separate transactional and analytical workloads (OLTP and OLAP).
- Implement Bronze, Silver and Gold data layers.
- Improve query performance through indexing and partitioning.
- Handle duplicate, missing and invalid records.
- Implement automated testing, logging and pipeline monitoring.
- Explore database replication, recovery and high availability.
- Apply data security, privacy and governance practices.

## Planned Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | Data processing and automation |
| SQL | Database development and querying |
| PostgreSQL | Transactional database |
| MongoDB | Risk event storage |
| FastAPI | API integration |
| Databricks / PySpark | Distributed data processing |
| Delta Lake / Parquet | Data storage |
| Google BigQuery | Cloud data warehouse |
| Pytest | Automated testing |
| Docker | Containerization |
| Power BI | Financial reporting |

## Project Progress

- [x] Repository setup
- [ ] Business requirements and architecture
- [ ] Relational database development
- [ ] Synthetic data generation
- [ ] API and NoSQL integration
- [ ] ETL pipeline development
- [ ] Distributed data processing
- [ ] Cloud data warehouse
- [ ] Performance optimization
- [ ] Testing and monitoring
- [ ] Security and data governance
- [ ] Financial reporting

## Data

All data used in this project will be synthetically generated. No real customer information or financial records will be used.

## Status

Currently in development. Documentation, implementation details and performance benchmarks will be added as the project progresses.
