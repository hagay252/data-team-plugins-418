---
name: describe-table
description: Summarize a database table's columns, types, and what each likely means
---

# Describe Table

Given a table name, describe that table using its definition in this project. If no table name was given, ask for one.

## 1. Find the definition

Look for the table's definition, such as a `CREATE TABLE` statement under `schema/`. If it isn't there, search the rest of the project (other SQL files, migrations, ORM models).

- Match the name case-insensitively, allowing for quotes, a schema prefix (`public.orders`), and `IF NOT EXISTS`.
- List and read the files in `schema/` directly. It may be gitignored, and content search can silently skip ignored files.

If no definition exists in the project, say so and stop. Do not guess columns from the table name or from queries that use it. If other tables are defined, you may list their names.

## 2. Describe the columns

Name the file the definition came from, then list every column in its defined order:

| Column | Type | Meaning | Join key? |
|---|---|---|---|

- **Type**: exactly as written in the definition.
- **Meaning**: one line of plain English. This is inferred from the name, type, constraints and comments, so say when a column is ambiguous.
- **Join key?**: flag any column that looks like a join key, with the reason:
  - a declared `PRIMARY KEY` or `FOREIGN KEY` / `REFERENCES`
  - a name that suggests a reference to another table, such as `customer_id`. Mark these as "likely", since the definition does not confirm them. Name the target table as fact only if the project defines the relationship.
