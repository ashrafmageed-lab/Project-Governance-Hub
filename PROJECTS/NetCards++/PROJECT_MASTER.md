# NetCards++ — Project Master

## الهوية
- الغرض: إدارة مخزون كروت الإنترنت وصرفها عبر WhatsApp Business Cloud API الرسمية.
- الحالة العامة: IN_PROGRESS.
- المالك: صاحب القرار النهائي هو مالك المشروع.
- المرجع الأعلى: دستور NetCards++ المعتمد.

## المستودعات والمكونات
| Component | Repository | Scope |
|---|---|---|
| Android | https://github.com/ashrafmageed-lab/NetCards | تطبيق محلي Offline وإدارة الكروت والبيانات |
| Backend | https://github.com/ashrafmageed-lab/netcards-whatsapp-automation | الطلبات وWebhooks والحجز والصرف والطوابير والإرسال |

يجب فصل سجلات Android وBackend وعدم جمع نتائج اختباراتهما.

## الوثائق المالكة
- الدستور: CONSTITUTION.md
- المعمارية: ARCHITECTURE.md
- خارطة الطريق: ROADMAP.md
- القرارات: DECISIONS.md
- التنفيذ: EXECUTION_LOG.md
- الاختبارات: TEST_REGISTER.md
- المخاطر: RISKS.md
- الموافقات: APPROVALS.md
- القيادة الهندسية وتوزيع الأدوات: ENGINEERING_TEAM.md

## الحالة المثبتة
- توجد تغييرات سابقة مبلغ عنها في PRs، لكن نتائج البناء والاختبارات لم تثبت في السجل الحالي.
- لا تعتبر أي تغيير منتهي الكود ناجحًا بالاختبار دون سجل دليل مرتبط بـSHA.
- لا دمج في مستودعي التطبيقات، ولا إرسال حقيقي، ولا نشر إنتاجي دون موافقة صريحة.

## مكونات مستقلة
- COMPONENTS/ANDROID/ يوثق Android فقط.
- COMPONENTS/BACKEND/ يوثق Backend فقط.


## Live checkpoint — 2026-12-26
- Backend PR #6 is open and unmerged at head b9882904c3f20b99f4406e237c186186d880e720. It contains substantial backend hardening on schema version 4, but is NOT approved.
- Blocking gaps confirmed by diff review: prohibited GitHub Actions workflow reintroduced; customer conversation reply previews are not enqueued/sent; no autonomous Worker scheduled/Queue trigger invokes the Dispatcher; test claims need exact-SHA evidence; continuation prompt is stale.
- A blocking review comment was posted to PR #6 (comment ID 8096498067).
- Supplied local backend run is 76/77 with one META_4 retryability failure; exact SHA is missing. PR #6 claim of 77/77 is not independently verified.
- Android PR #1/#2 remain open Draft and unmerged; Android build, Room migration, and backup/restore tests remain unverified.
- No application PR was merged; no GitHub Actions run; no real WhatsApp send; no deployment.
- Next gate: correct PR #6 and verify on exact SHA, then continue Android data safety, then design the Android↔Backend sync contract.


- Additional live finding: Backend PR #6 is on a parallel/diverged branch, not the continuation of PR #1→#2→#3. It is 45 commits behind the PR #3 tip and 8 behind the integration branch, with overlapping source files. Direct merge is prohibited until branch reconciliation is reviewed.



## اعتماد خطة العمل ونقطة التوقف — 2026-12-26
- البرومبت التنفيذي وتوزيع التخصصات الثمانية معتمدان من المالك كخطة العمل الرسمية؛ التفاصيل المرحلية في ROADMAP.md، والتفويض في ENGINEERING_TEAM.md.
- فرع Backend `integration/reconcile-pr1-pr2-pr3-2026-12-26` محمي باعتباره عملًا عالي القيمة أنتج باستخدام حصة شهر كامل من Gravity. يجب الحفاظ عليه وفحصه قبل أي reconciliation، ولا يُفترض اعتماده أو دمجه تلقائيًا.
- إزالة workflow المحظور من PR #6 نُفذت بموافقة المالك، commit `51e29a9521d11f2718cbe4610a00d6f99da2d739`; الملف غير موجود على الفرع.
- لا تزال PR #6 غير معتمدة؛ لا دمج ولا إرسال حقيقي ولا نشر. الاختبارات لم تُنفذ في هذه المرحلة.


