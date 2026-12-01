# Controllers and Parameters

- Resolve the actor and tenant, authorize the requested action, shape input, delegate the transition, and return the negotiated response. Follow [Security](09-security-checklist.md) for trust boundaries.
- Use the installed structured-parameter API (`params.expect` on Rails 8+) for required shapes. Permit only client-owned attributes. Derive tenant and actor from authenticated context. [Rails controllers](https://edgeguides.rubyonrails.org/action_controller_overview.html)
- Extract shared request setup when it represents a named resource boundary. Keep domain permissions and reusable queries with their existing owners.
- Preserve the contract for HTML, Turbo and JSON separately when they differ. Follow [Hotwire](06-hotwire-turbo-stimulus.md) for redirects and validation responses.
