# Security

- Retain the installed Rails CSRF strategy on session-authenticated requests. Check active defaults and installed source for token and Fetch Metadata behavior. Avoid controller overrides that accept headers outside that strategy. Test forgery protection with verification enabled. [Rails security](https://guides.rubyonrails.org/security.html)
- For custom same-origin mutations on token-protected endpoints, use request.js or the app's CSRF-aware client. Verify CSP across initial loads and Turbo navigation. [Rails Hotwire CSP](https://edgeguides.rubyonrails.org/using_hotwire_with_rails.html#content-security-policy)
- Authorize each action within the actor's allowed resource scope. Apply it to nested IDs, attachments, jobs, API responses, streams and cache entries. Resolve tenant context from a trusted source. Check whether revoked memberships also require terminating existing connections.
- Issue signed stream names only after authorizing the audience. If subscription-time permission or revocation is required, enforce it explicitly in the connection/subscription lifecycle. Broadcast only data every subscriber may see. [Rails stream subscriptions](https://edgeguides.rubyonrails.org/using_hotwire_with_rails.html#subscribing-to-streams)
- Review escape context for raw HTML, URLs, JavaScript and rich text. Resolve downloads from authorized records or server-owned paths. Keep untrusted values out of shell strings and validate arguments against the target program's accepted inputs.
- Keep auth codes random, expiring, single-use and out of logs in every environment. Verify rate-limit keys, store sharing across workers, and generic failure responses. Use the existing auth and mail flows. [Mailers](16-mailers.md)
- Apply secret filtering to request, job, provider and delivery logs. Check URLs, serialized bodies and credentials as well as params. Test denied actions at the affected boundary and assert no unauthorized effect.

## Outbound URLs

- Reuse the application's trusted egress controls. Allow only intended protocols and destinations. Reject loopback, private, link-local and other disallowed ranges across IPv4 and IPv6. Bind the connection to the validated destination while preserving TLS hostname verification.
- Enforce the policy at send time and per redirect hop, or disable redirects. Bound connect/read time and response size. Keep credentials scoped to their intended destination. See [Webhooks](14-webhooks.md).
