# Testing

- Use the app's framework, data setup and CI entry points. For greenfield Rails, start with the generated Minitest suite and fixtures. Follow [Rails testing](https://edgeguides.rubyonrails.org/testing.html) for APIs, runners and parallelism.
- Stub external dependencies using the existing harness. Exercise the real operation and installed library at the boundary under test. Scrub provider cassettes and webhook captures. Keep tests independent of live provider traffic.
- Keep shared implementation coverage with the library. Host apps test configuration, authorization, tenant binding and critical integration with the installed release. Verify upstream coverage before removing a duplicate host test.

## Test pyramid

- Put most domain cases in fast model, job or plain Ruby tests. Cover branch combinations at their owner.
- Use request tests for application flows outside the critical browser journeys. Cover routing, authorization, input errors, response contracts and durable effects without a browser. Cover isolated browser behavior at its own layer where the app has suitable tooling.
- Reserve system tests for browser-dependent regression risks that pass the admission gate below. Cover alternate paths and error cases at the request or domain layer whenever possible.
- Keep request assertions sparse. Check the relevant status or redirect and the essential response or durable effect. Check denied requests for forbidden side effects. Keep system assertions to the visible outcome and any essential effect. Skip markup inventories, intermediate steps, and domain assertions already proved below.
- Check assertion quality by asking whether it catches a broken contract and survives an equivalent implementation. Derive expected values from the requirement.

## System test admission gate

Before adding or extending a system test, identify the concrete regression it
protects that would pass at a lower test layer but fail in a real browser.
All three conditions must hold:

- The behavior depends on an actual browser (for example, native focus,
  JavaScript interaction, or computed layout).
- A request, model, or other cheaper test cannot detect that regression.
- The test covers a distinct, worthwhile regression risk not already covered.

If any condition is missing, use the cheaper test layer. Routing,
authorization, server-rendered content, ordinary links, pagination, and
status labels do not justify a system test by themselves.

Browser verification is a separate deliverable: inspecting rendered pages,
capturing screenshots, or checking responsive layouts does not justify
permanent system coverage. Use a disposable browser walkthrough or temporary
verification script, and retain evidence outside the regression suite.

## Regression tests

- When a defect has a cheap executable reproduction, write or tighten the smallest behavior test first. Run it against the original code and confirm the intended failure. Apply the smallest fix and rerun the test and nearby existing checks.
- Keep security regression coverage at the affected boundary. When a failing-before test is impractical, run the closest meaningful check and state what remains unverified.

## Browser verification

- Assert the final visible state with Capybara waiting matchers, including waiting for disappearance when relevant. Use semantic selectors or stable scoped test IDs. Avoid sleeps, positional selectors and retries that hide races. Ruby time helpers do not advance browser timers. [Capybara synchronization](https://github.com/teamcapybara/capybara#asynchronous-javascript-ajax-and-friends)
- Follow the project's browser and capture tooling. Default to one worker on shared resources. Measure capacity and failure rates before increasing concurrency. Keep screenshot matrices in visual review and routine successful captures out of functional tests.
- Where Primer is installed, follow its browser guide and shared `primer-browser` controller. Use the project's capture/session entry points. Release task contexts and clients without stopping the shared controller. Existing Selenium suites use `Primer::BrowserSession.hold_native_suite` through driver teardown. Rack tests need no lease.
- For comparable PR screenshots, keep viewport, scale and native PNG settings consistent. Wait for fonts, visible images and application readiness.
- Preserve the configured coverage profile and worker merging. Report the scope of the run. Ruby coverage excludes browser JavaScript.
