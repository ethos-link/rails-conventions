# Active Record and PostgreSQL

- Use Rails' PostgreSQL adapter and migration APIs before writing custom SQL or Ruby substitutes. Enable required extensions with `enable_extension`. Verify PostgreSQL version, extension availability and migration privileges in each environment.
- Keep stable, queried business attributes in typed columns. Use JSONB for flexible payloads, native ranges for spans, and generated columns for database-derived values. Promote JSONB keys when they become part of the domain contract.
- Enforce invariants with native constraints. Use `add_exclusion_constraint` for non-overlap and consider `btree_gist` when combining scalar equality with range overlap. Use deferrable constraints when a transaction needs temporary intermediate states.
- Choose partial, expression, covering or GIN indexes from the predicate and query plan. Consider PostgreSQL full-text search for lexical queries and `pg_trgm` for trigram similarity. Use [Performance](08-performance-caching-and-db.md) for workload evidence.
- Keep tenant keys in composite uniqueness constraints. Follow the app's primary key strategy. Use database enums for stable sets where removal and rollback constraints are acceptable.
- Check rollout locks and transaction restrictions. Verify that schema dumps can recreate the PostgreSQL features used. Use SQL schema dumps when the installed Rails schema dumper cannot represent required objects. [Rails PostgreSQL guide](https://guides.rubyonrails.org/v8.1/active_record_postgresql.html)
