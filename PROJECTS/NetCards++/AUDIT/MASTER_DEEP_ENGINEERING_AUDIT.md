# NetCards++ — Master Deep Engineering Audit & Remediation Protocol

**Document ID:** AUDIT-MASTER-001  
**Status:** APPROVED / PHASE 0 COMPLETE / PHASE 1 COMPLETE / PHASE 2 NOT STARTED  
**Owner:** Project owner  
**Governance branch:** `governance/central-engineering-management-2026-12-26`  
**Created:** 2026-12-26

## 1. Purpose

This is the canonical, layered, end-to-end engineering audit protocol for NetCards++. It resets the *evidence review* to a fresh baseline without discarding prior work, prior findings, or historical evidence. Every previous finding must be revalidated against the current repository, branch, commit, and runtime evidence before it is treated as current.

The goal is to identify visible and latent defects, trace root causes across component boundaries, prioritize safe corrections, and verify each correction with reproducible evidence. This is not permission to rewrite the system, change product policy, merge pull requests, deploy, or send real customer messages.

## 2. Authoritative repositories and governance

- Android: https://github.com/ashrafmageed-lab/NetCards
- Backend: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation
- Governance Hub: https://github.com/ashrafmageed-lab/Project-Governance-Hub

Governance Hub is the central source of truth. Read the current constitution, architecture, decisions, roadmap, risks, execution log, test register, approvals, and existing specifications before work. Preserve chronological history; append or update the owning record rather than creating duplicate records.

Do not replace the legacy Android application or rebuild either repository from scratch without a documented engineering necessity and explicit owner approval.

## 3. Eight specialist review roles

Run the review as a coordinated team of:
1. System architect and integration reviewer.
2. Android/Kotlin/Compose/Room specialist.
3. Backend/Cloudflare Workers/D1 specialist.
4. Official WhatsApp Business Cloud API specialist.
5. Database, transaction, concurrency, and recovery specialist.
6. Security, cryptography, secrets, and privacy specialist.
7. QA, test design, failure injection, and evidence specialist.
8. DevOps, cost, repository governance, and independent reviewer.

Each role owns its technical review, but cross-component findings require joint review. The independent reviewer challenges assumptions and checks whether the evidence actually supports the conclusion.

## 4. Non-negotiable controls

- Preserve legacy Android functions, local data, and fully usable Offline stock management.
- Never use destructive Room migrations or silently discard user data.
- Never allow the same card to be issued to more than one customer.
- Webhook, order, reservation, issuance, and outbound processing must be idempotent.
- A failed or ambiguous message send must never cause a second card issuance or an unsafe duplicate credential delivery.
- Keep card passwords, PINs, tokens, and encryption keys out of source control and logs.
- Use only the official WhatsApp Business Cloud API.
- No paid service or plan without cost disclosure and explicit owner approval.
- No production deployment, live customer WhatsApp messages, or real-stock operation without explicit owner approval.
- No merge, protected-branch modification, force push, branch deletion, or destructive data operation without explicit approval.
- GitHub Actions are unavailable/prohibited for this project: do not run, inspect, retry, or rely on Actions workflows or PR check indicators.
- CircleCI must not be run unless the owner gives fresh explicit approval.
- Do not claim a build, test, migration, restore, security check, or deployment passed without exact evidence tied to the tested commit.
- Do not delete or weaken existing tests to obtain a green result.
- Existing approved project decisions, including DEC-0008, remain binding unless the owner explicitly changes them.

## 5. Audit execution model

The audit is sequential and gated. Phase 0 is the only phase authorized to begin under this protocol. At the end of each phase, publish findings, evidence, risks, blockers, and next-phase prerequisites. Do not silently proceed past a failed gate.

### Phase 0 — Fresh repository and evidence inventory (READ-ONLY)

