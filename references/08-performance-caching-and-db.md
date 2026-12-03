# Performance and Caching

For repositories using the Ethos Link shared infrastructure, apply the [production storage defaults](08a-production-storage.md) before changing database, cache or backup topology.

- Establish the budget and bottleneck. Use production telemetry or a representative workload. Measure the affected path and record request/job latency, SQL count and time, allocations, pool pressure or queue lag as relevant. [Deployment tuning](https://edgeguides.rubyonrails.org/tuning_performance_for_deployment.html) · [Instrumentation](https://edgeguides.rubyonrails.org/active_support_instrumentation.html)
- Inspect real SQL and query plans with representative binds and cardinality. Check whether the fix preserves record counts, ordering, pagination, locks, and read/write consistency. Verify query count growth with realistic collection sizes.
- Justify performance indexes with query plans and workload evidence, including known upcoming access patterns. Check index write cost and rollout locking. Add integrity constraints independently. [PostgreSQL](03a-active-record-postgresql.md)
- Cache after identifying the bottleneck. Name the cached representation, its owner, visibility, invalidation triggers and TTL if used. Verify cold, warm and invalidated behavior. Include tenant, authorization and representation variants where they alter the result. [Rails caching](https://edgeguides.rubyonrails.org/caching_with_rails.html)
- Keep session-specific HTML and CSRF tokens out of shared caches. For private caching or conditional GET, authorize before a possible 304 and verify form submission after session changes. Treat Turbo snapshots, HTTP caches and server fragments as separate layers.
- Compare equivalent successful work with representative data, warmup, cache state and concurrency. Check output, failures, retries and skipped work. Repeat and interleave noisy comparisons. Report sample size, variability and end-to-end impact, or mark the result inconclusive.
