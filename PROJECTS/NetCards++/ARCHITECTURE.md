# NetCards++ Architecture

## NC-ANDROID
- Repository: https://github.com/ashrafmageed-lab/NetCards
- مسؤول عن تطبيق Android المحلي وإدارة المخزون وRoom والعمل Offline والنسخ والاستعادة.
- مصدر الحقيقة للبيانات المحلية أثناء Offline.
- يرسل تغييرات المخزون إلى Backend عبر بروتوكول مزامنة موثق؛ فشل الاتصال لا يوقف الإدارة المحلية ولا يحذف العمليات المعلقة.

## NC-BACKEND
- Repository: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation
- مسؤول عن الطلبات وWhatsApp Webhooks والحجز والصرف والطوابير والإرسال الرسمي.
- مصدر الحقيقة لطلبات WhatsApp والحجز والصرف المركزي.
- يقبل مخزون Android في D1 بعد التحقق والتشفير وربط كل سجل بهوية كارت ثابتة؛ وصول البيانات وحده لا يعني اعتمادها للصرف.

## حدود المزامنة
- مالك المشروع أكد في 2026-12-26 أن مصدر كروت WhatsApp هو تطبيق Android عبر المزامنة إلى D1.
- يلزم UUID ثابت وفريد لكل كارت وفئة، مستقل عن مفاتيح Room المحلية auto-generated.
- يلزم بروتوكول versioned/idempotent مع revisions أو آلية مكافئة، ومزامنة تدريجية قابلة لإعادة المحاولة.
- يجب الفصل بين بيانات تعريف الكارت التي يملكها Android وبين حالة الحجز/الصرف المركزي التي يملكها Backend.
- لا يجوز للمزامنة العمياء إعادة كارت مصروف مركزيًا إلى AVAILABLE أو استبدال حالة أحدث ببيانات أقدم.
- يجب تشفير كلمة المرور عند استقبالها في Backend قبل تخزينها في D1، باستخدام AES-256-GCM وربط AAD بهوية الكارت؛ لا تخزين للنص الصريح أو تسجيله.
- لا يُعتمد الكارت مركزيًا إلا بعد نجاح التحقق من الفئة والهوية وعدم التكرار والتشفير وإمكانية فك التشفير ضمن اختبار آمن.
- يجب أن تبقى عمليات Room المحلية متاحة Offline، وأن تحفظ العمليات المعلقة حتى نجاح المزامنة.
- يجب أن تحافظ Room migrations والنسخ الاحتياطية القديمة على البيانات والهويات الجديدة دون destructive migration.

## الحالة الحالية وحدود الدليل
- القرار المعماري لمسار Android → Backend → D1 معتمد من المالك.
- بروتوكول المزامنة نفسه غير منفذ وغير مختبر.
- مراجعة Android main أظهرت Room version 1، مفاتيح Long محلية auto-generated، وfallbackToDestructiveMigration(dropAllTables=true)، وعدم وجود INTERNET permission في AndroidManifest؛ هذه موانع يجب معالجتها قبل تفعيل المزامنة.
- مراجعة Backend PR #7 أظهرت عدم وجود مسار إنتاجي لاستقبال/تشفير مخزون Android حتى الآن.
- هذه الوثيقة لا تثبت اكتمال التكامل أو جاهزية أي كارت للصرف.



### Android PR-chain clarification — 2026-12-26
- Android PR #1 and child PR #2 are Draft/open/unmerged. Their proposed branch chain removes the destructive migration fallback; main still contains it until approved merge.
- PR #2 adds authenticated encrypted portable backup format and atomic restore, but Room card passwords remain plain fields in the inspected entity and there are no stable cross-installation UUIDs. Backup encryption is not equivalent to database-at-rest encryption.
- Backup restore intentionally maps old category IDs to new local IDs and creates new card rows; this is valid for portable restore but confirms that local numeric IDs cannot serve as synchronization identity.
- No Internet permission exists on the proposed PR #2 branch yet.


