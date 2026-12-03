# Production storage and backups

For repositories deployed on the Ethos Link shared infrastructure, use these
defaults unless the project documents a different requirement.

- Keep durable application records in PostgreSQL. Give each application its
  own database and least-privilege login. New Rails applications use a separate
  Solid Queue PostgreSQL database on the same cluster. Preserve existing
  PostgreSQL-backed GoodJob installations unless a separate queue migration
  is justified and authorized.
- Infrastructure owns production PostgreSQL backups and point-in-time recovery
  using pgBackRest and its two independent backup repositories. Do not add an
  application-level PostgreSQL dump schedule without a distinct retention or
  recovery requirement. A database on another cluster needs its own backup.
- Configure production `Rails.cache` with Rails' native `:redis_cache_store`
  backed by Valkey. Read connection secrets directly from encrypted Rails
  credentials, namespace by application and environment, bound connection pools,
  and use short connect/read/write timeouts. Cache only disposable, regenerable
  representations. Use native `Rails.cache.fetch` and fragment caching; do not
  introduce `config.x.disposable_cache`, fallback expressions, storage routers or
  wrappers. See the [official Rails caching guide](https://guides.rubyonrails.org/caching_with_rails.html).
- Audit direct and indirect cache callers, including shared gems, controller rate
  limits and framework integrations, before changing the default. Classify each
  entry as disposable, security-sensitive, correctness-critical, coordination or
  persistent domain data. Costly regeneration alone does not make data durable.
- Give security and correctness state explicit PostgreSQL ownership. Prefer
  ordinary Active Record models and database constraints for domain records,
  idempotency receipts, leases and persistent policy data. Shared gems must
  require explicit state-store configuration and never silently use Rails.cache
  for authentication proofs or attempt budgets. Rails controller `rate_limit`
  supports an explicit `store:` argument. Prove concurrent first increments as
  well as increments of existing keys. Solid Cache 1.0.10 locks existing rows
  but does not serialize a missing key's first increment; use ordinary
  RequestLimit records with unique keys and row locking for unguarded budgets.
  Expiring lease records should identify each concurrency claim so an old
  completion cannot release a newer claim.
- An explicitly configured Solid Cache store is appropriate only where its
  expiration and eviction contract fits the state. Security attempt budgets must
  survive disposable-cache eviction, and database failures must not permit
  unlimited attempts. Disable size/age eviction where early loss is unsafe;
  define retention and cleanup separately. Do not retain Solid Cache as the
  implicit Rails.cache default or promote a temporary dual-cache setup as the
  target architecture.
- Prove cache-miss regeneration, unavailable Valkey behavior, namespace isolation,
  security and rate-limit survival after eviction, and idempotency/coordination
  guarantees. Preserve existing jobs and persistent data. Disposable entries need
  no migration; live security state needs an explicit continuity strategy.
- Schedule expiry cleanup through the existing job adapter when protected state
  has global eviction disabled. Remove expired request budgets and leases in
  batches, retain live state and concurrent renewals, and expose failures through
  the existing job monitor. Prefer native store expiry checks over private
  serialization APIs. A documented manual command does not replace a schedule.
- Keep uploaded objects under the project's existing object-storage ownership
  and recovery policy. PostgreSQL backs up attachment metadata, not object
  contents. A mounted directory alone does not justify another backup service.
  Identify the owner of durable local evidence explicitly; do not silently
  classify it as disposable or move it during a cache change. Do not introduce
  a generic production Restic fleet for regenerated files or B2 uploads.
- Local PostgreSQL does not adopt pgBackRest. Autobot development retains its
  existing Restic primary/queue dumps and persistent-file snapshots. Production
  pgBackRest ownership does not imply a local cluster backup transition.
- Use the existing approved shared local PostgreSQL in development and test,
  with project-specific database names. Do not start another server or
  overwrite another application's database to prepare a migration.

Before converting production SQLite, rehearse a consistent source snapshot,
schema-aware import and row-content reconciliation. Preserve IDs, foreign
keys, sequence high-water marks, migration history, queued/scheduled/failed
jobs and external-effect history. Freeze every writer for the final checkpoint;
do not retry completed jobs or blindly restore the old database after new
writes are accepted. Confirm both backup destinations and test restoration;
retain original data and recovery credentials until the rollback and retention
requirements are met.

Check actual deployed configuration and canonical main, not just the prepared
branch. Respect repository deployment boundaries and explicit production
authorization. Record evidence and exceptions in infrastructure's storage
and recovery runbooks; the guidance does not itself authorize deployment,
backup pruning or database deletion.