## Gravity branch audit checkpoint — 2026-12-26
- Protected Backend branch `integration/reconcile-pr1-pr2-pr3-2026-12-26` was inspected and left unchanged; live comparison reports 8 commits ahead of master and 20 changed paths.
- Valuable assets include production-path tests, atomic reservation/issue batches, outbound lease/attempt controls, and ambiguous-delivery quarantine.
- Not production complete: WhatsApp replies are previews only, conversation confirmation does not issue an order, Dispatcher has no autonomous trigger, webhook normalizer processes only the first event, and PROCESSING events have no safe recovery lease.
- Gravity test harness is SQLite single-connection; it does not prove production D1 concurrency. No tests were run in this audit.
- PR #6 and Gravity diverge (PR #6 is 5 commits ahead / 8 behind Gravity) and have conflicting migration 0004 files. No direct merge is permitted.
- PR #6 cipher delivery caller does not pass card ID as AES-GCM AAD; security fix required before acceptance.
- Current state: code review only; no source changes, no PR merge, no deploy, no WhatsApp send. Continue under the approved eight-discipline roadmap.


- Additional PR #6 P0 blockers confirmed: Webhook duplicates can process existing RECEIVED/PROCESSING rows; network/408/5xx outcomeUnknown can be retried and duplicate card delivery; outbound result update is not guarded by the matching CLAIMED attempt. Preserve Gravity's unique-claim, uncertain-delivery quarantine, and attempt consistency protections. Review comment: 8096889646.


## Backend reconciliation implementation checkpoint — 2026-12-26
- Gravity branch remains protected and unchanged at exact SHA `7651def287e6d3d41fdab966d69f441c54a66dec`.
- New working branch `feat/backend-reconcile-gravity-2026-12-26` and Draft PR #7 target the Gravity branch. PR #7 is not merged.
- First code batch adds additive schema v5 for outbound backoff/dead-letter and updates outbound claims/results to enforce due times, attempt limits, explicit-rejection retry only, UNKNOWN quarantine, and attempt-ledger consistency.
- Test coverage was added but not run. Current branch head SHA `11dfc70427c5990b143363a8c91d5aa4e5fcb41e`.
- Remaining critical gaps: no autonomous Dispatcher trigger; no complete customer WhatsApp CONFIRM/reply queue; webhook batching/claim recovery incomplete; card cipher AAD must be mandatory at production callers; exact-SHA tests pending.
- No merge, deploy, real WhatsApp send, CircleCI or GitHub Actions.



- Follow-up in Draft PR #7: multi-event Webhook normalization and sequential per-event processing added while retaining Gravity's atomic unique insert claim. Individual event hashes remain stable across batch composition. New batch tests were added but not run. Latest head `b0c07e56d26d3fef95b063098c9e72c92bfd51d9`; 9 commits ahead / 0 behind Gravity; PR remains Draft and unmerged.
- Webhook liveness remains open: PROCESSING may stick after worker crash. No unsafe reclaim was added; fenced recovery and atomic side-effect checkpoints remain required.



- Operations follow-up in PR #7 exposes retry schedule and dead-letter metrics/filter in API/dashboard; manual requeue remains intentionally absent. Python operations regression fixture updated but NOT RUN. Latest PR #7 head `84bfcd473ebf18152f7e1d29be8c14b2da90ae1a`, 13 commits ahead / 0 behind Gravity; Draft/open/mergeable, not merged.