### Fulfillment boundary — owner decision DEC-0008 (2026-12-26)
- Owner explicitly decided that all customer card fulfillment occurs through WhatsApp; Android is not a customer-issuance channel, online or offline.
- Android may continue local/offline inventory administration and retain pending administrative changes for later sync, but it must not create a customer delivery, reserve a card for a customer, or mark a card issued through an offline/local dispense action.
- Backend/D1 is the sole authority for WhatsApp order, reservation, issuance, delivery timestamp, and customer delivery archive.
- Remove the previously proposed LOCAL_ANDROID vs CENTRAL_WHATSAPP dual-fulfillment pool model; it is no longer the intended architecture. Local inventory administration is distinct from customer fulfillment.
- Before implementation, audit existing Android dispense/undo/restore UI and DAO call chains. Any disabling/removal or conversion of customer-facing local dispense behavior must be planned with compatibility and owner approval; do not silently delete legacy features.
- This removes the cross-writer offline-issuance race only if every Backend/D1 reservation/issuance path is atomic and Android cannot issue locally. Tests must prove that invariant.


### Customer delivery and payment archive — planned
- Each confirmed WhatsApp issuance must create one immutable delivery record linked to customer, order, card UUID, category, delivered_at, and amount; D1 owns the canonical record.
- Android presents the administrative archive, payment ledger, weekly debt filters, and reminder status. Local administrative payment edits may be queued offline but remain pending until D1 ACK.
- Automated reminders after 72 hours must re-check balance and payment state before enqueue and before provider send. If the Android payment state may be stale or an offline payment update cannot be ruled out, pause automatic reminder and surface it for review rather than risk a false reminder.
- Detailed feature contract: `FEATURE_SPECS/CUSTOMER_DELIVERY_PAYMENT_ARCHIVE_AND_REMINDERS.md`.


## Phase 1 — observed implementation/data-flow trace (2026-12-26)
**Review type:** READ-ONLY source inspection. This section records implementation reality; it does not replace or weaken the approved target architecture above.

### Exact application snapshots
- Android candidate: `ashrafmageed-lab/NetCards`, branch `android/room-v2-backup-v3`, commit `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Backend candidate: `ashrafmageed-lab/netcards-whatsapp-automation`, branch `feat/backend-reconcile-gravity-2026-12-26`, commit `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Neither candidate is merged. No deployed Worker/D1 or Meta environment was inspected.

### Android local inventory path
`HomeScreen/CategoriesScreen/HistoryScreen → ViewModel → CardsRepository → CardsDao → Room`.
- Category/card CRUD, text/file import, inventory views, history, trash/restore, and backup are local Room operations; no network/sync/outbox source file exists in the PR #3 tree.
- `AndroidManifest.xml` has no INTERNET permission (line 7 contains only VIBRATE).
- `CardEntity.password` is a plaintext String field (`Entities.kt:54`). Add/import paths create `CardEntity(password=...)` directly. Portable backup serializes the password into JSON then encrypts the backup envelope with PBKDF2/AES-256-GCM; this does not encrypt the Room database at rest.
- PR #3 adds UUID stable IDs and Room v1→v2 migration. V3 backup preserves stable IDs and performs merge-only restore. Legacy V2 backup import creates new entities with newly generated UUIDs; restoring the same legacy backup on different devices therefore does not preserve cross-device card identity.
- The UI's HomeViewModel dispense methods show a WhatsApp-only warning, but DAO/repository dispense and undo methods remain. HistoryScreen still exposes Undo for ISSUED cards; DAO undo sets status back to AVAILABLE. This is a local legacy correction path whose meaning must be constrained before synchronization.

### Backend webhook/conversation path
`POST /webhooks/whatsapp → raw-body signature check → normalizeWebhookEvents → claimWebhookEvent → commitConversationEvent → D1 session + CUSTOMER_TEXT outbox`.
- Current normalizer iterates entries, changes, messages, and statuses; event identity is based on individual provider message/status identifiers.
- New events are claimed as PROCESSING with token/lease. Expired token-owned PROCESSING rows can be reclaimed by compare-and-set. Conversation writes use token/session-revision guards and one D1 batch for customer/session/event completion/reply-outbox/audit.
- Customer state machine: START → SELECT_CATEGORY → PAYMENT_METHOD → CONFIRM. The CONFIRM response explicitly says no card was issued and no payment was confirmed. This path does not call `reserveCard` or `confirmOrder`.
- FAILED and legacy RECEIVED events are quarantined and acknowledged; no admin recovery route is exposed in the reviewed Worker entrypoint.

### Backend reservation/issuance path (admin-only)
`POST /api/admin/orders/reserve → reserveCard → POST /api/admin/orders/confirm → confirmOrder`.
- Both routes require the ADMIN bearer secret. They are not called by the customer conversation path.
- Reservation uses conditional AVAILABLE→RESERVED update and an idempotency key; selection is oldest by created_at/id and only filters category, not plan.
- Confirmation changes card/order to ISSUED and atomically queues CUSTOMER_TEXT and CUSTOMER_IMAGE rows with audit/session updates. The payment method is stored as a customer claim, not settlement evidence.

