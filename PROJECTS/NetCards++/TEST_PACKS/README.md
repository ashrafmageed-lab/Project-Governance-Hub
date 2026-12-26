# NetCards++ test packs — local execution

## Source of truth
- Canonical executable test IDs and their source mapping: `../TEST_REGISTER.md`.
- Pack selectors and audited repository heads: `netcards-test-packs.json`.
- Runner: `Invoke-NetCardsTestPack.ps1`.

A pack is a selector over existing Test IDs. It does not duplicate test definitions. The runner records a pack-level command result; it deliberately leaves individual Test ID results as `NOT_INDIVIDUALLY_CLASSIFIED` until machine-readable reports are reliably mapped back to every canonical ID.

## Safety behavior
The runner:
- Requires the exact branch and full commit SHA recorded in the manifest.
- Requires a clean Git working tree.
- Does not fetch, checkout, reset, clean, commit, push, or modify either application repository.
- Does not invoke GitHub Actions or CircleCI.
- Does not send WhatsApp messages or deploy anything.
- Writes logs and summaries only under the selected evidence directory.
- Stops after the first failed/blocked command.
- Returns exit code 0 only for a fully executable pack with no listed manual gates; 3 means commands passed but manual gates remain open; 2 means blocked; 1 means a command failed.

Review logs before sharing them. Do not upload logs containing credentials, customer data, or card passwords.

## Windows usage

Open PowerShell in a clean checkout of the Governance Hub branch. Do not switch branches if the local tree has uncommitted work. Record the exact Governance Hub HEAD SHA with `git rev-parse HEAD`; pass it as `-ExpectedGovernanceSha` on every invocation. The runner also verifies the Governance Hub origin repository (HTTPS or SSH URL), branch, SHA, and clean tree.

Backend static preflight:
```powershell
powershell -ExecutionPolicy Bypass -File .\PROJECTS\NetCards++\TEST_PACKS\Invoke-NetCardsTestPack.ps1 `
  -PackId PACK-QUICK `
  -ExpectedGovernanceSha "<40-character-governance-sha>" `
  -BackendRepoPath "C:\Work\netcards-whatsapp-automation"
```

Backend full local batch:
```powershell
powershell -ExecutionPolicy Bypass -File .\PROJECTS\NetCards++\TEST_PACKS\Invoke-NetCardsTestPack.ps1 `
  -PackId PACK-BACKEND `
  -ExpectedGovernanceSha "<40-character-governance-sha>" `
  -BackendRepoPath "C:\Work\netcards-whatsapp-automation"
```

Android local batch:
```powershell
powershell -ExecutionPolicy Bypass -File .\PROJECTS\NetCards++\TEST_PACKS\Invoke-NetCardsTestPack.ps1 `
  -PackId PACK-ANDROID `
  -ExpectedGovernanceSha "<40-character-governance-sha>" `
  -AndroidRepoPath "C:\Work\NetCards"
