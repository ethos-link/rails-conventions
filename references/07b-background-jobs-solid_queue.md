# Solid Queue

- Verify database role, deployed queue schema, worker entry point and recurring config. Generate installer artifacts with the installed gem.
- Size worker threads, processes, dispatchers and polling against DB capacity. Prefer exact queue names where wildcard discovery is costly.
- For concurrency limits, use a stable tenant-aware key and choose duration and conflict handling from the domain contract.
- Check adapter-specific enqueue errors and transaction behavior for the actual database topology.
- [Solid Queue documentation](https://github.com/rails/solid_queue)
