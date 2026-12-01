# Models and Data

- Put concurrency-sensitive invariants in database constraints. Add model validation where callers need feedback. Use transactions for changes that must succeed together. [Rails validations](https://edgeguides.rubyonrails.org/active_record_validations.html)
- Consider a state record when actor, time, reason, history or independent lifecycle matters. Make transitions explicit. Reserve callbacks for effects that must follow every relevant write, and check bulk-write paths that bypass them. [Rails callbacks](https://edgeguides.rubyonrails.org/active_record_callbacks.html)
- Keep migrations independent of current application models. Use migration-local SQL or a narrowly scoped migration-local model. Keep schema changes reversible where practical. [Rails migrations](https://edgeguides.rubyonrails.org/active_record_migrations.html)
- Stage live replacements across releases when versions overlap. Add the new shape, dual-write if needed, backfill, switch reads, then remove the old shape after consumers stop using it. Clean data before adding stricter constraints.
- Put long backfills outside the deploy migration window. Record preconditions, preview the scope, work in bounded batches and make reruns safe.
- Map only observed provider fields. Apply domain defaults at the owner. Normalize source shape at the ingestion boundary and preserve missing versus null when the provider contract distinguishes them.
- Use [Performance](08-performance-caching-and-db.md) for query/index decisions and [PostgreSQL](03a-active-record-postgresql.md) for adapter-specific choices.