### Outbound/provider path
- `outbound.js` contains lease-bound claims, attempt ledger, bounded retries, dead-letter metadata, and UNKNOWN/uncertain quarantine logic.
- `outbound_dispatcher.js`, `whatsapp_cloud_api.js`, `card_cipher.js`, and `card_delivery.js` are not imported by the Worker entrypoint. `index.js` exports fetch only; there is no scheduled handler or Queue consumer. `wrangler.toml.example` configures D1 only and no Cron/Queue trigger.
- Therefore the queued conversation replies and order messages have no demonstrated automatic provider-send path in this repository snapshot.
- The 24-hour service-window/template helper and sendTemplate client method exist, but the dispatcher uses only sendText/sendImage and does not resolve the policy/template.
- CUSTOMER_IMAGE is enqueued, but no runtime media ID/link resolver is wired. Admin composer exists but no admin recipient/queue contract is wired; it includes plaintext card credentials if invoked.

### Delivery-status path
`status webhook → normalizeDeliveryStatus → applyDeliveryStatus`.
- `applyDeliveryStatus` updates only `outbound_messages.status/last_error/updated_at`. It does not update `orders.status`, `cards.status`, or persist provider `delivered_at`. The initial orders schema has no delivered_at field or immutable delivery archive table. This falls short of the approved delivery-archive target.

### Cross-system integration boundary
- Android uses local Long primary keys plus stable UUID fields; Backend uses TEXT IDs. A mapping contract is not implemented.
- Android card password is plaintext in Room; Backend cards require password_ciphertext. No Android→D1 endpoint, authentication contract, encryption-on-ingest path, revision/outbox, tombstone, conflict policy, or server acceptance acknowledgement exists.
- Local card status values AVAILABLE/ISSUED/TRASH differ from Backend lifecycle AVAILABLE/RESERVED/ISSUED/DELIVERY_PENDING/DELIVERED/DELIVERY_FAILED/TRASH. No state mapping or ownership enforcement is implemented.
- A restored V3 Android backup can preserve ISSUED status; History Undo can locally set that record to AVAILABLE. Such local status must never reopen a centrally reserved/issued card when sync is designed.

### Security configuration observation
- Worker webhook code bypasses HMAC verification whenever `ALLOW_UNSIGNED_WEBHOOKS === 'true'`.
- `runtime_config.js` contains a non-development prohibition, but it is not imported or invoked by `index.js`. Actual deployed environment variables are UNKNOWN; this is a source-level fail-open configuration path, not proof that production currently accepts unsigned webhooks.

### Phase 1 disposition
- Android local CRUD/backup flow: SOURCE-TRACED.
- Backend webhook/session/outbox flow: SOURCE-TRACED.
- Customer self-service order/issuance: INCOMPLETE / BLOCKED.
- Provider dispatch and image/template delivery: NOT WIRED / BLOCKED.
- Android→D1 synchronization: NOT IMPLEMENTED / BLOCKED.
- Delivery archive/status reconciliation: INCOMPLETE.
- Payment settlement policy: OWNER DECISION REQUIRED.
- Runtime/deployed behavior: NOT VERIFIED; no tests or live resources were used.


### Phase 1 — field ownership and state matrix (source-traced; protocol not implemented)
| Entity/field | Current local/source owner | Current central owner | Sync disposition |
|---|---|---|---|
| Category stable identity | Android `CategoryEntity.stableId` UUID | D1 `categories.id` TEXT | Mapping/acceptance contract absent |
| Category name/color/order | Android Room | D1 category row | Android source; server validation and category active policy need contract |
| Card stable identity | Android `CardEntity.stableId` UUID | D1 `cards.id` TEXT | Mapping absent; legacy V2 backup restore generates new UUIDs |
| Card username/password/plan | Android Room/import | D1 card row (password_ciphertext) | Android source for content; server must encrypt before persistence |
| Local inventory status | Android Room AVAILABLE/ISSUED/TRASH | Not authoritative for central delivery | Must not overwrite backend reservation/issuance/delivery |
| Central card lifecycle | Not represented as authoritative in Android | Backend/D1 AVAILABLE/RESERVED/ISSUED/DELIVERY_PENDING/DELIVERED/DELIVERY_FAILED | Backend-only authority |
| Customer/session/order/payment claim | Not owned by Android | Backend/D1 | Backend-only |
| Provider message ID/status/attempts | Not owned by Android | Backend/D1 outbound rows | Backend-only |
| Customer delivery timestamp/archive | Not currently implemented as canonical row | Intended Backend/D1 owner | Schema/transition contract missing |

