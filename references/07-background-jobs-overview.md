# Background Jobs

- Identify the configured adapter and deployed worker topology. Keep adapter changes explicit. Read [GoodJob](07a-background-jobs-good_job.md) or [Solid Queue](07b-background-jobs-solid_queue.md) when active.
- Keep jobs thin and use Active Job APIs. Pass stable identifiers when deletion, retries or tenant scoping matter. Restore required tenant context and handle missing or stale records deliberately.
- Enqueue after commit when jobs depend on committed state. Verify guarantees for the installed adapter and database topology. Use a durable outbox or reconciliation when a crash between commit and enqueue would lose required work.
- Make retries safe with idempotent writes and external idempotency keys where supported. Separate transient errors, permanent failures and programming defects. Bound retries and outbound timeouts.
- Verify enqueue, execution, retry and tenant contracts at the changed boundary. Stagger recurring work when it competes for capacity. [Rails Active Job](https://edgeguides.rubyonrails.org/active_job_basics.html)

## Continuations and batches

- Use `ActiveJob::Continuable` for long-running work that must resume on either adapter. Check installed Rails and adapter support. Checkpoint stable steps or cursors. Advance progress after the effect commits and make replay safe. Verify a shutdown or retry resumes without losing or duplicating effects.
- Use the active adapter's batch API for independent jobs that need group progress or completion callbacks. Keep callbacks idempotent and verify success, failure and retry semantics against the installed adapter. If a continuation produces a batch, keep the batch open until the producer finishes scheduling.
- Use `ActiveJob.perform_all_later` when only bulk enqueueing is needed and the individual enqueue callbacks are dispensable. [Active Job](https://guides.rubyonrails.org/v8.1/active_job_basics.html)
