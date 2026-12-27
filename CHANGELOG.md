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


## 2026-12-27 — NetCards++ governance canonicalization and skill integration
- Rewrote NetCards++ PROJECT_MASTER as a link/status index only; full project constitution is consolidated in CONSTITUTION.md.
- Consolidated owner-provided engineering skills/team material into the single canonical ENGINEERING_TEAM.md; added the technical skill matrix and ChatGPT operating/linking instructions.
- Consolidated the implementation roadmap into ROADMAP.md; audit methodology is now separate from execution history.
- Normalized duplicate Risk IDs using unique IDs and an explicit legacy-alias map, preserving source evidence and follow-up history.
- Refreshed TEST_REGISTER.md, test pack documentation and exact source pins. The test runner now fails closed while testsAuthorized is false under APR-0012.
- Merged the four uploaded reference files into their owning governance documents; did not create parallel copies.
- No application source repositories changed in this documentation-only stage. No tests, builds, CI, PowerShell execution, device checks, D1 operations, deployments or WhatsApp sends were performed.
- All governance changes remain on the existing Draft PR #3 branch and are not merged.


## 2026-12-27 — NetCards++ execution governance v2.0
- Recorded owner approval APR-0016 for the v2.0 execution operating rule.
- Strengthened ENGINEERING_TEAM.md with mandatory governance consultation before each execution step and evidence-backed documentation/re-fetch verification after each step.
- Clarified the next staged execution slice and acceptance gates in the existing ROADMAP.md without creating parallel roadmap or team files.
- Preserved APR-0012 test/build/CI prohibition, existing PR states, and owner-only merge/production authority.
- No Android or Backend source changes; no tests, builds, CI, D1, deployment, or WhatsApp sends.


## 2026-12-27 — NetCards++ Android PR chain reconciliation
- Recorded TASK-0046: PR #1/#2 historical divergence is limited to separate deletions of the same prohibited Android GitHub Actions workflow; no application-code change exists on the PR #1-only side.
- Confirmed PR #2→#3 is linear at 145 commits ahead / 0 behind. All Android PRs remain Draft/open/unmerged; no branch or PR metadata was changed.
- Updated the Android current-head reference to `5e1a4e9072c25cf20ad9109e086f71b0fd224b9b`. No tests/build/CI or application source changes.


## 2026-12-27 — Android portable-backup plaintext buffer cleanup
- Android PR #3 `3ef0cf270095ce5071cf0683e25bb5c490f0c1da`: `BackupCrypto.encrypt()` now clears its temporary UTF-8 plaintext byte array in `finally` after AES-GCM encryption.
- Recorded TASK-0047 and RISK-AND-BACKUP-ENCRYPT-PLAINTEXT-001; source re-fetch verified. Tests/build/CI/device checks remain NOT RUN.

 
## 2026-12-27 — Android persistent PIN cooldown (TASK-0048)
- Added persistent progressive failed-attempt throttling: 30s after five failures, escalating to a 600s cap; correct/new PIN resets the counter.
- Uses elapsedRealtime plus BOOT_COUNT reboot handling; app unlock, category export and PIN-change UI now show the cooldown. Category export PIN derivation moved off Main.
- Added NC-AND-AUTH-007..012 source tests; NOT RUN under APR-0012. Android PR #3 head: `f1879b8a9c546558656cc0192185dd039d42e8ae`.
- Residual: SharedPreferences state is not Keystore/HMAC protected; extracted four-digit PIN hashes remain exposed to offline enumeration. No build, test, CI, device check or merge.
