# Preferred Engineering Workflows

Outline the steps AI agents should follow for common activities. Keep each workflow short and enforce required approvals or checkpoints.

## Feature Delivery
1. Draft requirements using `ai_specs/templates/requirements_template.md`.
2. Generate a plan via AI and save the outcome to `ai_specs/<feature_name>-plan.md`.
3. Implement in small, reviewable commits. Keep changes scoped to the approved plan.
4. Run analyzers + automated tests (see `testing_guidelines.md`).
5. Update the relevant spec with testing evidence and manual QA notes.
6. Prepare release notes or integration docs if necessary.

## Bug Fix
1. Capture reproduction steps in `ai_specs/templates/bugfix_template.md`.
2. Validate that the bug reproduces on the latest `main` branch and note the flavor/environment.
3. Identify root cause and document the proposed fix before touching code.
4. Implement with targeted tests and note regression coverage.
5. Update spec with verification steps and resolution summary.

## Refactor / Cleanup
1. Explain motivation and guardrails in `ai_specs/templates/refactor_template.md`.
2. Confirm no API contracts break; list impacted modules.
3. Incrementally refactor, running tests after each logical batch.
4. Document any follow-up tasks or tech debt uncovered.

## Release Pipeline
1. Confirm backlog is clear and QA sign-off recorded.
2. Run platform-specific build commands (`melos run build-all`, custom scripts, etc.).
3. Follow platform deployment playbooks stored in `ai_docs/release_process.md`.
4. Archive test reports and attach them to the release spec.

Update this file when introducing new automation, processes, or compliance steps. AI agents should treat these workflows as default behavior unless you explicitly direct otherwise.