Inspect the three repositories and produce a reproducible baseline:
- Default branch and current branch/PR heads.
- Open, draft, closed, and merged PRs relevant to the project.
- Full commit SHAs, base/head relationships, ancestry, divergence, and changed-file summaries.
- Uncommitted/local state only when an authorized checkout is actually available; never infer it from GitHub.
- Existing branches, orphan/stale branches, duplicate work, and branch-chain integrity.
- Repository trees, build configuration, dependency manifests/lockfiles, migrations, test suites, scripts, and deployment configuration.
- Governance documents and discrepancies between documented state and source state.
- Exact source snapshot used for every observation.
- Prior findings that remain confirmed, are resolved, are superseded, or cannot currently be verified.

Do not alter application source, tests, workflows, branches, PR metadata, or deployment configuration in Phase 0. Do not run CI. Static read-only source inspection is allowed. If a local command is required, list it as pending until the owner-authorized environment is available.

**Phase 0 exit criteria:** repository/branch/commit map; source-of-truth matrix; PR/branch dependency graph; inventory of app modules, migrations, tests and runtime entrypoints; discrepancy list; prior-finding disposition; prioritized next-phase plan. Each item must cite its source and exact SHA.

### Phase 1 — System architecture and end-to-end data/control flows

- Map Android, Backend, D1, WhatsApp, secrets, queues, scheduled triggers, and operator interfaces.
- Define data ownership per entity and field.
- Trace card ingestion → validation → encryption → storage → synchronization → availability → reservation → issuance → outbound delivery → audit/history.
- Trace customer conversation → webhook verification → event persistence → session transitions → order → reservation → confirmation → outbound queue → provider result → status reconciliation.
- Trace backup/export → transport/storage → restore/import → validation → rollback.
- Identify dead code, disconnected modules, missing runtime wiring, duplicated responsibilities, undocumented assumptions, and API contract drift.
- Distinguish design intent, code presence, reachable runtime path, and verified runtime behavior.

### Phase 2 — Android deep audit

Review all modules and call sites, not only obvious screens:
- Room entities, DAOs, relations, keys, indices, constraints, transactions, migrations, schema snapshots, and upgrade paths.
- Card/category CRUD, bulk operations, undo, trash, restore, import/export, search, sorting, and UI state.
- Card status invariants and prevention of unintended edits/deletes to reserved or issued records.
- Backup format/versioning, encryption envelope, KDF, nonce/IV use, authentication, bounds, malformed input, compatibility, atomic restore, rollback, duplicate receipts, and partial failures.
- Android Keystore usage where appropriate, PIN handling, local secrets, clipboard, temporary files, logs, file providers, SAF, and document-provider behavior.
- Offline operation, process death, lifecycle, coroutine cancellation, concurrent UI actions, and error handling.
- Preserve DEC-0008: Android manages stock locally; customer WhatsApp issuance belongs to Backend.

### Phase 3 — Backend deep audit

Review:
- Worker entrypoints, routes, middleware, authentication/authorization, input validation, and environment bindings.
- Conversation state machine, session expiry, customer identity binding, order lifecycle, reserve/confirm/cancel paths, and administrative operations.
- Card import and validation, encryption-before-persistence, decryption boundaries, and plaintext exposure.
- D1 access layer, batch semantics, transaction assumptions, constraints, migrations, and schema compatibility.
- Outbound queue, enqueue uniqueness, claim leases, fencing tokens, stale worker behavior, retries, backoff, dead-letter, UNKNOWN outcomes, reconciliation, and scheduler/trigger wiring.
- Error handling, observability, audit logs, operational dashboards, and admin recovery.
- Verify every critical module is invoked from the actual Worker runtime path; a helper or unit test alone is not proof of integration.

### Phase 4 — Database, inventory, and concurrency invariants

Inspect every migration in order and compare schema with all runtime SQL:
- Primary/foreign keys, uniqueness, check constraints, indexes, nullability, defaults, triggers, and status transitions.
- Atomic reservation and issuance; conditional updates and affected-row checks.
- Simultaneous requests for the final available card.
- Duplicate requests, webhook replay, out-of-order events, stale leases, and retry races.
- Crashes between reservation, confirmation, issuance, queue insertion, provider acceptance, and result persistence.
- Restore/import collisions, rollback, repeated imports, and identity stability.
- Reconciliation of inconsistent states without issuing or delivering another card.
Use isolated test data only. Never run destructive or concurrency tests against real inventory.

