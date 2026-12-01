# Rails API index

- Consult this index before adding a helper, dependency or framework override. Use the installed API when it matches the contract. Verify its signature, defaults and adapter behavior in version-matched docs or source.
- Include public APIs introduced after Rails 6.0 that survive in stable Rails and on main. Check deprecations before adding rows. Use release notes for the full inventory.

| Need | Prefer | Introduced |
| --- | --- | --- |
| Catch unexpected lazy loading | Relation `strict_loading` | [6.1](https://guides.rubyonrails.org/6_1_release_notes.html) |
| Share behavior across record types with separate tables | `delegated_type` | 6.1 |
| Enforce a row invariant in the database | `add_check_constraint` | 6.1 |
| Encrypt persisted attributes | `encrypts` | [7.0](https://guides.rubyonrails.org/7_0_release_notes.html) |
| Run a measured read concurrently with other work | `load_async` | 7.0 |
| Declare canonical attribute normalization | `normalizes` | [7.1](https://guides.rubyonrails.org/7_1_release_notes.html) |
| Issue expiring, purpose-bound record tokens | `generates_token_for` and `find_by_token_for` | 7.1 |
| Compose common table expressions | Relation `with` | 7.1 |
| Specify a partial's accepted inputs | Strict locals | 7.1 |
| Enqueue jobs together | `ActiveJob.perform_all_later` | 7.1 |
| Enforce non-overlap on PostgreSQL | `add_exclusion_constraint` | 7.1 |
| Compose recursive common table expressions | Relation `with_recursive` | [7.2](https://guides.rubyonrails.org/7_2_release_notes.html) |
| Defer an effect until open transactions commit | `ActiveRecord.after_all_transactions_commit` | 7.2 |
| Limit request rates | Controller `rate_limit` | 7.2 |
| Require and permit a structured parameter shape | `params.expect` | [8.0](https://guides.rubyonrails.org/8_0_release_notes.html) |
| Iterate in batches by a stable cursor | `find_each(cursor:)` and `in_batches(cursor:)` | 8.0 |
| Resume a long-running job from checkpoints | `ActiveJob::Continuable` | [8.1](https://guides.rubyonrails.org/8_1_release_notes.html) |