```

Cross-repository packs such as `PACK-DATABASE` and `PACK-CRITICAL` require both paths. Use `PACK-RELEASE` only as a gate checklist; it is intentionally non-executable and returns BLOCKED.

## Current limitations
- Audited heads are pinned in the manifest. If either application PR receives a new commit, do not run against the new head until the manifest is reviewed and updated to the exact new SHA.
- Android helper runs JVM/Robolectric unit tests and assembleDebug. Instrumentation smoke (`NC-AND-SMOKE-003`), physical-device Google Drive save/restore, and generated Room schema review remain separate manual gates.
- Backend full batch includes `npm run check`, Node tests, and four Python scripts. The runner uses the Windows Python launcher when available, then falls back to `python3` or `python`. The audited `backend/package.json` declares no npm dependencies and `backend/package-lock.json` is absent, so the runner deliberately does not run `npm ci`.
- Database/Contract/Critical packs currently run a safe full-suite superset because per-Test-ID filtering has not been implemented. A pack-level PASS is not proof that each listed Test ID individually passed.
- `NC-BE-WEBHOOK-002` is excluded from canonical ID-level attribution pending source-history review; the full `npm test` command still executes all current Node test declarations, including the current source declaration whose mapping is disputed.
- Local SQLite/D1-compatible tests do not prove real Cloudflare D1 multi-process behavior, Worker scheduling, or provider delivery.

## Validation state
Source files are written to the Governance review branch. The PowerShell runner has NOT been executed or parsed by PowerShell in this environment. No Android or Backend tests/builds were run by adding these files.


## Evidence isolation and identity checks — corrective update
- The runner requires `-ExpectedGovernanceSha` and verifies Governance Hub branch, SHA, clean working tree, and normalized GitHub origin repository before starting.
- It rechecks Governance Hub identity and the active application repository's branch/SHA/clean state immediately before and after each command. A changed identity blocks further commands and blocks the pack.
- Default evidence output is outside all repositories at `%LOCALAPPDATA%\NetCardsPP\TestEvidence`. A caller-supplied EvidenceRoot inside Governance, Android, or Backend is rejected.
- A post-run heuristic scans evidence text for likely Bearer tokens, WhatsApp token patterns, and credential assignments. It records only file/line/pattern labels, never the matched value. Any match blocks the pack for human review. No-match is explicitly not a security certification.
- Original logs remain unchanged; do not share them until the security review is clear.
- PowerShell execution and parser validation remain NOT RUN until a Windows/PowerShell environment is available.

## Android helper evidence limitation — owner decision required
The Android helper currently creates its own ignored `test-results/` directory inside the Android checkout. This does not normally make Git report a dirty tree because `/test-results/` is ignored, but it does not meet the stronger central evidence-location policy. Moving its output requires a narrowly scoped change to `NetCards/scripts/verify-room-v2-backup-v3.ps1` to accept an external evidence path and passing that path from this runner. That Android-repository script change is intentionally not made in this Governance-only correction; obtain the owner's explicit approval before changing it. Until then, PACK-ANDROID is not approved for execution under the central-evidence policy.


## Android helper external evidence output
The Android verification helper accepts `-EvidenceRoot <absolute-path>`. If omitted, it defaults to `%LOCALAPPDATA%\NetCardsPP\TestEvidence`. It rejects an evidence root equal to or located inside the Android repository. The Governance pack runner passes a subdirectory under the current pack evidence directory, so Android logs, summaries, and copied Room schemas are collected with the pack evidence rather than under the Android checkout.

Direct invocation example:
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\verify-room-v2-backup-v3.ps1 -EvidenceRoot "$env:LOCALAPPDATA\NetCardsPP\TestEvidence\manual-android-run"
```
The helper still validates its pinned branch, exact HEAD SHA, and clean working tree before running. Its test/build execution remains separate from source review; do not call it successful until the actual SUMMARY.txt and logs have been inspected.


## Owner-directed test deferral — 2026-12-26

- Owner instruction: defer **all test execution** until 2026-12-27. Do not execute any test pack or standalone/manual test today.
- Scope includes PACK-QUICK, PACK-ANDROID, PACK-BACKEND, PACK-DATABASE, PACK-CONTRACT, PACK-CRITICAL, and all PACK-RELEASE/manual gates (including device/emulator, physical backup/restore, and schema-verification tests).
- Tomorrow's execution must use the approved pack runner and exact pinned repository SHAs, with clean working trees and evidence captured outside repositories. Recheck current branch/HEAD pins and prerequisites before running; if any pin differs, stop and update governance first.
- This is a deferral, not a test result: all tests remain NOT RUN / PENDING. No test is marked passed, failed, or verified by this scheduling note.
- No automatic or scheduled execution is configured. The owner/operator must initiate the packs tomorrow. GitHub Actions remain prohibited and CircleCI remains unauthorized.
