# Airline Reservation Database

An MySQL coursework project that models an airline reservation database and demonstrates how relational data can be created, populated, queried and updated.

## Features

- Relational schema creation and sample data insertion
- Querying and updating records
- Nested queries using EXISTS and NOT EXISTS
- Relational algebra solutions and recorded query outputs

## Repository guide

| File | Purpose |
| --- | --- |
| [anikori_airlineschema.sql](anikori_airlineschema.sql) | Creates the database schema. |
| [anikori_airlinedata.sql](anikori_airlinedata.sql) | Inserts sample data. |
| [anikori_airlinedroptable.sql](anikori_airlinedroptable.sql) | Removes project tables during cleanup. |
| [Query 1](anikori_assn3que1.txt) · [Query 2](anikori_assn3que2.txt) · [Query 3](anikori_assn3que3.txt) · [Query 4](anikori_assn3que4.txt) | Assignment query solutions and outputs. |

## Getting started

Use MySQL in a disposable project database. The original assignment transcripts were generated with the MySQL client. The schema script creates the Airline database if it does not exist. Run the following from your terminal with a MySQL account that has permission to create the database:

```bash
mysql -u your_user -p < anikori_airlineschema.sql
mysql -u your_user -p < anikori_airlinedata.sql
```

The drop-table script is for cleanup only; do not run it against a production database.

## Context

COMP 3150, Assignment 3 (Winter 2025).

## Verification

Run `python3 smoke_test.py` for an isolated SQLite compatibility test of the schema, sample data, foreign keys and cleanup. A MySQL server is still needed for full dialect-specific testing.
