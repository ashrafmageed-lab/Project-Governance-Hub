# Governance Hub Changelog

## 2026-12-21 — v0.1.0
- Added repository purpose and operating protocol.
- Added governance rules and NetCards++ project record.
- Kept Android and Backend documentation separate.
- Historical implementation claims remain marked as reported and unverified.

## 2026-12-21 — Layered Testing Governance
- Approved a reusable layered testing governance standard in `GOVERNANCE/PROTOCOL.md`.
- Recorded the NetCards++ adoption state and reference layers/packages in the existing `PROJECTS/NetCards++/TEST_REGISTER.md`.
- Clarified that architecture approval does not mean repository inventory, test refactoring, runner implementation, or test execution is complete.
- No Android or Backend source repository was modified.

## 2026-12-21 — NetCards++ runner and branch governance
- Prohibited GitHub Actions execution and failure-log investigation until an explicit owner decision lifts the restriction.
- Added an approved alternative-runner policy and mandatory BLOCKED/PENDING classification when no approved runner is available.
- Added linear PR-chain and orphan-branch review rules to prevent branch sprawl without merging unverified code.
- Recorded the current Android and Backend PR dependency chains and the stale Android branch for review.
- Registered 11 new Backend production-path and Webhook integration test cases; all remain NOT RUN pending an approved alternate environment.
- Removed proposed GitHub Actions workflow files from the active Android and Backend PR branch chains.

## 2026-12-26 — Central engineering management and delegation
- Added `PROJECTS/NetCards++/ENGINEERING_TEAM.md` defining ChatGPT as central engineering manager and coordinator.
- Defined task-based delegation to PowerShell, OpenCode, Gravity CLI, Lovable, and independent advisory agents such as Claude.
- Preserved owner authority over merges, production, real messaging, destructive changes, costs, and critical business/security decisions.
- Added a continuous documentation rule linking material changes to their owning governance records.
- Indexed the new engineering policy in `PROJECTS/NetCards++/PROJECT_MASTER.md`.
- This change is on a review branch and is not merged into `main`.
