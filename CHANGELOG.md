# Changelog

## v1.2.2

### Changed

- Check whether Rails already handles a request before adding another handler. Verify cache headers on rejected requests as well as successful responses (#22).
- Define production storage and backup defaults. Keep disposable cache entries separate from authentication state and request budgets (#17, #18).
- Test concurrent increments on missing keys and schedule cleanup for expired state (#19, #21).
- Validate the skill and commit messages during contribution checks (#20).

## v1.2.1

### Changed

- Gate system tests on browser-dependent behavior (33d8f02)

- Merge pull request #15 from ethos-link/docs/system-test-admission

docs(testing): gate system tests on browser-dependent behavior (286ad4d)

- Bump skill version to 1.2.1 (3480a00)

- Merge pull request #16 from ethos-link/chore/release-v1.2.1

chore(release): bump skill version to 1.2.1 (2d24221)

## v1.2.0

### Changed

- Add Claude Code plugin structure (e333024)

- Expand rails-conventions skill with comprehensive code examples (23f797d)

- Merge pull request #2 from ethos-link/expand

docs: expand rails-conventions skill with comprehensive code examples (393994a)

- Add metadata.version to skill frontmatter (a97c95a)

- Add skill-review GitHub Action for automated skill review on PRs (10d96ba)

- Merge pull request #3 from yogesh-tessl/improve/skill-review-optimization

Improve/skill review optimization (37777e6)

- Tighten Rails convention skill (e29f439)

- Refine Rails convention skill (e53ccf4)

- Merge pull request #4 from ethos-link/tight-rails-conventions

feat: tight rails conventions (31a59c0)

- Merge pull request #5 from ethos-link/tight-rails-conventions

fix: make rails-conventions standalone (7d63a2b)

- Require one-word names and identifier ownership (d0b56bf)

- Merge pull request #8 from ethos-link/docs/naming-and-identifier-ownership

docs: require one-word names and identifier ownership (4a3f594)

- Harden production patterns and test guidance (c74112f)

- Merge pull request #9 from ethos-link/docs/production-patterns-and-test-guidance

Docs/production patterns and test guidance (3e7bd20)

- Align formatting and test ownership guidance (6446e0b)

- Merge pull request #10 from ethos-link/docs/testing-conventions

docs(conventions): align formatting and test ownership (992d092)

- Require native APIs and align shared guidance (da4f6be)

- Require evidence-driven execution (114551a)

- Require a final Rails diff review (ed2b1a9)

- Remove the automated skill review workflow (7940395)

- Merge pull request #11 from ethos-link/docs/native-api-conventions

docs(conventions): require native APIs and verified execution (1319914)

- Require local delivery and complete previews (3a2cf1c)

- Merge pull request #12 from ethos-link/docs/development-mail-previews

docs(mailers): require local delivery and complete previews (6a19298)

- Align the skill with Rails and Hotwire guides (edf4908)

- Reinforce test and framework conventions (67dd36e)

- Merge pull request #13 from ethos-link/docs/upstream-guide-audit

docs(rails): align the skill with Rails and Hotwire guides (8cb511b)

- Document skill installation and upgrades (8271f30)

- Merge pull request #14 from ethos-link/docs/skill-installation-readme

docs(readme): document skill installation and upgrades (370b513)


### Fixed

- Make rails-conventions standalone (823d7ae)

- Preserve tenant context and make fan-out replay safe (4e1b3cb)

## v1.0.0

### Changed

- Create a Rails 8 conventions skill (7c389ad)

- Update README (d2fe57e)

- Merge pull request #1 from ethos-link/update-readme

Update README (68fca76)

