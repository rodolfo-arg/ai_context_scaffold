# AI Specs Workflow

This folder keeps a running log of feature requirements, AI-generated plans, implementation notes, and verification evidence. Treat it like a lightweight issue tracker that lives next to the code.

## Recommended Flow
1. Start every task by copying the relevant template from `templates/` into a new file (e.g., `2025-01-15-feature-awesome.md`).
2. Fill out the **Requirements** section manually before handing it to an AI agent.
3. Ask the agent to write a detailed plan and store it alongside the requirements (same file or `*-plan.md`).
4. Update the document as you implement, noting deviations, open questions, and decisions.
5. When finished, record testing evidence and manual QA sign-off.
6. Move closed specs into an `archive/` subfolder (create it when needed) to keep the root tidy.

## Template Index
- `templates/requirements_template.md` — universal starting point.
- `templates/plan_template.md` — agent-authored implementation plan.
- `templates/bugfix_template.md` — reproduction-first workflow for bug tickets.
- `templates/refactor_template.md` — guardrails for structural changes.
- `templates/verification_log_template.md` — structured testing + release checklist.

Adapt or extend these templates to match your sprint rituals. The key is consistency: a predictable format allows AI agents to diff new specs against historical context.
