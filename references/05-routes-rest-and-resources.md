# Resource Routing

- Prefer a noun-based resource when a state change has a domain lifecycle. A card's closure can be a singular resource when creating and removing it have distinct meaning.
- Keep custom actions where a separate resource would add indirection without clarifying the domain. Preserve public route and verb contracts.
- Nest when parent context identifies the collection. Use shallow member routes where the record is independently identifiable. Authorize in either shape.
- Verify helper names, route precedence and reverse routing with the affected callers. [Rails routing](https://edgeguides.rubyonrails.org/routing.html)