- Security follow-up in PR #7 adds card-bound AES-GCM with mandatory card ID AAD, key ID/key ring support, and lease-bound customer/admin composers that read the card ID from DB. Tests were added but NOT RUN. No card ingestion/encryption workflow is connected yet; existing ciphertext format/key lineage must be inventoried before enabling the decryptor. Latest PR #7 head `91acf555586811e5f3e876147e3f28ee70bb8516`, 20 commits ahead / 0 behind Gravity; Draft/open/mergeable and unmerged.
## Backend atomic conversation checkpoint — 2026-12-26
- Backend PR #7 head: `91acf555586811e5f3e876147e3f28ee70bb8516`; Draft/open/unmerged.
- Added v6 fenced event claims and recovery, session revision/last-event CAS, atomic conversation reply outbox, and database completion guard.
- Reviewed `confirmOrder` session completion now increments revision and clears last-event ID.
- Regression tests are written but NOT RUN. Only an isolated SQLite DDL/trigger smoke check was performed; no claim of full test success or D1 concurrency proof.
- Conversation replies are queued but not autonomously dispatched. WhatsApp CONFIRM→order issue path remains incomplete. No real WhatsApp sends, no deployment, no merge.
## Customer issuance path — audit gate (2026-12-26)
- Backend PR #7 head `91acf555586811e5f3e876147e3f28ee70bb8516`; no code changes from this audit.
- Existing reservation and confirmation functions are admin-only; WhatsApp conversation does not invoke them. CONFIRM currently does not issue a card.
- Customer issuance is blocked pending: owner payment-policy decision; verified production card encryption-on-ingest and key lineage; image media source; admin notification recipient/config.
- Do not issue stock based only on a customer-declared payment method until owner explicitly approves that rule.
- No tests run in this audit; no merge, deployment, real sends, or Gravity modifications.


## Android → D1 inventory sync decision and audit — 2026-12-26
- Owner confirmed that WhatsApp stock will reach D1 through synchronization from the Android app.
- Decision DEC-0007 and architecture boundary recorded in DECISIONS.md and ARCHITECTURE.md.
- Android main source review confirmed blockers: local auto-generated Long IDs, backup restore ID remapping, Room v1 destructive migration fallback, no INTERNET permission, and plaintext password fields in the inspected Room entity/JSON builder (full backup caller chain still requires review).
- Backend PR #7 schema expects TEXT identities and encrypted password ciphertext, but no production inventory ingestion/encryption path exists.
- Status: DESIGN/AUDIT REQUIRED; no application code changes, no tests/build, no merge, no deployment, no WhatsApp sends. Protected Gravity branch remains untouched.


## Owner-approved feature requirement — 2026-12-26
- DEC-0008: all customer card fulfillment is WhatsApp-only; Android does not dispense cards to customers, online or offline. Android retains offline inventory/admin management.
- A future Customer Delivery Archive & Payment Tracking feature is approved as a planned requirement: customer/delivery history, payment ledger including partial payments, weekly debt filters/reports, and first WhatsApp reminder after 72 hours for outstanding balances.
- Full specification: `FEATURE_SPECS/CUSTOMER_DELIVERY_PAYMENT_ARCHIVE_AND_REMINDERS.md`.
- Status: DOCUMENTED / PLANNED ONLY. No Android/Backend feature implementation or tests are claimed.


## Android backup/restore audit checkpoint — 2026-12-26
- Active Android chain verified live: PR #1 head `9693945b02ab85388ac6feb5e5f5689145f71c2c`; PR #2 head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`. Both Draft/open/unmerged.
- Confirmed positive controls: AES-256-GCM/PBKDF2 portable backup; Room snapshot transaction; atomic restore transaction; explicit legacy plaintext warning; destructive migration fallback removed on the proposed PR chain only.
- Confirmed blocker: replaying a backup can duplicate categories/cards because restore creates new local category IDs and has no immutable UUID identity. Additional validation gaps: silently skipped malformed card rows and unvalidated status values.
- Room passwords remain plaintext at rest; portable backup encryption does not solve database-at-rest encryption.
- Export currently shares encrypted JSON as text/plain; restore is manual paste. Restore cancel leaves in-memory text/passphrase state uncleared.
- Status: PHASE 1 AUDIT IN PROGRESS / SOURCE FINDINGS RECORDED. No application source changed, no build/tests run, no merge/deployment/real WhatsApp send. No GitHub Actions or CircleCI.
- Next gate: design and implement the smallest safe UUID + versioned backup + strict atomic validation change on the existing PR #1→#2 chain, then verify with migration/restore/replay fixtures before drafting the sync contract.


