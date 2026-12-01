# Code review

- Read the complete task diff against its base. Follow affected callers, stored data, jobs and response consumers beyond the edited files.
- Identify the reachable input or state, the failure and its consequence. Test the assumption that matters through the real boundary when practical. Label unproved reachability as a hypothesis.
- Start by removing dead paths, duplicate rules, redundant guards and forwarding layers in scope. Reuse an existing owner or native API before adding code. Keep supported behavior and public contracts intact.
- Prefer clear names and fewer concepts over shorter lines. Extract only when the new owner has a coherent responsibility. Apply [code style](../STYLE.md) to comments and names.
- Check for a focused failing-before and passing-after regression when practical. Keep assertions at the right level of the [test pyramid](10-testing-strategy.md#test-pyramid).
- In docs and findings, use exact symbols, paths and commands. State the observable effect and evidence. Cut filler, vague claims and summaries that repeat the diff.
- Run the smallest existing checks that cover the final change and any required repository gate. Record exact scope, outcomes and remaining gaps. See [Maintenance](15-maintenance-and-documentation.md) for recurring problems.
