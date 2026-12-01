# Skill Evaluation

- Run `ruby scripts/validate_skill.rb` and review the diff. Check local reference routing and compare changed framework claims with upstream sources.
- For behavior changes, select a realistic task and observable pass criteria. Use installed or pinned dependencies and the actual entry point where practical. Inspect artifacts and check results.
- For comparative claims, run baseline and candidate on the same task and starting state with equivalent model, tools and permissions. Isolate workspaces and keep grading expectations out of prompts.
- Cover the changed decision, such as native API reuse, tenant isolation, Turbo navigation, regression sensitivity or equivalent performance work. Report what ran and what evidence is missing.
