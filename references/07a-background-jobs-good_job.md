# GoodJob

- Verify the deployed execution mode, queue selection, migrations and worker connection budget. Run the installed generator for schema changes.
- Use stable tenant-aware keys for concurrency controls. Check the installed version's enforcement and retry semantics.
- Monitor queue health. Configure retention for preserved jobs. Keep cron definitions version-controlled and batch properties small and safe under concurrent callbacks.
- Use `GoodJob::Batch.enqueue` for grouped completion. Callback jobs receive `batch` and `context`. `on_discard` fires on the first discard. Use `on_finish` when all jobs must be terminal. [GoodJob batches](https://github.com/bensheldon/good_job#batches)