No synchronization or field conflict policy is implemented. This matrix is a design boundary for later protocol work, not authorization to implement it.


### Phase 1 — Android manual export/share boundary
- `CategoriesScreen.kt:165-166` exports all cards in a category (`availableOnly=false`) and passes the credential text to `WhatsAppShareHelper.shareViaChooser`.
- `CategoriesScreen.kt:305-306` also shares available-card export text before a purge operation.
- `WhatsAppShareHelper.kt:33-56` can explicitly target WhatsApp/WhatsApp Business and falls back to Android ACTION_SEND chooser.
- The UI labels export as inventory administration, but the share surface can transmit credentials manually outside Backend/D1, without a central order/delivery record. This is a potential DEC-0008 bypass, not an automatic send.
- Preserve the existing export/share capability pending owner policy; define an administrative-only export boundary and prevent it from becoming a customer fulfillment channel before sync or release.

## Android local credential encryption boundary — APR-0011
- Android Room v3 stores the card password column as BLOB ciphertext. AES-256-GCM uses a non-exportable Android Keystore key scoped to this app installation, a fresh 12-byte nonce, a 128-bit authentication tag, and the card stable UUID as AAD.
- The ciphertext envelope is versioned and carries the stable UUID used for AAD. The app-facing CardEntity password accessor checks that the decrypted envelope UUID equals the row stableId; moving ciphertext between cards is rejected.
- The Room TypeConverter is scoped to the password field. Existing repository, DAO, import and BackupManager flows continue to work with plaintext values only in process memory; Room writes encrypted bytes.
- Migration 2→3 rebuilds only cards, preserving local IDs, stable UUIDs, category foreign keys, names, plans, statuses, timestamps and indexes. Existing v1 databases follow 1→2→3. Migration failure is intended to roll back transactionally.
- SQLite secure_delete is enabled before the old plaintext table is dropped; after migration, the first-open callback truncates WAL and runs VACUUM once. This reduces ordinary SQLite remnants but is not a guarantee of forensic erasure on flash storage.
- Portable backup remains separately encrypted with the user-supplied passphrase (BackupCrypto v3). A backup imported on another installation is decrypted in memory and re-encrypted with that installation's Keystore key. Android system backup is disabled; the Keystore key is not part of the portable backup.
- Key-loss recovery depends on an owner-held encrypted portable backup and its passphrase. Key rotation/escrow and automated recovery are not implemented. Do not sync these credentials to D1 until the Android migration/backup gate and the Backend ciphertext/key-lineage gate are verified.
- Implementation source: Android commit 2a92f2b3c308d004fb870ae22780681fe532324a. Status CODED / VERIFICATION PENDING; tests/build/schema/device checks NOT RUN.

## TASK-0038 — Android ↔ Backend inventory sync compatibility audit (2026-12-27; source review only)

### Confirmed Android source shape
- Room database is version 3. CategoryEntity and CardEntity each have a unique, lowercase UUID stableId; local Room primary/foreign keys remain Long (categories.id, cards.id, cards.categoryId).
- Category fields: name, colorArgb, sortOrder, createdAt, stableId.
- Card fields: categoryId, name, password accessor, plan, status, issuedAt, createdAt, stableId. Local statuses are AVAILABLE, ISSUED, TRASH.
- Room stores password as encrypted BLOB using an Android Keystore per-install key and stable card UUID AAD. The app-facing accessor returns plaintext only in process memory after successful decrypt.

### Confirmed Backend source shape
- D1 schema uses TEXT IDs for categories.id and cards.id; card fields include category_id, username, password_ciphertext, plan, status, order_id, timestamps. Backend status domain additionally includes reservation and delivery lifecycle states.
- Backend password ciphertext is a separate AES-256-GCM envelope (v1:keyId:iv:ciphertext) using a server-managed key ring and AAD netcards:card-password:<cardId>. It is not compatible with Android's Room Keystore BLOB envelope.
- The reviewed Backend schema and route source do not establish a device enrollment/credential model or an Android inventory-ingest endpoint. Existing admin Bearer secret is not a safe device credential to embed in an Android APK.

