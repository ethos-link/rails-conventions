# Solid Queue

- Verify database role, deployed queue schema, worker entry point and recurring config. Generate installer artifacts with the installed gem.
- Size worker threads, processes, dispatchers and polling against DB capacity. Prefer exact queue names where wildcard discovery is costly.
- For concurrency limits, use a stable tenant-aware key and choose duration and conflict handling from the domain contract.
- Check adapter-specific enqueue errors and transaction behavior for the actual database topology.
- Use `SolidQueue::Batch.enqueue` on Solid Queue 1.7+ with its batch schema installed. Callback jobs access `batch`. `on_failure` waits for the batch to finish with a failed job. Check how discarded jobs affect success in the installed version. [Batch support](https://github.com/rails/solid_queue/releases/tag/v1.7.0) · [Solid Queue batches](https://github.com/rails/solid_queue#batch-jobs)
