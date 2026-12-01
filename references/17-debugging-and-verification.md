# Debugging

1. State the expected outcome, observed failure and smallest useful reproduction. Use the affected entry point for routing, assets, authorization, Turbo and queue failures.
2. Trace the first incorrect state or decision. Test a hypothesis with an observation that could disprove it. Remove temporary diagnostics and changes based on rejected hypotheses.
3. If repeated patches fail on the same assumption, test that assumption before editing again.
4. Verify at the affected boundary. Follow [regression checks](10-testing-strategy.md). Distinguish product failure, harness failure, missing prerequisites and inconclusive evidence.
