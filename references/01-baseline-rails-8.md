# Runtime Baseline

- For new apps and upgrade targets, use compatible stable releases at or above Ruby 4.0 and Rails 8.1. Check [Ruby releases](https://www.ruby-lang.org/en/downloads/releases/) and [Rails releases](https://rubyonrails.org/category/releases).
- For existing apps, honor pinned versions and `config.load_defaults`. Keep upgrades and default changes explicit. [Rails upgrade guide](https://edgeguides.rubyonrails.org/upgrading_ruby_on_rails.html)
- Before adding infrastructure, search by required behavior in the app, Ruby core/stdlib, Active Support, the owning Rails component and installed libraries. Verify edge cases and record any contract gap that requires custom code.
- Check the [Rails API index](01a-rails-apis.md) before writing custom infrastructure. Prefer the installed native API when it matches the contract.
