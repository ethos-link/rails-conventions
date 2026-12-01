# Maintenance

- Keep docs on current behavior, supported commands and active work. Fold lasting decisions into maintained docs. Keep execution logs and run artifacts outside version control unless required.
- Before a sweep or refactor, capture the contract and baseline. Verify the first representative unit before expanding. Search relevant callers, string references, routes, locales and docs.
- Fix recurring mistakes at their owner through the native API, shared definition or database constraint first. Add focused behavioral coverage or a targeted check when needed. Prove a new safeguard accepts a valid case and rejects a known bad case.
- Keep Rake tasks thin. Put temporary repairs under the app's one-off namespace, make reruns safe and keep long work outside deploy migrations. Remove completed one-off code, tests and instructions together.
