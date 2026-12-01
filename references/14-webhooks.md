# Webhooks

## Inbound

- Verify the raw request with the provider's signature verifier and replay policy before trusting the payload.
- Resolve provider identity within the tenant. Persist a scoped unique delivery/event key and make processing safe to repeat.
- Re-fetch canonical provider state when events are partial or can arrive out of order. Acknowledge only after required work is durably accepted.

## Outbound

- Persist one delivery per event and destination with a uniqueness constraint. Recover pending work after partial fan-out or enqueue failure. Use a dedicated queue when destination latency can starve other work. [Jobs](07-background-jobs-overview.md)
- Enforce [outbound URL policy](09-security-checklist.md#outbound-urls) on every attempt. Scope destinations and links to the tenant. Authorize management and rotate signing credentials on retargeting as required by the contract.
- Sign payloads and timestamps. Bound retries for transient destination failures. Record destination failures separately from application errors. Keep response excerpts capped and scrubbed.
- Track consecutive failures and retention. Add deactivation and explicit reactivation when the delivery contract requires a circuit breaker.
