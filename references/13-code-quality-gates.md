# Review

- Trace reachable caller, input or state, failure and consequence. Check installed library contracts and database constraints beyond the diff. Label unproved reachability as a hypothesis.
- Tie maintainability findings to ownership, reader effort or change cost. Use size and complexity as signals to inspect. Avoid mechanical extraction.
- Re-read the complete task diff against its base. Review caller compatibility, generator provenance, native API reuse, and [style](../STYLE.md). Check that tests prove changed contracts.
- Run the smallest existing checks that cover the final change and any required repository gate. Record exact scope, outcomes and remaining gaps. Use [Maintenance](15-maintenance-and-documentation.md) for recurring problems.