### Additional Android import/export finding — 2026-12-26
- The source audit also covered text/file stock import and card export. Replace-mode import has a delete-then-insert sequence without one transaction and may apply only valid parsed rows; see RISK-0035 / AUD-IMPORT-001.
- Individual card text export shares username/password content as plaintext text/plain and is separate from encrypted portable backup. Android customer dispense/share paths remain subject to DEC-0008 enforcement.
- No Android source changes or runtime tests were made. Limited SQLite reproduction only; no Room/Android PASS.


## Android backup v3 / Room v2 design gate — 2026-12-26
- Design proposal: `FEATURE_SPECS/ANDROID_BACKUP_V3_AND_ROOM_V2_DESIGN.md`.
- Proposed Room schema v2 adds immutable stable UUIDs to categories and cards while retaining current local Long primary keys and foreign-key relationships.
- Proposed backup plaintext payload schema v3 carries stable UUIDs and category UUID references. Existing encrypted envelope crypto format v3 remains unchanged; the two version numbers are separate.
- Restore v3 is additive MERGE-ONLY: exact UUID/content matches skip; same UUID with different content or a unique category/name conflict rejects the entire transaction. No clearing/replacing existing inventory.
- Legacy v2 remains importable only after the explicit plaintext warning. SHA-256 receipt blocks exact replay only; different v2 exports cannot be reliably recognized as the same logical dataset.
- Replace-mode text import must be prevalidated and executed in one Room transaction; invalid lines reject by default.
- Status: DESIGN PROPOSED; no Android source implementation/build/tests yet. Keep Android PRs Draft/unmerged.


### Android Room v2 implementation status — 2026-12-26
- The dedicated child branch android/room-v2-backup-v3 now contains the first implementation slice at SHA 3119a1290a128d972207c4c2b8f109a7ed78dd17.
- Added stable UUID identity for categories/cards without replacing existing Room Long IDs or foreign-key relationships; added Room 1→2 migration and fresh seed UUID generation.
- Added a migration Robolectric test source and configured KSP Room schema export.
- Status is SOURCE IMPLEMENTED / TEST NOT RUN. No generated schema JSON, Android build, Robolectric execution, migration rollback evidence, merge, or deployment is claimed.
- Backup payload v3, strict validation, idempotent restore, legacy receipt, atomic stock text import, DEC-0008 enforcement, and independent review are still open gates.


### Android Room v2 / Backup v3 implementation checkpoint — 2026-12-26
- Implementation child branch android/room-v2-backup-v3 is 20 commits ahead of PR #2 head and has Draft PR #3 targeting security/encrypted-portable-backups. Latest source SHA: 4873381f152e2f83cde728b93ab7458c2676d7b2.
- Room schema v2 source adds stable UUIDs for categories/cards and backup_import_receipts; current Long IDs and FK remain. Migration source and rollback fixture test are present.
- Backup payload v3, strict validation, UUID-idempotent merge-only restore, legacy v2 receipt, atomic text replace import, and DEC-0008 local customer-delivery UI blocking are source-implemented.
- Test source is present but all Android/Robolectric tests remain NOT RUN. Room schema JSON and Android build are NOT RUN. Limited Python/SQLite migration SQL reproduction is not Room test evidence.
- Status: IMPLEMENTATION SOURCE WRITTEN / VERIFICATION OPEN. No merge, sync implementation, deployment, or real WhatsApp sends.


### Android review correction and import completion — 2026-12-26
- Independent review caught and fixed a missing CategoryEntity stableId unique-index declaration to match the migration DDL; do not close Room migration gate until generated schema validates.
- CategoriesScreen document picker is now wired rather than no-op; file imports use the same parser and transaction path.
- Replace mode rejects invalid rows and empty/all-duplicate input before deleting AVAILABLE stock.
- Additional test sources cover category UUID uniqueness, dangling references, legacy receipt rollback, empty source protection. All Android tests/build/schema generation remain NOT RUN.
- Latest Android source head: 6e0e9e485b4e165d4d909ae97b8dae956a8bc8c3; Draft PR #3 targets PR #2 branch and remains unmerged.