### Phase 5 — WhatsApp Cloud API compliance and delivery

Verify:
- Raw-body signature validation before accepting webhook events.
- Webhook verification challenge, replay/idempotency, event identity, deduplication, and quarantine/recovery.
- Customer/session/phone binding and state-machine validation.
- 24-hour customer service window, approved templates, opt-in/consent assumptions, and policy-aware dispatch.
- Text, image, media upload/reference, message IDs, provider status callbacks, and delivery reconciliation.
- HTTP/network classifications including 408, 429, 5xx, timeouts, and malformed success responses.
- Safe retry policy: no duplicate card issuance and no second credential delivery when provider outcome is ambiguous.
No real Meta API sends are permitted during audit.

### Phase 6 — Security and privacy threat model

Perform a structured threat model covering assets, actors, trust boundaries, entry points, abuse cases, impact, mitigations, and residual risk:
- Authentication, authorization, IDOR, privilege escalation, webhook spoofing, replay, injection, SSRF where applicable, and input/resource exhaustion.
- Secrets storage, rotation, access, exposure in Git, build artifacts, crash reports, telemetry, logs, and error responses.
- AES-GCM correctness, unique nonce requirements, AAD binding, key IDs/key rings, rotation, backup/escrow, recovery, and key-loss scenarios.
- Password/PIN storage and derivation, plaintext lifetime, memory/logging boundaries, and backup confidentiality.
- Admin notifications and minimum-necessary data disclosure.
- Dependency vulnerabilities, supply-chain risks, permissions, and Cloudflare configuration.
Use non-destructive, authorized checks only. Do not extract or expose real customer/card secrets.

### Phase 7 — Offline-first synchronization audit

Do not implement sync until ownership and conflict policy are documented:
- Stable UUIDs and deduplication across devices and server.
- Field/entity ownership, source-of-truth rules, versioning, tombstones, and conflict resolution.
- Durable local pending-operation/outbox handling.
- Retry-safe/idempotent upload and download.
- Partial batches, interrupted transfers, duplicate delivery, stale updates, and clock skew.
- Server acceptance criteria before a card becomes centrally available.
- Recovery after app reinstall, device restore, server restore, and prolonged offline operation.
- No blind overwrite of local data and no loss of local-only changes.

### Phase 8 — Independent adversarial and failure review

A reviewer who did not implement the relevant component must challenge it. Examine:
- Race conditions, TOCTOU, double-spend, duplicate delivery, lost updates, partial commits, stale leases, retry storms, poison messages, invalid transitions, fail-open paths, broken recovery, secret exposure, data corruption, unreachable code, and missing runtime wiring.
- Fault matrices for network loss, worker termination, database busy/error, provider timeout, duplicate/out-of-order webhook, expired credentials, key rotation, storage exhaustion, and restore interruption.
- Whether tests can pass while production wiring is absent or incorrect.
Document safe reproduction steps and evidence without destructive operations.

### Phase 9 — Unified test and verification architecture

Inventory first; do not create overlapping tests without a demonstrated gap. Map requirements and findings to stable Test IDs across:
1. Governance/source-of-truth.
2. Static checks.
3. Unit tests.
4. Component tests.
5. Contract tests.
6. Database/transaction/concurrency tests.
7. Integration tests.
8. End-to-end tests.
9. Failure/security/recovery tests.

For each test record: Test ID, requirement/risk, source file, command, prerequisites, environment, exact commit SHA, expected result, actual result, evidence path, and status. Keep Android and Backend test execution separate. A local SQLite harness is not proof of deployed Cloudflare D1 behavior; mocked provider tests are not proof of Meta delivery; source review is not runtime verification.

### Phase 10 — Remediation planning and controlled execution

After audit findings are consolidated:
- Deduplicate findings while preserving links to all affected components.
- Identify root cause, exploit/failure scenario, severity, likelihood, impact, and dependencies.
- Select the smallest safe correction that addresses root cause.
- Assess data migration, backward compatibility, Offline behavior, and rollback before implementation.
- Order fixes by safety and dependency gates, not convenience.
- Obtain owner approval for material behavior, schema, security, cost, or data changes.
- Implement only on the authorized existing PR branch/linear chain.
- Add or adjust tests without deleting existing coverage.
- Run only explicitly permitted verification and preserve exact-SHA evidence.
- Require independent review before proposing merge.

