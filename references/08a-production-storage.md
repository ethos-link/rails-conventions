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
- Use the shared Valkey cache for disposable, regenerable representations.
  Namespace keys by application, environment and representation. Use bounded
  connection pools, short network timeouts, a suitable expiration policy and
  a tested cold-cache/unavailable-cache path. Check its shared memory and
  eviction budget before adding a large or expensive workload.
- Do not assume every Rails cache entry is disposable. Keep authentication
  proof state, rate-limit counters, request idempotency, billing or measurement
  delivery markers, provider cooldowns, capacity/coordination state, privacy
  policy data, and expensive long-lived provider caches on their existing
  verified store. Review library uses of Rails.cache as well as app code.
  If these share Rails.cache, retain the PostgreSQL-backed default and use an
  explicit separate Valkey store only at safe call sites. Do not weaken
  failure behavior or reset live counters as a side effect of a cache migration.
- Keep uploaded objects under the project's private object-storage recovery
  policy. PostgreSQL backs up attachment metadata, not object contents.
  Inventory persistent filesystem files and protect required evidence, keys or
  artifacts independently with encrypted file-only backups. Do not back up
  disposable browser sessions, temporary caches or shared-cluster dumps again.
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