### Local test execution support — 2026-12-26
- Added a Windows PowerShell helper scripts/verify-room-v2-backup-v3.ps1 to run the exact local test/build batch and collect logs/schema output. It is not a CI service and has not been executed. All Android tests/build/schema generation remain NOT RUN.


### Backup storage destination
- Android backup export now offers saving the encrypted JSON through the system document picker (Google Drive can be selected if its provider is installed/configured) as well as the existing generic share action. Restore supports opening a backup file through the system picker or manual paste.
- This is SAF provider integration, not direct Google Drive API integration or automatic cloud synchronization. Device/provider roundtrip must be tested before calling it verified.
- BackupDocumentIO bounded I/O and unit tests are source-written; Android build/tests and physical-device Drive validation NOT RUN.


## Owner-approved feature requirement — Al-Bahr Al-Mabni plans and random card selection (2026-12-26)
- Category: `المبنى البحري`; plans: `5 GB` and `10 GB` stored as the card `plan` attribute, not separate top-level categories.
- WhatsApp customer flow: choose category, choose plan, declare payment method, then confirm according to owner-approved payment policy.
- Random selection applies to existing AVAILABLE card records only; do not generate or alter stored passwords. Selection must be uniform within exact category+plan using Web Crypto CSPRNG/rejection sampling, followed by an atomic conditional claim.
- Android remains offline inventory administration only; all customer fulfillment remains WhatsApp-only (DEC-0008).
- Full specification: `FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md`.
- Status: REQUIREMENT APPROVED / SPECIFICATION RECORDED / IMPLEMENTATION NOT STARTED. Android backup/restore gate remains open; no backend work or sync before closure unless the owner explicitly approves an exception.
- Payment-method declaration is not proof of settlement. Owner must decide the payment policy before issuance is implemented.


### Unified test execution system — 2026-12-26
- Canonical test inventory and source mapping: `TEST_REGISTER.md`.
- Local pack selectors, Windows runner, and instructions: `TEST_PACKS/netcards-test-packs.json`, `TEST_PACKS/Invoke-NetCardsTestPack.ps1`, `TEST_PACKS/README.md`.
- Current status: source written / PowerShell validation and pack execution NOT RUN. No test PASS claimed. See `EXECUTION_LOG.md` and `RISKS.md`.



## Governance status classification — 2026-12-26
- All project findings must be separated into: discovered/open; correction written/verification pending; verified fix with exact-SHA evidence; owner decision required; or blocked.
- Current Backend PR #7 state: test-fixture-only correction committed, rerun NOT RUN; runtime integration/security/payment/recovery gaps remain OPEN as detailed in RISKS.md.
- Current Android PR #3 state: source changes written, Android/Room/Windows/device verification NOT RUN; do not claim verified fixes.
- No new application fix is classified VERIFIED in this checkpoint. See EXECUTION_LOG.md and RISKS.md for the full evidence-backed classification and risk IDs.


## Canonical deep audit protocol — 2026-12-26

- Master protocol: `PROJECTS/NetCards++/AUDIT/MASTER_DEEP_ENGINEERING_AUDIT.md` (AUDIT-MASTER-001).
- The protocol requires fresh evidence validation from current repository/branch/commit state while preserving prior findings and history.
- Audit is gated by layer. Only Phase 0 (read-only repository/evidence inventory) is authorized to start; later phases require review of the previous phase's report and owner direction.
- No application source or tests changed when adopting the protocol. Phase 0 has NOT STARTED; no test/build/CI/deployment/live-message result is claimed.


