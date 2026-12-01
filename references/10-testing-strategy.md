# Testing

- Use the app's framework, data setup and CI entry points. For greenfield Rails, start with the generated Minitest suite and fixtures. Follow [Rails testing](https://edgeguides.rubyonrails.org/testing.html) for APIs, runners and parallelism.
- Test domain rules at their owner. Use request tests for routing, auth, response contracts and durable effects. Use job tests for enqueue arguments, execution and consequential retry behavior. Use browser tests for behavior that requires a browser.
- Assert observable results and consequential absences. Prefer known values, persisted state, semantic landmarks and real side effects. Keep markup inventories and private call expectations out of request and system tests.
- Stub external dependencies using the existing harness. Exercise the real operation and installed library at the boundary under test. Scrub provider cassettes and webhook captures. Keep tests independent of live provider traffic.
- Reproduce a defect with the smallest meaningful check. Confirm failure on the original code and success with the fix when practical. Keep regression coverage for security fixes. Report production-only reproduction gaps and exercise the nearest real boundary.
- Keep shared implementation coverage with the library. Host apps test configuration, authorization, tenant binding and critical integration with the installed release. Verify upstream coverage before removing a duplicate host test.

## Browser verification

- Assert the final visible state with Capybara waiting matchers, including waiting for disappearance when relevant. Use semantic selectors or stable scoped test IDs. Avoid sleeps, positional selectors and retries that hide races. Ruby time helpers do not advance browser timers. [Capybara synchronization](https://github.com/teamcapybara/capybara#asynchronous-javascript-ajax-and-friends)
- Follow the project's browser and capture tooling. Default to one worker on shared resources. Measure capacity and failure rates before increasing concurrency. Keep screenshot matrices in visual review and routine successful captures out of functional tests.
- Where Primer is installed, follow its browser guide and shared `primer-browser` controller. Use the project's capture/session entry points. Release task contexts and clients without stopping the shared controller. Existing Selenium suites use `Primer::BrowserSession.hold_native_suite` through driver teardown. Rack tests need no lease.
- For comparable PR screenshots, keep viewport, scale and native PNG settings consistent. Wait for fonts, visible images and application readiness.
- Preserve the configured coverage profile and worker merging. Report the scope of the run. Ruby coverage excludes browser JavaScript.
