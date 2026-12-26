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

Open PowerShell in a clean checkout of the Governance Hub branch. Do not switch branches if the local tree has uncommitted work.

Backend static preflight:
```powershell
powershell -ExecutionPolicy Bypass -File .\PROJECTS\NetCards++\TEST_PACKS\Invoke-NetCardsTestPack.ps1 `
  -PackId PACK-QUICK `
  -BackendRepoPath "C:\Work\netcards-whatsapp-automation"
```

Backend full local batch:
```powershell
powershell -ExecutionPolicy Bypass -File .\PROJECTS\NetCards++\TEST_PACKS\Invoke-NetCardsTestPack.ps1 `
  -PackId PACK-BACKEND `
  -BackendRepoPath "C:\Work\netcards-whatsapp-automation"
```

Android local batch:
```powershell
powershell -ExecutionPolicy Bypass -File .\PROJECTS\NetCards++\TEST_PACKS\Invoke-NetCardsTestPack.ps1 `
  -PackId PACK-ANDROID `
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