## Live audit checkpoint — AUDIT-MASTER-001 Phase 0 — 2026-12-26
- Phase 0 fresh inventory is COMPLETE and READ-ONLY. Exact repository heads, PR/branch relationships, tree/test/migration inventory, and discrepancies are recorded in `EXECUTION_LOG.md` and `TEST_REGISTER.md`.
- Android current candidate: PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; legacy main @ `1a73065e1c480bf416fd1041f95e023f4c814473`.
- Backend current candidate: PR #7 @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; Gravity base @ `7651def287e6d3d41fdab966d69f441c54a66dec`; default master @ `2d0faa8c7a82b5f86ad0af72635d300bb37b7b3a`.
- Gravity branch remains preserved. Android/Backend PR chains contain divergence/parallel branches requiring reconciliation; an unlinked Android branch requires review but was not modified.
- Governance test-pack pins and stale test-register details were corrected. No application repository was changed.
- All tests remain NOT RUN / DEFERRED until 2026-12-27. No build, CI, deployment, live D1, or WhatsApp send was run.
- Phase 1 architecture/data-flow audit is NOT STARTED and remains gated on explicit owner direction.


## Live checkpoint — AUDIT-MASTER-001 Phase 1 — 2026-12-26
- Owner authorized Phase 1 after Phase 0. Phase 1 is IN PROGRESS / READ-ONLY.
- Current source pins: Android PR #3 `7955e4f404614825311d8173f2d07cc827ab6bdf`; Backend PR #7 `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Android local Room CRUD/import/backup is source-traced; no Android→D1 sync/network/outbox path is present in PR #3 tree and INTERNET permission is absent. Card passwords remain plaintext in Room; backup envelope encryption is separate.
- Backend inbound webhook/session/reply-outbox path is source-traced. Customer CONFIRM does not create an order. Admin-only reservation/confirmation exists. Outbound dispatcher/provider client/card composer are not wired to the Worker or an automatic trigger. Delivery callbacks update outbound_messages only; no order/card delivered_at archive is present.
- New Phase 1 findings: AUD-SYNC-001 (critical), AUD-AND-001 (high), AUD-AND-002 (owner decision), AUD-SEC-001 (high, conditional configuration), AUD-BE-001 (high). Existing risks are cross-referenced in RISKS.md.
- No app source/tests/migrations/branches/PR metadata were changed. No tests/build/CI/deploy/live D1/Meta/WhatsApp send was run. All packs remain deferred until 2026-12-27.
- Phase 1 remains IN PROGRESS; Phase 2 has not started.


## Phase 1 exit checkpoint — 2026-12-26
- AUDIT-MASTER-001 Phase 1 is COMPLETE at read-only source-review level.
- Current source pins remain Android PR #3 `7955e4f404614825311d8173f2d07cc827ab6bdf` and Backend PR #7 `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; both Draft/open/unmerged.
- Critical architectural gap: no Android→D1 inventory sync. Other findings cover plaintext Room passwords, Android manual WhatsApp share bypass, local Undo semantics, unsigned-webhook config bypass, missing delivery archive/status reconciliation, and unmatched status callbacks.
- Backend customer CONFIRM still does not create orders; queue dispatch/provider wiring and template/image delivery remain incomplete.
- No application source/test/migration/branch/PR metadata/deployment state changed. No tests/build/CI/D1/Worker/Meta/WhatsApp operation was run. Test packs remain deferred until 2026-12-27.
- Phase 2 Android deep audit is NOT STARTED; explicit owner direction required.


## Live checkpoint — AUDIT-MASTER-001 Phase 2 — 2026-12-26
- Owner authorized Phase 2 by selecting option 2. Android deep audit is COMPLETE at read-only source-review level.
- Android PR #3 snapshot: `7955e4f404614825311d8173f2d07cc827ab6bdf`, Draft/open/unmerged.
- New Android findings: AUD-AND-004 through AUD-AND-008. Key risks: trash restore can convert previously ISSUED cards to AVAILABLE; PIN gate does not relock on background; text import is unbounded; backup crypto/JSON work is on UI dispatcher; full reset is not atomic.
- Positive source observations do not constitute runtime verification: candidate uses forward Room migration, stable UUIDs, AES-256-GCM portable backup, transactional restore/import, and no INTERNET permission.
- No Android source/tests/migrations/branches/PR metadata changed. No build, test, schema generation, PowerShell, device/Drive, CI, deployment or WhatsApp send was run.
- Test packs remain NOT RUN / DEFERRED until 2026-12-27. Phase 3 is NOT STARTED and requires explicit owner direction.