### Safety conclusion — no sync endpoint or Android uploader implemented
A direct copy of Room password BLOB into D1 would be undecryptable by Backend. Copying local status into Backend would also be unsafe: Android ISSUED/TRASH are local administrative states, while Backend owns RESERVED, ISSUED, and delivery states for WhatsApp. No blind status overwrite is permitted.

### Candidate contract for design review (NOT YET APPROVED / NOT IMPLEMENTED)
1. Stable identity: send Android category/card stableId as Backend TEXT id; never send Room Long IDs as cross-system identity.
2. Category metadata: Android may propose category name/color/sort order; Backend must retain its own lifecycle/active ownership and must not overwrite an established category on an ambiguous collision.
3. Card metadata: Android may propose username (name), plan, and stable identity. Only locally AVAILABLE cards with no local issue timestamp may be eligible for initial ingest; local ISSUED and TRASH rows must not be silently reactivated or interpreted as Backend delivery state.
4. Credentials: Android must decrypt its local Room envelope only in memory. Over authenticated TLS, the ingest service may receive the credential transiently, encrypt it immediately with existing Backend encryptCardPassword bound to the stable card ID, and persist only Backend ciphertext. Request bodies, logs, traces, error reports and audit details must never contain plaintext credentials. A client-side public-key envelope is an alternative if later selected and reviewed.
5. Backend ownership: after ingest, Backend alone owns reservation/order/issue/delivery fields and transitions. Android sync acknowledgements must not set or reverse those fields.
6. Idempotency/conflicts: upsert by stable UUID only; exact replay is a no-op; same UUID with changed category/username/plan is a conflict requiring explicit reconciliation; duplicate username within a category remains rejected by the existing NOCASE uniqueness rule. Never generate a replacement UUID during retry.
7. Tombstones: Android deletion must become an explicit sync tombstone request, not physical deletion or a status overwrite; Backend must refuse deletion for any card linked to an order/reservation/audit trail. No tombstone API exists yet.
8. Authorization: before implementation, define one-time device enrollment, revocable per-device credentials, rotation/revocation, least privilege, replay protection, and rate limits. Do not reuse ADMIN_API_SECRET in the mobile client.
9. Batch atomicity: define bounded batch size, per-record results, idempotency key, and all-or-nothing vs partial-accept semantics before coding. Acknowledgement must identify exact stable IDs accepted by Backend.
10. Offline: Android remains authoritative for local work while offline; pending changes require a durable local outbox and retry-safe server acknowledgement. Backend never becomes a replacement for the local database.

### Explicit blockers before implementation
- Owner/security decision on device enrollment and revocable device authentication.
- Approved sync field-ownership matrix, especially category edits, deletion/tombstones, and cards already present in Backend.
- Approved credential transport/encryption boundary and key-rotation behavior.
- Testable non-production Backend environment and authorization for integration tests (currently not authorized).
- Release gate for Android migration/backup verification remains open.

Status: AUDIT COMPLETE / CONTRACT PROPOSAL ONLY / IMPLEMENTATION BLOCKED. No source changes in Android or Backend and no tests/build/CI/D1/device actions were performed.

### TASK-0038 correction — existing read-only inventory route
- Further inspection of Backend index.js confirms authenticated GET /api/admin/categories and GET /api/admin/inventory routes exist. GET /api/admin/inventory returns aggregate category counts only; it is not a card-row export or inventory-ingest/sync endpoint. No POST/PUT inventory/card ingest route was found in the inspected router.

## TASK-0039 — WhatsApp image and admin-notification delivery audit (2026-12-27; source review only)
- Backend has image payload construction in whatsapp_cloud_api.js and CUSTOMER_IMAGE support in buildProviderInput/dispatchOutboundMessage. These are low-level send primitives, not a complete image-delivery pipeline.
- enqueueOutboundMessages creates CUSTOMER_TEXT and CUSTOMER_IMAGE rows for an issued order, but listDueOutboundTextMessageIds explicitly filters kind=CUSTOMER_TEXT. The scheduled dispatcher therefore does not select CUSTOMER_IMAGE.
- runScheduledOutbound composes card text only for order-linked messages; it has no CUSTOMER_IMAGE asset resolver and does not provide the required media id or HTTPS link to buildProviderInput.
- No owner-approved card image asset, Meta media ID lifecycle, public media URL, or upload/refresh process is configured in the reviewed source. Do not invent a URL or assume a permanent media ID.
- composeAdminNotificationContent and ADMIN_NOTIFICATION formatting exist, but enqueueOutboundMessages does not enqueue ADMIN_NOTIFICATION. No approved recipient configuration or delivery policy was established.
- Safe completion requires an owner-approved image asset and hosting/upload lifecycle; explicit image-after-text ordering; retry/UNKNOWN policy and idempotent status tracking; and a separately approved admin recipient/configuration. Keep real sends disabled.
- Status: SOURCE PRIMITIVES EXIST / END-TO-END DELIVERY INCOMPLETE. No outbound send, media upload, Cron activation, or tests were performed.

