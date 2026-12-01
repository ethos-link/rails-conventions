# Active Record and PostgreSQL

- Keep stable queried business attributes in columns. Use JSONB for flexible payloads. Promote keys when they become part of the domain contract.
- Choose partial, expression, covering or GIN indexes from the predicate, operators and query plan. Follow [Performance](08-performance-caching-and-db.md) for workload evidence and rollout checks.
- Use tenant keys in composite uniqueness constraints for tenant-owned data. Use exclusion constraints for non-overlap and deferrable constraints when transactions need temporary intermediate states.
- Follow the app's primary key strategy. Use database enums for stable sets where removal and rollback constraints are acceptable.
- Give search vectors and read models an owner. Document refresh ownership and freshness for materialized views.
- Check lock behavior and transaction restrictions for schema changes. [Rails PostgreSQL guide](https://edgeguides.rubyonrails.org/active_record_postgresql.html)
