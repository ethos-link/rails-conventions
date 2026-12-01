# Naming and Structure

- Put a rule with the model or object that owns its data and behavior. Use a concern for a cohesive capability and a domain-named PORO when work has independent ownership or crosses domains.
- Keep controllers responsible for request context and response. Move reusable domain queries and transitions to their owner. Keep presentation logic with the view, helper or component.
- Follow the app's identifier names. Where the app uses `eid`, reserve it for externally owned identifiers. Qualify by entity or provider when multiple external IDs exist. Keep a locally owned `id` or `uuid` under its local name.
- Reuse the canonical home for schemas, enums, prompts, validation and normalization. Remove old internal names after supported callers migrate.
- Follow the app's autoloaded paths and namespaces. [Rails autoloading](https://edgeguides.rubyonrails.org/autoloading_and_reloading_constants.html)

## Domain terms

- Maintain `docs/domain-terms.md` and link it from the contributor entry point. Define every domain term in use, its meaning and its distinction from related terms. Update the glossary with domain changes.
- Prefer one word per term. Add a qualifier only when it prevents ambiguity. Give each concept one canonical name and each name one meaning. Record legacy synonyms only as deprecated mappings to their canonical term.
- Use canonical terms in code, routes, params, APIs, schema, translations, tests and docs. Preserve established external names until their migration is in scope.