## 6. Finding identifiers, severity, and status

Use stable IDs by domain, for example AUD-AND-###, AUD-BE-###, AUD-DB-###, AUD-WA-###, AUD-SEC-###, AUD-SYNC-###, AUD-TEST-###, and AUD-GOV-###.

Severity: CRITICAL, HIGH, MEDIUM, LOW, INFORMATIONAL.

Status is independent from severity and must be exactly one of:
- DISCOVERED / OPEN — evidence confirms a problem; correction not started.
- CORRECTION PLANNED — root cause and safe correction plan documented; code unchanged.
- CODE CHANGED / VERIFICATION PENDING — code changed; required verification incomplete.
- TEST FAILED — test actually ran and failed; attach output and SHA.
- VERIFIED FIX — acceptance criteria passed with exact-SHA reproducible evidence.
- BLOCKED — a named prerequisite prevents safe progress.
- OWNER DECISION REQUIRED — policy or approval belongs to the owner.
- NOT REPRODUCED / NEEDS MORE EVIDENCE — suspected issue not yet confirmed; do not report as a confirmed defect.

Never close a risk because a helper, test, module, or PR exists. Never label source-only review as runtime proof.

## 7. Required finding record

Every finding must contain:
1. Finding ID and title.
2. Affected repository/component.
3. Severity and current status.
4. Exact repository, branch, full commit SHA, file path, symbol, and line/range where available.
5. Evidence and reproduction conditions.
6. Root cause (or explicitly unknown).
7. Impact on data integrity, security, availability, cost, or user behavior.
8. Proposed minimal correction and affected files.
9. Required tests and acceptance criteria.
10. Actual verification result and evidence reference.
11. Residual risk and dependencies.
12. Owner decision/approval required.

## 8. Governance and reporting

Update the owning existing records in Governance Hub during the same work stage:
- EXECUTION_LOG.md for work actually performed.
- RISKS.md for risks and their status transitions.
- TEST_REGISTER.md for test inventory and evidence.
- ROADMAP.md for phase gates and dependencies.
- PROJECT_MASTER.md for current canonical status.
- ARCHITECTURE.md, DECISIONS.md, APPROVALS.md, or existing specifications only when their subject changes.

Do not create duplicate records or overwrite history. Keep Android and Backend records clearly separated. Record all commits and PR links. Every report must distinguish:
- discovered and uncorrected;
- correction planned;
- code changed but unverified;
- test failed;
- verified fix;
- blocked;
- owner decision required.

Each phase report must state scope, repositories/SHAs, files reviewed, findings, corrections, tests run/not run, evidence, residual risks, decisions needed, and next-phase gate.

## 9. Completion criteria

The audit is complete only when every in-scope layer has been reviewed or explicitly marked blocked/out of scope with reason; all findings have stable IDs and evidence; cross-component flows are traced; root causes and remediation dependencies are documented; relevant tests are mapped; exact-SHA verification evidence exists for every claim of a verified fix; and all residual risks and owner decisions are visible.

Do not claim the whole project is secure, complete, or production-ready merely because the audit document or a test suite exists.

## 10. Immediate execution instruction

**Begin Phase 0 only.** First read the current Governance Hub constitution, architecture, decisions, approvals, roadmap, risk register, execution log, and test register. Then inventory the current Android and Backend repositories and their PR/branch/commit relationships. This first phase is READ-ONLY.

Do not modify application source, tests, migrations, workflow files, branches, PR state, deployment settings, or production resources during Phase 0. Do not run GitHub Actions or CircleCI. Do not deploy or send messages. At the end of Phase 0, report the baseline and discrepancies, update the governance records, and stop at the Phase 1 approval gate.

**The objective is not a large report. The objective is evidence-backed discovery of root causes and safe, independently verifiable remediation while preserving all user data and approved project behavior.**


