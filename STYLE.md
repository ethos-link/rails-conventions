# Code Style

- Follow the repository's formatter and existing layout. Keep skill preferences out of lint suppressions and formatter configuration.
- Where local style is unspecified, order class methods, initializer, public methods, then private methods. Order helpers by first use when it clarifies flow. Prefer expanded result branches and guard clauses for early exits.
- Prefer one-word domain nouns and verbs and positive predicates. Use the same term across Ruby, JavaScript, views, routes, params, locales and storage. [Naming](references/02-naming-and-structure.md)
- Use a bang suffix for a more hazardous counterpart. Use raising persistence APIs when failure must abort or retry. Handle validation failures explicitly in user-facing forms.
- Use explicit contracts for required state and collaborators. Normalize keys once at the boundary. Rescue specific expected failures. Retain checks for genuinely optional values and supported capabilities.
- Remove forwarding-only layers, redundant aliases and unsupported compatibility branches introduced by the change. Keep compatibility needed for supported callers and staged rollouts.
- Use explicit locals in shared partials. Prefer strict locals in new component partials where supported. Follow the host's locale and fallback policy.
- Default to code without comments. Clarify confusing code with names or structure. Keep required directives and comments that explain an external constraint or a non-obvious invariant the code cannot express.
