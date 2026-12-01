# Background Jobs

- Identify the configured adapter and deployed worker topology. Keep adapter changes explicit. Read [GoodJob](07a-background-jobs-good_job.md) or [Solid Queue](07b-background-jobs-solid_queue.md) when active.
- Keep jobs thin and use Active Job APIs. Pass stable identifiers when deletion, retries or tenant scoping matter. Restore required tenant context and handle missing or stale records deliberately.
- Enqueue after commit when jobs depend on committed state. Verify guarantees for the installed adapter and database topology. Use a durable outbox or reconciliation when a crash between commit and enqueue would lose required work.
- Make retries safe with idempotent writes and external idempotency keys where supported. Separate transient errors, permanent failures and programming defects. Bound retries and outbound timeouts.
- Resume large fan-out from a durable cursor or supported Active Job continuation. Make steps safe to repeat and avoid full-batch transactions.
- Verify enqueue, execution, retry and tenant contracts at the changed boundary. Stagger recurring work when it competes for capacity. [Rails Active Job](https://edgeguides.rubyonrails.org/active_job_basics.html)