## TASK-0040 — Al-Bahri approved flow versus current Backend source (2026-12-27)
- The owner-approved feature specification BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md is authoritative: one category named المبنى البحري; customer then selects canonical plan 5 GB or 10 GB; then selects payment method; Backend selects one AVAILABLE card only from that exact category+plan using uniform cryptographically secure random selection.
- Randomness applies only to choosing an existing stock row. Never generate, rewrite, hash, or alter a card password to make it random. Do not use FIFO, Math.random, ORDER BY RANDOM(), or biased modulo sampling.
- Current Android CardEntity already contains plan:String and the Room stable UUID. The feature spec explicitly blocks Android plan-specific changes until the Android backup/restore exact-SHA, Room schema, and physical-device SAF/Drive verification gate closes.
- Current Backend conversation exposes category selection then payment method; it has no SELECT_PLAN state. Current auto-issue SQL filters category_id and AVAILABLE but not cards.plan, and uses FIFO created_at/id ordering. The standalone reserveCard path has the same category-only FIFO behavior.
- Backend cards has plan, but orders does not currently preserve a plan field in the reviewed schema. Plan-aware idempotency, order/audit lineage, bounded unbiased CSPRNG selection, atomic claim collision retry and exact plan isolation are not implemented.
- The four Android default floor categories are existing seed data and must not be deleted or silently reinterpreted as the approved new parent category. The approved new flow uses one category المبنى البحري and a plan field, not separate 5GB/10GB categories.
- DEC-0009 / APR-0014 now resolves the payment-method declaration: one of the allowed methods triggers automatic reservation/issuance without admin approval; it remains only a customer declaration and is not settlement evidence.
- Implementation remains blocked by the feature specification's Android backup/restore gate and the separate secure inventory-sync prerequisites. PLAN-001..PLAN-015 remain acceptance requirements, not canonical Test IDs.

 
## TASK-0041 — Android exact-SHA verification helper integrity repair (2026-12-27; source-only)
- Audited scripts/verify-room-v2-backup-v3.ps1 on Android branch android/room-v2-backup-v3.
- Confirmed the file contained a second appended copy of the script after the first exit 0. The duplicate body hard-coded stale SHA fefbd9ed6913ec48a5f3bffc7a660ffe1f173d13, bypassing the mandatory ExpectedCommitSha parameter on that duplicate copy and making the file structurally invalid.
- Removed the duplicate appended body. The helper now has one CmdletBinding/param block and accepts only the caller-supplied exact 40-character SHA.
- Found the EvidenceRoot containment guard built its prefix with a doubled literal backslash, which could fail to recognize a repository-local subdirectory. Replaced it with Path.DirectorySeparatorChar/AltDirectorySeparatorChar normalization and a single-separator canonical root prefix; also normalized the default LOCALAPPDATA subpath.
- The helper still runs KSP schema generation, Android JVM/Robolectric tests, and assembleDebug when invoked. It was NOT invoked; tests/build/PowerShell remain unauthorized.
- Source-level structural inspection only. No PowerShell parser/runtime check was performed.

 
## TASK-0042 — Room schema evidence status reporting correction (2026-12-27; source-only)
- Continued review of the Android exact-SHA helper after TASK-0041.
- Found that it reported Room schema JSON as GENERATED whenever any JSON file existed under app/schemas, even if the preceding KSP schema task failed. This could misrepresent stale pre-existing schema files as freshly generated.
- Updated the helper to report KSP SUCCEEDED only when the KSP task exits 0; if KSP fails, copied schema files are explicitly labelled UNVERIFIED. Missing files/directories are also reported without implying success.
- No KSP, PowerShell, tests, build, or device checks were run. Source review only.