## Phase 0 execution record — 2026-12-26
- Status: **PHASE 0 COMPLETE / READ-ONLY**. Phase 1 remains NOT STARTED and requires explicit owner direction.
- Exact source snapshots, PR/branch comparisons, tree/test/migration inventory, source-of-truth matrix, prior-finding dispositions, and governance corrections are recorded in `PROJECTS/NetCards++/EXECUTION_LOG.md`, `TEST_REGISTER.md`, `RISKS.md`, `ROADMAP.md`, and `PROJECT_MASTER.md`.
- Current Android candidate: PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; Backend candidate: PR #7 @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; preserved Gravity base @ `7651def287e6d3d41fdab966d69f441c54a66dec`.
- Phase 0 found divergent PR chains, an unlinked Android branch candidate, stale PR description snapshots, and stale test-pack pins. The pack pins/register were corrected in Governance only.
- No app source, test source, migration, branch, PR metadata, or deployment configuration changed. No tests/build/CI/PowerShell/device/D1/Worker/Meta/deployment/live-send activity occurred.
- All test packs remain deferred to 2026-12-27. Phase 1 is not authorized by this report.


## Phase 1 execution record — owner authorized 2026-12-26
- Status: **IN PROGRESS / READ-ONLY SOURCE REVIEW**. Owner explicitly authorized transition after Phase 0 completion.
- Current reviewed application snapshots: Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; Backend PR #7 @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Initial end-to-end trace is recorded in Governance `ARCHITECTURE.md` and `EXECUTION_LOG.md`: Android local Room/backup, Backend inbound webhook/conversation/outbox, admin reservation/issuance, outbound queue/provider, delivery status callback, and missing Android→D1 boundary.
- Findings: AUD-SYNC-001, AUD-AND-001, AUD-AND-002, AUD-SEC-001, AUD-BE-001. Existing Backend risks for customer order flow, dispatcher wiring, crypto/delivery wiring, 24-hour template policy, webhook recovery, image/admin delivery, and payment settlement remain open.
- No application source/test/migration/branch/PR metadata/deployment changes were made. No tests/build/CI/D1/Worker/Meta/live WhatsApp operation was run. Test packs remain deferred to 2026-12-27.
- Phase 1 exit criteria remain open; Phase 2 is not started.


## Phase 1 exit record — 2026-12-26
- Status: **PHASE 1 COMPLETE / READ-ONLY SOURCE TRACE**. Owner authorized transition after Phase 0.
- Architecture, ownership and end-to-end source traces are recorded in Governance `ARCHITECTURE.md` and `EXECUTION_LOG.md`.
- Findings: AUD-SYNC-001, AUD-AND-001, AUD-AND-002, AUD-AND-003, AUD-SEC-001, AUD-BE-001, AUD-BE-002. Existing Backend release blockers remain open.
- Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; Backend PR #7 @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf`. Both remain Draft/open/unmerged.
- No app source/tests/migrations/branches/PR metadata/deployment settings changed. No tests/build/CI/D1/Worker/Meta/WhatsApp send was run. Test packs remain deferred until 2026-12-27.
- Phase 2 Android deep audit is NOT STARTED and requires explicit owner direction.


## Phase 2 — Android deep audit — owner authorized 2026-12-26
- Status: **COMPLETE / READ-ONLY SOURCE REVIEW**.
- Reviewed Android PR #3 at `7955e4f404614825311d8173f2d07cc827ab6bdf`: Room entities/DAO/database/migration, repository, import parser/file I/O, backup encryption/restore/document I/O, PIN gate, and inventory/history/trash/export/settings UI.
- Findings recorded: AUD-AND-004 through AUD-AND-008; earlier Android findings AUD-AND-001 through AUD-AND-003 remain open or owner-policy dependent.
- No Android source, tests, migrations, branches, PR metadata, or production resources were changed. No build/test/schema/PowerShell/device/Drive/CI activity occurred.
- Test packs remain deferred until 2026-12-27. No GitHub Actions/CircleCI or real WhatsApp sends.
- Phase 3 is NOT STARTED; explicit owner direction required.

