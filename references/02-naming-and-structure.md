# Naming and Structure

- Put a rule with the model or object that owns its data and behavior. Use a concern for a cohesive capability and a domain-named PORO when work has independent ownership or crosses domains.
- Keep controllers responsible for request context and response. Move reusable domain queries and transitions to their owner. Keep presentation logic with the view, helper or component.
- Prefer the shortest unambiguous domain term and use it across boundaries. Maintain canonical and deprecated terms in the app's domain glossary when needed.
- Follow the app's identifier names. Where the app uses `eid`, reserve it for externally owned identifiers. Qualify by entity or provider when multiple external IDs exist. Keep a locally owned `id` or `uuid` under its local name.
- Reuse the canonical home for schemas, enums, prompts, validation and normalization. Remove old internal names after supported callers migrate.
- Follow the app's autoloaded paths and namespaces. [Rails autoloading](https://edgeguides.rubyonrails.org/autoloading_and_reloading_constants.html)
