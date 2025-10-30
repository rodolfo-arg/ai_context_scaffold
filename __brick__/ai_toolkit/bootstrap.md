# AI Bootstrap Script

Use this file to prime an AI agent before it interacts with the project. Walk through the sections in order and pull each referenced document into the conversation context. Update the `TODO` placeholders with the actual file paths once you drop this template inside a project.

## Load Order
1. **Project Overview** → `../ai_docs/README.md`
2. **Architecture & Layers** → `../ai_docs/architecture.md`
3. **Domain Knowledge** → `../ai_docs/domain_glossary.md`
4. **Tooling & Environment** → `project_setup.md`
5. **Coding Standards** → `code_style.md`
6. **Common Commands** → `commands.md`
7. **Delivery Workflow** → `workflows.md`
8. **Testing Expectations** → `testing_guidelines.md`
9. **Known Issues & Workarounds** → `troubleshooting.md`
10. **Active Specification** → the relevant file under `../ai_specs/`

## Session Checklist
- [ ] Confirm the agent understands the current Flutter/Dart versions and flavor configuration.
- [ ] Confirm the agent read the latest plan (`ai_specs/templates/plan_template.md`) or task-specific spec.
- [ ] Confirm tests and linters required before completion.
- [ ] Call out any files that MUST NOT be edited without explicit approval.

## Context Switching
If the task changes (new feature, bug fix, refactor), repeat the bootstrap process with the matching spec template so the agent switches context safely.

## TODOs Before First Use
- Update each referenced file with project information.
- Link to any additional docs (e.g., external API portals, design systems) that live outside this folder.
- Remove this TODO section when satisfied that the bootstrap instructions are accurate.
