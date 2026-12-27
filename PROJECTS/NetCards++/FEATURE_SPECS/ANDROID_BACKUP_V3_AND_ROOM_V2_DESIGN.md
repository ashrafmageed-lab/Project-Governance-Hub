# Android Room v2 + Portable Backup Payload v3 — Design Gate

**Date:** 2026-12-26  
**Status:** DESIGN PROPOSED / IMPLEMENTATION NOT STARTED  
**Scope:** Android repository ashrafmageed-lab/NetCards, existing PR chain #1 → #2.  
**Reviewed source baseline:** PR #2 head 74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f.

## 1. Goal
Eliminate restore replay duplication and partial import, establish immutable cross-install identities for categories/cards, preserve legacy backup compatibility, and make the backup contract safe for a later Android→D1 sync. Do not introduce sync behavior in this change.

## 2. Current source facts
- Room schema is version 1; exportSchema=false.
- CategoryEntity.id and CardEntity.id are local auto-generated Long primary keys.
- CardEntity has a unique index on (categoryId, name); the name column uses NOCASE collation.
- Existing portable backup plaintext payload is version 2. It exports local category/card IDs; restore remaps categories to new local IDs.
- The outer encrypted envelope is netcards-encrypted-backup, crypto format version 3, AES-256-GCM + PBKDF2-HMAC-SHA256. Do not conflate the crypto-envelope version with the plaintext backup schema version.
- Restore is already one Room transaction, but parser silently omits rows with missing/empty name/password and does not strictly validate status or duplicate source IDs.
- Text replace import is a separate path: it deletes AVAILABLE cards then inserts records without one encompassing transaction.

## 3. Room schema v2 proposal

### 3.1 Stable identities
Add stableId: String to both CategoryEntity and CardEntity. Values are canonical lowercase UUID strings generated with UUID.randomUUID() for all newly created records. Existing Long id primary keys and categoryId foreign key remain unchanged and continue to serve as device-local relational keys.

Add unique indices:
- categories(stableId)
- cards(stableId)

Do not replace Long IDs, change foreign-key behavior, or use usernames/passwords/category names as global identities.

### 3.2 Migration 1→2
- Increment Room database version from 1 to 2.
- Add stableId TEXT NOT NULL DEFAULT '' to categories and cards.
- In the migration transaction, enumerate every existing row by local ID and assign a newly generated UUID using Java/Kotlin UUID generation; never derive identity from card credentials or category names.
- Create unique indices after population.
- Verify row counts are unchanged, no stableId is blank, and all existing card→category foreign-key relationships remain intact.
- Add the migration explicitly to the Room builder. Do not add any destructive fallback.
- Enable Room schema export and commit generated v1/v2 schema artifacts. Configure KSP schema location in the existing Gradle build without changing unrelated dependency/toolchain versions.
- New entity instances generate a UUID in their Kotlin default constructor; Room column default metadata must match the migration's empty-string SQL default. All normal inserts must supply the generated stableId.

### 3.3 Migration safety
Migration executes as one SQLite/Room migration transaction. If UUID assignment or index creation fails, the migration must roll back; never continue with partially migrated tables. Tests must start from a real v1 schema fixture with representative categories/cards and compare all legacy fields before/after migration.

## 4. Portable backup payload v3
The encrypted envelope remains crypto format v3 because the encryption algorithms/parameters are unchanged. The decrypted JSON payload advances to backupVersion: 3.

Suggested shape:
- Root: app, backupVersion: 3, exportTimestamp, categories[], cards[].
- Category: stableId, name, colorArgb, sortOrder, createdAt.
- Card: stableId, categoryStableId, name, password, plan, status, issuedAt, createdAt.
- Do not export local Room Long IDs as identities. They may be omitted entirely from v3.

The card password remains inside the encrypted portable backup only. Never log decrypted JSON, password fields, passphrases, ciphertext, or tokens.

## 5. Strict validation before writes
Parse/decrypt and validate the entire payload before opening the database write transaction:
- Correct app identifier and supported backupVersion.
- Required arrays and required fields; reject missing, null, wrong-type, empty credential/name, malformed UUID, invalid timestamp, or unsupported status.
- Unique category stableIds and card stableIds within the payload.
- Every card categoryStableId must reference exactly one imported category.
- Enforce existing category/name uniqueness semantics (NOCASE) within each category before writing.
- Enforce a conservative maximum payload byte size and record counts to avoid memory exhaustion; limits must be constants with tests and clear UI errors.
- Do not invent stricter status/issuedAt rules than the current app's actual trash/restore behavior supports. Preserve status and issuedAt exactly after validating status is one of AVAILABLE, ISSUED, TRASH.

Any validation failure rejects the entire backup; no row may be silently skipped.