## Phase 3 — detailed remediation strategy — owner authorized 2026-12-26
- Status: **COMPLETE / PLAN ONLY** (APR-0008).
- Dependency-ordered sequence: preserve source lineage; Android inventory-state integrity; Android at-rest protection and migration/backup recovery; Android bounded import and reliability; Backend webhook security/idempotency/recovery; encrypted card ingestion/key lifecycle; customer order flow/payment policy; outbound dispatch/template/media/delivery reconciliation; Android→D1 synchronization; integrated tests and staging.
- P0/P1/P2 overlays and cross-wave hard gates are recorded in RISKS.md and ROADMAP.md. No risk was marked fixed or verified by planning.
- Owner decisions required before implementation are explicitly listed: payment policy, PIN timeout, administrative export/share permissions, card image/media source, admin notification recipients/payload, import limits, encryption-key recovery and test-start authorization.
- No Android/Backend source, test, schema, migration, branch, PR metadata or runtime resource changed. No build/test/CI/D1/Worker/Meta/WhatsApp/deployment operation ran.
- Phase 4 implementation is NOT STARTED and requires a separate explicit owner instruction.


## Phase 4 first implementation wave — Android inventory-state integrity — 2026-12-26
**Status: SOURCE CHANGES WRITTEN / VERIFICATION PENDING. Authorization: APR-0009.**

### Baseline and implementation
- Android baseline reviewed for this wave: `b25841766ae917a8840995db3d8c672df879ab6e`.
- Android implementation head: `2f3a7e6de5009d0dfe77d4c0f3ae4f7f4ce52b30`.
- AUD-AND-004: trash restore uses retained `issuedAt` to preserve ISSUED versus AVAILABLE; no schema change.
- AUD-AND-002: local undo is conditional on ISSUED and explicitly described as local-only; WhatsApp delivery is not reversed.
- AUD-AND-003: warning confirmation added before inventory credential export/share. It is not a role-based authorization system; owner decision remains open.
- Test source added for trash restore and undo; NOT RUN.

### Acceptance and restrictions
- No finding is VERIFIED until tests and required independent review are completed.
- No Gradle build, Room schema generation, test, CI, PowerShell/device/backup restore verification, or test pack was run.
- No data was read or changed; no migration, merge, branch deletion, force push, production action, D1/Worker/Meta operation, real WhatsApp send, or paid service.
- Next review must verify that all soft-delete paths retain `issuedAt`, the restore semantics match legacy data, and the warning barrier does not get mislabeled as admin authorization.

## APR-0010 — Android credential export PIN gate — 2026-12-26
- Owner approved requiring administrator PIN before every card export.
- Source changes are on Android PR #3 at eaec31b573f49a9cad1ed760e4912aa6e1080508: PIN verification before share, no-PIN fail-closed guidance, and current-PIN verification before changing an existing PIN.
- The PIN gate does not touch the Backend/WhatsApp fulfillment path; customers still receive cards automatically without Android app entry or PIN.
- Source wiring was inspected, but build/tests/device checks are NOT RUN. Four-digit PIN with no persistent throttling or Keystore-bound protection remains a residual risk. Status CODED / VERIFICATION PENDING, not VERIFIED.

## AUD-AND-001 / APR-0011 — Room credential-at-rest remediation source checkpoint — 2026-12-26
- Owner authorized Android Room card-password encryption and a data-preserving migration (APR-0011).
- Source implementation on android/room-v2-backup-v3 at commit 2a92f2b3c308d004fb870ae22780681fe532324a:
  - AES-256-GCM with an Android Keystore per-install key; randomized nonce and authentication tag.
  - Immutable card stable UUID bound into AES-GCM AAD and checked by the CardEntity accessor.
  - Room v3 BLOB password column through a property-scoped converter.
  - Non-destructive v2→v3 cards-table rebuild; existing v1 upgrades 1→2→3. IDs, stable UUIDs, category relationships, status, timestamps and indexes are copied and checked.
  - SQLite secure_delete plus first-open WAL checkpoint/truncation and VACUUM cleanup.
  - Existing encrypted portable backup v3 remains passphrase-based and compatible; explicit legacy v2 import is encrypted when written to Room.
