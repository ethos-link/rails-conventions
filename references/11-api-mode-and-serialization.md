# API Contracts

- Keep explicit field allowlists and stable error shapes at the serialization boundary. Protect provider payloads, tokens and internal identifiers unless the client contract includes them.
- Bound collection size and nesting. Use deterministic ordering and document supported filters and sort keys.
- Make retriable writes idempotent where required. Preserve status, body and versioning contracts for supported clients.
- Verify API-only middleware and authentication against the installed release. [Rails API guide](https://edgeguides.rubyonrails.org/api_app.html)