## 6. Restore semantics: MERGE-ONLY, UUID-idempotent
The v3 restore operation is an additive merge; it never clears, replaces, or downgrades existing local inventory.
- For each category UUID: insert if absent; if present, accept only an exact match of the exported category fields. Same UUID with different fields is a conflict and rejects the whole import.
- For each card UUID: insert if absent; if present, accept only an exact match of category UUID, name, password, plan, status, issuedAt, and createdAt. Exact matches are skipped as already present; any mismatch is a conflict and rejects the whole import.
- A different UUID that violates the existing unique (categoryId, name) constraint is a conflict; reject and roll back the complete import.
- Resolve local category IDs by stableId inside the transaction.
- Insert categories/cards and commit only after all conflicts are ruled out. No partial success.
- Re-importing the exact same v3 backup is idempotent: no duplicate rows and no state changes.
- Restoring an older backup over records changed since export may be rejected as a conflict. Do not silently overwrite newer local state. A separate destructive/replace recovery workflow, if ever needed, requires a separate explicit design and owner approval.

## 7. Legacy v2 import policy
- Continue supporting existing v2 plaintext payloads only after the existing explicit unencrypted-backup warning.
- v2 has no stable UUIDs. On first accepted import, generate new UUIDs for every imported category/card and import all records atomically.
- Compute and persist a SHA-256 fingerprint of the decrypted v2 payload in a new Room backup_import_receipts table in the same transaction as the import. Reject an exact replay of the same legacy payload.
- The receipt does not solve identity across different v2 exports of the same old database because v2 exports local IDs and timestamps but no immutable source identity. Warn clearly that a newly exported v2 snapshot may not be recognized as the same inventory; do not deduplicate by category name, username, or password.
- Keep the v2 importer isolated and read-only with respect to its source data. Do not silently reinterpret a malformed encrypted envelope as plaintext.

## 8. Text import replacement safety (separate but required Android data-integrity fix)
- Preserve the current text import/add/replace features.
- For replace mode, parse and preview the complete source first. If invalid lines exist, block destructive replacement until the owner explicitly confirms a documented partial-import policy; default must be reject-all.
- Execute deletion of AVAILABLE cards and insertion of all accepted replacement rows inside one Room @Transaction.
- On any failure, the previous AVAILABLE inventory remains unchanged.
- Preserve ISSUED/TRASH behavior exactly; do not widen deletion scope.
- This work must have independent rollback/fault-injection tests.

## 9. Required test gates
1. Room v1→v2 migration preserves all category/card values, local IDs, statuses, issuedAt, timestamps, and foreign keys; every row receives unique UUID.
2. Migration failure rolls back with original v1 DB intact.
3. Fresh database inserts receive valid distinct UUIDs.
4. v3 encrypted backup round-trip; wrong passphrase and tampered ciphertext reject.
5. Strict validation rejects malformed/missing rows, invalid UUID/status, duplicate UUID, duplicate NOCASE username, and dangling category reference before writes.
6. Restore v3 into empty DB restores all rows.
7. Restore identical v3 twice yields unchanged row counts and contents.
8. Same UUID with altered payload rejects and leaves DB unchanged.
9. Different UUID with existing unique category/name conflict rejects and leaves DB unchanged.
10. Legacy v2 valid import succeeds after warning; malformed v2 rejects atomically; exact v2 replay is rejected by receipt; legacy data fields/states remain intact.
11. Replace import failure injection rolls back deletion and all inserts; invalid rows default to reject-all.
12. UI cancel/success/failure clears passphrase and pasted backup text from Compose state as far as practical; no sensitive values in logs.

All tests are currently NOT IMPLEMENTED/NOT RUN unless a later exact-SHA execution record says otherwise.

## 10. Explicit non-goals
- No Android→D1 sync implementation in this change.
- No encryption-at-rest migration of the Room database in this change; that is a separate high-risk design because current card passwords are plaintext in Room.
- No change to customer fulfillment policy: customers receive cards through WhatsApp only (DEC-0008). Android remains local inventory administration, not customer delivery.
- No removal of legacy features, no main-branch changes, no PR merge, no deployment, and no real WhatsApp sends.

## 11. Team responsibilities
1. Architecture: approve identity, merge semantics, and compatibility contract.
2. Android: implement entities, migration, backup parser/writer, restore UI lifecycle, and atomic text import.
3. Backend: review stable UUID and future sync mapping only; no backend changes in this task.
4. WhatsApp: confirm no effect on customer channel; no sends.
5. Database: review DDL, Room schema artifacts, unique indices, transaction/rollback behavior.
6. Security: review UUID generation, encrypted backup boundary, plaintext export exposure, validation/resource limits, and secret/log handling.
7. QA: build fixtures and execute migration/restore/replay/fault-injection tests on exact SHA.
8. DevOps/independent review: verify build/test evidence, inspect diff, migration reversibility strategy, and confirm no prohibited CI was used.

## 12. Gate decision
This is a design proposal, not implementation approval evidence. Source changes may proceed on a new child branch from PR #2 only after the design is recorded and the implementation remains additive/non-destructive. Keep PRs Draft and unmerged until all required tests and independent review are complete.