- Test source added for migration success/rollback, encrypted storage, wrong-key/tamper behavior and per-card ciphertext substitution. All tests NOT RUN. Build, KSP schema generation, device migration and backup restore NOT RUN.
- Classification: CODED / VERIFICATION PENDING. AUD-AND-001 and RISK-0001 remain OPEN until exact-SHA tests, schema review, pre-upgrade encrypted backup/verified restore and physical-device migration/restore are evidenced.
- Residual: Keystore key is installation-local and not exported; recovery depends on the encrypted portable backup/passphrase. Hardware backing varies. SQLite cleanup is not forensic flash erasure. Key rotation/escrow and maximum-inventory performance remain unverified.
- No user data was accessed/changed, no test/CI/build was run, no merge/deployment/WhatsApp send occurred.

## Independent review of APR-0011 implementation — 2026-12-26
- Reviewed source at Android PR #3 head 2a92f2b3c308d004fb870ae22780681fe532324a; files reviewed include Entities, CardPasswordCrypto, CardsDatabase, CardsDao, CardsRepository, BackupManager, Gradle KSP configuration and migration/crypto tests.
- REV-AND-001 (P2): onOpen cleanup (WAL checkpoint + VACUUM) also runs for a fresh empty database when the SharedPreferences marker is absent. It should distinguish newly created DB from legacy DB upgraded from plaintext; checkpoint failure handling must be explicitly tested.
- REV-AND-002 (P1 release gate): KSP schema export points to app/schemas but no generated schema JSON is present in the branch tree/PR files. A real authorized build is required; do not fabricate schema snapshots.
- REV-AND-003 (P2): migration fixtures do not cover the 256-row keyset batch boundary. Add a 257+ card migration fixture with full field/identity checks.
- REV-AND-004: no independent build/KSP/Robolectric/PowerShell/device evidence. Source inspection is not a test pass.
- No code changes were made during this review. Android PR #3 remains Draft/open/unmerged. No tests/build/CI/user-data access/merge/deployment/WhatsApp send.
- Required next step: resolve review findings and prepare exact-SHA Windows verification pack; execution awaits separate owner authorization.

### APR-0011 follow-up source remediation — 4d63aef786ef83c2ef2de03a64f867e3d2820cad
- REV-AND-001 remediation added: newly created databases mark legacy cleanup complete during onCreate; existing upgraded databases still execute the one-time WAL checkpoint/VACUUM path. Source only; startup behavior NOT RUN.
- REV-AND-003 coverage added: 257-card migration fixture crosses the 256-row batch boundary and verifies stable IDs and all card fields. Test NOT RUN.
- Added fresh database startup test and cleanup-marker isolation.
- Prepared exact-SHA Windows script requiring branch, SHA and clean worktree; it runs KSP, unit/Robolectric tests and assembleDebug and captures generated Room schemas/logs outside the repo. Script NOT executed or PowerShell-validated.
- REV-AND-002 remains open pending generated schema JSON. Checkpoint-busy behavior and physical-device migration/restore remain unverified.


## APR-0012 source review addendum — 2026-12-27
- Android: AUD-AND-005/006/007/008 have source corrections on PR #3: lifecycle PIN relock; 10 MiB strict UTF-8 streaming import with IO dispatcher; backup JSON/crypto on Default dispatcher; atomic Room full reset with accurate failure reporting. Latest head d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd. All CODED / VERIFICATION PENDING.
- Backend: AUD-SEC-001 source correction on PR #7 connects fail-closed runtime config validation to Worker entry and defaults APP_ENV to production. Conversation CAS projection defect also corrected by selecting last_event_id. Latest head 4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c.
- Remaining critical customer fulfillment and sync gaps remain blocked by missing payment policy, card ingestion/key lifecycle, trigger/service-window/media wiring and D1 concurrency evidence. No speculative live order/issuance behavior added.
- No tests, builds, CI, device checks, D1 operations, deployment, WhatsApp sends, or merge occurred.