## Live checkpoint — AUDIT-MASTER-001 Phase 3 — 2026-12-26
- Owner selected option 3 and authorized detailed remediation planning only (APR-0008).
- Phase 3 plan is recorded in ROADMAP.md, RISKS.md and EXECUTION_LOG.md. It sequences Android inventory integrity, Android at-rest protection/recovery, Android reliability, Backend webhook/security, encrypted card ingestion/key lifecycle, customer order/payment policy, outbound dispatch/delivery reconciliation, Android→D1 sync, then integrated verification/staging.
- Critical dependencies: no sync before Android migration/backup and Backend encrypted-ingestion gates; no issuance before payment policy and ciphertext/key lineage; no autonomous dispatch before ambiguous-send quarantine and delivery reconciliation.
- Owner decisions remain required for payment semantics, PIN timeout, administrative credential export/share boundary, card image/media source, admin notification recipient/payload, import limits, key recovery and test start.
- No Android/Backend source, tests, schemas, migrations, runtime settings, branches or PR metadata changed. No tests/build/CI/D1/Worker/Meta/WhatsApp send/deployment ran.
- Android PR #3 remains at 7955e4f404614825311d8173f2d07cc827ab6bdf; Backend PR #7 remains at 4a92c0f4b066a68b6a16e009a2f3691b853363bf. Governance PR #3 remains Draft/open/unmerged.
- Phase 3 is COMPLETE as a plan only. Phase 4 implementation is NOT STARTED and requires a separate explicit owner instruction.


## Live checkpoint — Phase 4 first Android inventory-integrity wave — 2026-12-26
- Owner authorization: APR-0009 ("٤"), first Android inventory-integrity wave only.
- Android implementation branch: `android/room-v2-backup-v3`; latest implementation commit: `2f3a7e6de5009d0dfe77d4c0f3ae4f7f4ce52b30`; PR #3 remains Draft/open/unmerged.
- Trash restore preserves ISSUED versus AVAILABLE using the existing `issuedAt` marker; no Room schema migration.
- Local undo is restricted to ISSUED rows and requires explicit confirmation that it affects local Room only.
- Inventory export/share now requires a warning confirmation, but actual role-based admin-only authorization remains unresolved.
- Test source added; all tests NOT RUN. No build, schema generation, CI, device validation, or data mutation.
- No merge, deployment, real WhatsApp send, paid service, or change to Backend.

## Owner-approved Android export PIN gate — 2026-12-26
- APR-0010 authorizes requiring the existing administrator PIN before every category credential export and pre-purge export.
- Implementation is on Android branch android/room-v2-backup-v3 at eaec31b573f49a9cad1ed760e4912aa6e1080508; Android PR #3 remains Draft/open/unmerged.
- No configured PIN means export is blocked with guidance to set one in Settings. Changing an existing PIN requires the current PIN.
- This is strictly an Android export/share boundary. Automated customer delivery remains Backend/WhatsApp-only and never requires owner app entry or PIN.
- No build/test/CI/device verification has run; implementation remains CODED / NOT VERIFIED. Four-digit PIN hardening (attempt throttling and Keystore protection) remains an open security improvement.

## APR-0010 corrective checkpoint — 2026-12-26
- Source review identified and corrected a pending-export state handoff defect: Android commit 780d1823645910fe7121414f51c24b3157c2bf24 preserves the export payload until successful PIN verification and clears it on cancellation or missing PIN.
- Latest Android branch head: 780d1823645910fe7121414f51c24b3157c2bf24. PR #3 remains Draft/open/unmerged.
- PIN implementation detail: PBKDF2-HMAC-SHA256, 120,000 iterations, four-digit PIN hash in SharedPreferences; no persistent attempt throttling or Keystore binding. Build/tests/device verification NOT RUN.
- No change to Backend/WhatsApp fulfillment. No merge, CI, production, or real message send.