## 13. Implementation progress — 2026-12-26
The first implementation slice has been written on Android branch android/room-v2-backup-v3:
- CategoryEntity and CardEntity now include canonical lowercase UUID stableId values generated for new instances; existing Long primary keys and the category foreign key remain intact.
- Room schema version is 2, with unique indices on both stableId columns.
- MIGRATION_1_2 adds the columns with SQL default '', assigns a random UUID to each existing row, verifies row counts and non-empty IDs, and checks foreign-key integrity.
- Fresh database seed categories explicitly receive UUIDs.
- Room schema export is enabled and KSP schema output is configured; generated schema artifacts are intentionally pending a real build.
- A Robolectric v1 fixture test was added for data/ID preservation and UUID assignment.

Android source commits:
- 796096b9e54d29c97e9968b1029066ded65c8094
- 7edf28c1aabe9caaeea213a43db0c15caf434a79
- 3119a1290a128d972207c4c2b8f109a7ed78dd17

Validation status: source diff reviewed; isolated Python/SQLite migration SQL reproduction completed with row preservation and no foreign-key violations. Android build, Room migration test, rollback injection, Robolectric, and schema generation are NOT RUN. This progress does not close the migration gate and does not change the overall design gate. Continue with backup payload v3/restore and atomic text import before opening the implementation PR.


## 14. Implementation status — 2026-12-26
The source implementation is now present on child branch android/room-v2-backup-v3, latest SHA 4873381f152e2f83cde728b93ab7458c2676d7b2, with Draft PR #3 targeting security/encrypted-portable-backups.
- Room schema v2: category/card stable UUIDs and unique indices; legacy backup receipt table/index; existing Long primary keys and FK preserved.
- Migration 1→2 assigns UUIDs to existing rows, checks row counts and FK integrity, and creates the receipt table. Fresh default categories receive UUIDs.
- Backup payload backupVersion 3 exports stable UUIDs and no Room-local IDs; encrypted envelope crypto version 3 remains unchanged.
- Strict v3/v2 validation, canonical UUID checks, allowed status checks, duplicate username/source identity checks, category-reference checks, timestamps and size/count limits are implemented.
- Restore v3 is merge-only and idempotent by UUID/content; conflicting same UUID or NOCASE username rejects the full Room transaction. Legacy v2 uses a same-transaction SHA-256 receipt for exact-payload replay only.
- Replace-mode text import now rejects invalid source rows and performs delete+insert in one Room transaction. Robolectric tests cover injected rollback and invalid-row rejection.
- DEC-0008 UI enforcement removes local customer dispense and History send/copy actions; administrative inventory/history/undo/export remain. Restore cancel clears JSON/passphrase state.

Tests written but NOT RUN: migration preservation/rollback; backup v3 export/replay/conflict/status; legacy v2 receipt replay; atomic replace import rollback and invalid-row gate. Room schema JSON has not been generated. Android build, Robolectric, UI tests, and independent security review remain pending. A limited Python/SQLite migration SQL reproduction passed its isolated preservation/FK checks only; it is not an Android/Room PASS. This implementation status does not close the design gate.


## 15. Independent review corrections and import completion — 2026-12-26
- Added the missing CategoryEntity unique stableId index declaration so Room entity schema matches MIGRATION_1_2 DDL.
- Added test source for category UUID uniqueness, dangling v3 category reference, and legacy v2 import failure rollback (category rows and receipt must roll back together).
- Replace-mode import also rejects empty/all-duplicate source to avoid clearing AVAILABLE stock from an empty file.
- CategoriesScreen document picker now routes selected files through TextFiles and the same validation/atomic import path; the earlier no-op callback is removed.
- Additional source tests remain NOT RUN. Android build, generated Room schema JSON, Robolectric and Compose UI tests remain NOT RUN. These corrections do not close the implementation gate.


## 16. Local verification runner — 2026-12-26
A Windows PowerShell helper was added at scripts/verify-room-v2-backup-v3.ps1. It verifies branch and clean worktree, records current HEAD SHA, runs testDebugUnitTest and assembleDebug, captures logs/summary, and copies generated Room schema JSON into test-results. The output directory is gitignored; app/schemas is intentionally not ignored. The helper itself has not been executed or PowerShell-validated here; it is not evidence of a test or build PASS.


## 17. Google Drive-compatible backup and restore file picker
- Settings export now offers a dedicated Save Document action using Android Storage Access Framework `CreateDocument("application/json")`; the user can select Google Drive from the system destination picker when the Drive document provider is available.
- Restore adds `OpenDocument` and can select the saved JSON file from Drive or local storage. Manual JSON paste remains supported, and the generic share chooser remains as a separate export option.
- Backup is encrypted before file write; no plaintext credentials are written to the document. `BackupDocumentIO` limits reads/writes to 14 MiB and strictly decodes UTF-8.
- This is not direct Drive API/OAuth or automatic background sync. Availability depends on the Google Drive app/account/provider and user selection. No Google Drive SDK or paid service added.
- Four unit test sources cover byte-preserving read/write, oversized read rejection, and empty write rejection. They are NOT RUN. Build and real-device Google Drive save→restore validation remain mandatory before status can be VERIFIED.