## APR-0011 — Android Room password encryption checkpoint — 2026-12-26
- Owner approval: APR-0011 authorizes Android Room at-rest credential encryption and a safe legacy-data migration.
- Android branch: android/room-v2-backup-v3; latest source commit: 2a92f2b3c308d004fb870ae22780681fe532324a; PR #3 remains Draft/open/unmerged.
- Room version 3 stores the existing password column as encrypted BLOB using AES-256-GCM and an Android Keystore per-install key. Ciphertext AAD binds to each card stable UUID.
- MIGRATION_2_3 rebuilds only the cards table and preserves row IDs, category references, stable IDs, card status/timestamps, plan/name and indexes. Room v1 upgrades through v1→v2→v3. The migration checks row counts, authenticates every converted record and runs foreign_key_check.
- First-open cleanup enables SQLite secure_delete, truncates WAL and VACUUMs once. Portable encrypted backup v3 remains unchanged; legacy v2 imports are explicitly confirmed and encrypted on local insert.
- Test source added/updated for migration success/rollback, at-rest BLOB, randomized/tamper/wrong-key behavior and stable-ID substitution. All tests NOT RUN; build/schema/device validation NOT RUN.
- AUD-AND-001 / RISK-0001 remains CODED / VERIFICATION PENDING, not resolved. Before updating existing stock, require an encrypted portable backup with verified restore, exact-SHA tests, generated Room schema review and physical-device migration/restore.
- Keystore key recovery depends on the encrypted portable backup/passphrase. Hardware backing varies by device; key rotation/escrow is not implemented. No app data was accessed or changed. No merge, CI, deployment, Backend/D1 change or WhatsApp send.

## APR-0011 independent review status — 2026-12-26
- Android implementation head reviewed: 2a92f2b3c308d004fb870ae22780681fe532324a.
- Review findings remain open: REV-AND-001 (fresh database unnecessarily executes one-time VACUUM/checkpoint), REV-AND-002 (generated Room schema JSON absent; release gate), REV-AND-003 (no 257+ row batch-boundary migration test), REV-AND-004 (no build/test/device evidence).
- All fixes remain CODED / VERIFICATION PENDING. No test or build executed. PR #3 remains Draft/open/unmerged.
- Governance PR #3 branch latest after this review: 246fc18ad55ebdd9e72f874b83ae26b9e03bd7d2.

## APR-0011 source review remediation and test batch
- Latest Android source/test-script commit: 4d63aef786ef83c2ef2de03a64f867e3d2820cad; PR #3 remains Draft/open/unmerged.
- Fixed fresh-install cleanup path at source level and added test source for 257-card batch-boundary migration and fresh database startup. Both NOT RUN.
- Windows exact-SHA batch is prepared; command: `.scripts/verify-room-v2-backup-v3.ps1 -ExpectedCommitSha 4d63aef786ef83c2ef2de03a64f867e3d2820cad`.
- No PowerShell validation, Gradle/KSP build, tests, device restore or CI run. Generated Room schema JSON remains pending. No merge/deployment or user-data change.


## Latest engineering checkpoint — 2026-12-27
- Owner APR-0012 authorizes continuous source/documentation remediation and explicitly excludes tests.
- Android PR #3 latest head: 032313564cf2fdf55edba6f9ffcfda0931f3c767; source-only corrections: atomic full reset, accurate reset failure message, PIN relock on background/process recreation, bounded strict-UTF8 text import, and background backup JSON/crypto.
- Backend PR #7 latest head: 4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c; source-only corrections: conversation session last_event_id projection and Worker runtime configuration fail-closed enforcement.
- Both PRs remain Draft/open/unmerged. All tests/builds/CI/device checks remain NOT RUN. No user data, live D1, production service, or WhatsApp customer send was touched.
- Critical fulfillment, key lifecycle, dispatcher, payment policy, sync, and delivery reconciliation blockers remain open; see RISKS.md and ROADMAP.md.
