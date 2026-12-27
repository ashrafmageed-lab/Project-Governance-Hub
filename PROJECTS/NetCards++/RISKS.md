# NetCards++ Risk Register



## Evidence freshness and current source pins — 2026-12-27
- Current Android PR #3 source head: `f384d7310b3f9ad43eb4f8cba21e1262532899a0` (live-verified 2026-12-27).
- Current Backend PR #7 source head: `1348d80479b7d62ef1014f73d7bce9a58bff6e60` (live-verified 2026-12-27).
- Several older findings below cite earlier source SHAs. Those references are historical evidence, not proof that the finding was rechecked against the current head. The APR-0012 execution record identifies the two latest source corrections; every other finding remains open until re-reviewed or supported by a current exact-SHA observation.
- All code mitigations remain CODED / VERIFICATION PENDING unless an explicit test/device artifact is recorded. No tests/build/CI/device/runtime checks were run under APR-0012.

## Canonical ID cleanup and legacy aliases — 2026-12-27
The following duplicate historical headings were consolidated without deleting their evidence. Use the canonical ID on the right for new references:
| Legacy / duplicate label | Canonical record | Treatment |
|---|---|---|
| Second historical occurrence of RISK-0026 (Android↔D1 sync) | RISK-0042 | Renumbered to preserve uniqueness; sync risk remains open. |
| Second historical occurrence of RISK-0027 (Offline issuance conflict) | RISK-0043 | Renumbered; DEC-0008 remains the governing decision. |
| Second historical occurrence of RISK-0028 (stale payment reminder) | RISK-0044 | Renumbered; reminder freshness risk remains open. |
| RISK-0030 | RISK-0021 | Same SQLite single-connection/D1 concurrency limitation; additional evidence moved under RISK-0021. |
| RISK-0040 and RISK-BE-PAYMENT-SETTLEMENT-0001 | RISK-0033 | Same unresolved payment-settlement policy; evidence consolidated under RISK-0033. |
| Follow-up headings for RISK-0007 and RISK-0022 | Their parent records | Moved under the original risk as dated mitigation subsections. |
| Second RISK-TESTPACK-0002 | First RISK-TESTPACK-0002 | Merged as a mitigation update; source-level fix is not runtime-verified. |

## RISK-0001 — Room card passwords at rest
- Component: NC-ANDROID
- Status: CODED / VERIFICATION PENDING — APR-0011 added Room v3 AES-256-GCM encryption source; migration, schema, device and recovery evidence remain NOT RUN.
- الوصف: لم يثبت تشفير كلمات مرور الكروت داخل Room.
- المعالجة: تصميم تشفير وترحيل آمن مع الحفاظ على البيانات واختبار الاستعادة.

## RISK-0002 — Stuck webhook PROCESSING
- Component: NC-BACKEND
- Status: OPEN (reported)
- الوصف: قد يبقى الحدث PROCESSING بعد توقف العامل. يلزم lease/ownership آمن يمنع تداخل العمال.

## RISK-0003 — Ambiguous WhatsApp send
- Component: NC-BACKEND
- Status: MITIGATING (code reported; unverified)
- الوصف: قد تقبل Meta الرسالة ثم تضيع الاستجابة؛ إعادة الإرسال قد تكرر تسليم بيانات الكارت.
- المعالجة: UNKNOWN/quarantine وتسوية إدارية واختبارات lost response.

## RISK-0004 — Outbound dispatcher trigger
- Component: NC-BACKEND
- Status: OPEN (reported)
- الوصف: لم يثبت وجود trigger تلقائي موثوق للطابور.

## RISK-0005 — Test evidence gap
- Components: سجلات Android وBackend منفصلة
- Status: OPEN
- الوصف: لا توجد نتائج اختبار ناجحة مثبتة في السجل الحالي.

## RISK-0006 — Historical claims not revalidated
- Component: Governance
- Status: OPEN
- الوصف: بيانات التنفيذ السابقة منقولة من ملخص محادثة وتحتاج مراجعة GitHub.

## RISK-0007 — Destructive Room migration fallback
- Component: NC-ANDROID
- Status: MITIGATED IN SOURCE / VERIFICATION PENDING — the active Android PR chain removes destructive fallback and supplies forward migrations; Room/KSP/build/migration evidence remains NOT RUN.
- Evidence: `CardsDatabase.kt` at Android main commit `1a73065e1c480bf416fd1041f95e023f4c814473`; Room version 1, `exportSchema=false`, and `fallbackToDestructiveMigration(dropAllTables = true)`.
- Impact: an unsupported schema upgrade can drop user tables and card inventory.
- Required action: review migration policy and introduce non-destructive migration coverage before any schema upgrade; preserve old database fixtures and prove restore. No code change made in this inventory step.


### Android PR #1/#2 mitigation review (2026-12-26)

- PR #1 and its child PR #2 remove `fallbackToDestructiveMigration(dropAllTables=true)` from the proposed Android branch chain. This is a CODE CHANGE IN OPEN DRAFT PRs, not merged or runtime-verified; the main branch still contains the fallback.
- Room remains version 1 with `exportSchema=false`; adding sync UUID/outbox fields will require an explicit forward migration and tested upgrade/restore fixtures.
- Status: PARTIALLY MITIGATED IN PROPOSED CODE; not closed until approved integration and migration tests.

## RISK-0008 — Backup encryption path not verified end-to-end
- Component: NC-ANDROID
- Status: CODED / VERIFICATION PENDING — encrypted portable backup v3 source and restore path are present on Android PR #3; exact-SHA/device roundtrip remains NOT RUN.
- Evidence: `BackupManager.createBackupJson` serializes card password fields into JSON. This does not alone prove the final exported file is plaintext because a caller-side encryption layer may exist.
- Required action: trace the complete backup/export/import path and test encryption, tamper detection, compatibility, and restore. Never use real card data in tests.

## RISK-0009 — Test execution is not currently reproducible in the available runner
- Components: NC-ANDROID / NC-BACKEND
- Status: OPEN.
- Evidence: current Android tree has wrapper properties but no wrapper scripts/JAR and no `.github/workflows/` paths; current execution container has no Gradle installation and cannot resolve GitHub network access. Owner previously reported exhausted GitHub Actions credits.
- Required action: select and verify a no-cost execution environment before treating any test result as PASS. Keep environment blockage separate from code failure.

## RISK-0010 — Prohibited GitHub Actions workflow reintroduced
- Component: NC-BACKEND / Governance.
- Status: RESOLVED ON PR #6 BRANCH — owner-approved deletion verified 2026-12-26.
- Evidence: Backend PR #6 adds .github/workflows/backend-ci.yml with automatic pull_request and push triggers.
- Impact: violates the owner-approved prohibition and may consume unavailable GitHub Actions quota; PR check status cannot be used as test evidence.
- Required action: remove the workflow file from the PR branch. Do not run, inspect, or retry GitHub Actions.

## RISK-0011 — WhatsApp conversation replies are not delivered
- Component: NC-BACKEND.
- Status: OPEN — confirmed by PR #6 diff review.
- Evidence: processConversation returns replyPreview; processSingleWebhookEvent records the conversation result but does not enqueue a customer reply or send it through the official Cloud API client.
- Impact: customers cannot complete the intended self-service flow even though confirmation logic can reserve/issue a card.
- Required action: enqueue reply messages idempotently with the inbound event and deliver only outside database transactions; test each conversation state through worker.fetch().

## RISK-0012 — Scheduled outbound Dispatcher is source-wired but not activated
- Component: NC-BACKEND.
- Status: PARTIALLY MITIGATED IN SOURCE / NOT ACTIVATED / VERIFICATION PENDING.
- Evidence at Backend PR #7 HEAD `f912114e925d4f7f792f8a948bb5c1b4e7c3b43a`: Worker now has a `scheduled()` handler; it selects a bounded batch of due CUSTOMER_TEXT rows, applies the lease-bound dispatcher, and limits candidates to customers still inside the 24-hour service window. Wrangler example explicitly keeps the cron commented and both `OUTBOUND_DISPATCH_ENABLED` and `WHATSAPP_SEND_ENABLED` false.
- Impact: without an approved Cron Trigger and explicit enablement, queued rows remain pending. CUSTOMER_IMAGE is not dispatched.
- Required action: after separate owner approval, configure staging-only Cron and flags; test bounded scheduling, lease contention, retries, and shutdown. Do not enable real sends or production scheduling without owner approval.

## RISK-0013 — Backend test result is not attributable to PR #6 head
- Component: NC-BACKEND / QA.
- Status: OPEN — evidence mismatch.
- Evidence: supplied Windows run reports 76/77 pass and a META_4 retryability assertion failure with EXIT_CODE=1, but output does not identify exact commit SHA. PR #6 body claims 77/77 without a verified exact-SHA artifact.
- Impact: merge decisions could rely on stale or unrelated test output.
- Required action: record full SHA, environment, command, timestamp, exit code, and complete output for each run; rerun on exact PR head using an approved non-GitHub-Actions environment.

## RISK-0014 — Continuation prompt is stale and conflicts with project boundaries
- Component: Governance / NC-ANDROID / NC-BACKEND.
- Status: OPEN — confirmed in PR #6 diff.
- Evidence: CONTINUATION_PROMPT_AR.md still describes schema version 3 and 57 tests, calls Android repository read-only, and proposes an Android L7 copy inside Backend.
- Impact: future agents may work from false status or create a duplicate Android implementation, violating the project constitution.
- Required action: replace with a prompt grounded in live repository state and canonical governance documents; Android work must remain in the original Android repository.

## RISK-0015 — Backend PR #6 diverges from existing PR/integration chain
- Component: NC-BACKEND / Governance.
- Status: OPEN — confirmed by GitHub compare.
- Evidence: PR #6 head b9882904c3f20b99f4406e237c186186d880e720 is 4 commits ahead of master, 45 commits behind the PR #3 branch tip, and 8 commits behind integration/reconcile-pr1-pr2-pr3-2026-12-26; the integration branch itself is 8 commits ahead of master. Shared modified files include index.js, outbound.js, outbound_dispatcher.js, whatsapp_cloud_api.js, and tests.
- Impact: direct merge can overwrite or duplicate webhook/idempotency/UNKNOWN/lease fixes and create competing implementations, violating the linear branch-chain protocol.
- Required action: choose one canonical integration head, reconcile PR #6 changes onto that head with a reviewed diff, and preserve existing UNKNOWN/lease behavior. Do not rebase, force-push, close, delete, or merge branches without owner approval.

## RISK-0016 — Webhook PROCESSING duplicate can repeat side effects
- Component: NC-BACKEND.
- Status: OPEN — confirmed by PR #6 diff inspection; P0.
- Evidence: in processSingleWebhookEvent, after INSERT OR IGNORE reports an existing event, the code reads its status and updates only FAILED to PROCESSING. An existing PROCESSING event is not rejected and there is no atomic compare-and-set claim/lease proving ownership before processConversation and its side effects execute.
- Impact: two concurrent deliveries of the same providerEventId can both process the event and may duplicate order/session/outbound side effects.
- Required action: preserve the atomic claim/CAS/lease logic from the existing PR #1→#2→#3 chain; add worker.fetch() concurrency and worker-crash/reclaim tests proving one processor only. This is a P0 merge blocker.

## RISK-0017 — Loss of high-value Gravity-generated integration work
- Component: NC-BACKEND / Governance.
- Status: OPEN — preservation control required.
- Evidence: owner states `integration/reconcile-pr1-pr2-pr3-2026-12-26` was produced using a full month of Gravity quota. Live comparison shows it is 8 commits ahead of master with 20 changed paths, including integration/production-path tests; it diverges from PR #3 and therefore requires review before becoming canonical.
- Impact: deleting, overwriting, or casually replacing the branch would waste substantial engineering work and may lose unique fixes/tests.
- Required action: preserve the branch and its history intact; record its current SHA; audit commits and diffs; retain all original commits; cherry-pick/reapply only reviewed compatible changes to a canonical linear chain. No deletion, force push, rebase, or merge without owner approval.

## RISK-0018 — Conflicting schema version 4 migrations across Gravity and PR #6
- Component: NC-BACKEND / DB / Governance.
- Status: OPEN — confirmed by live file inspection.
- Evidence: Gravity branch contains `0004_ambiguous_delivery_quarantine.sql` adding `delivery_uncertain` and `retryable`; PR #6 contains a different `0004_outbound_retry_backoff.sql` adding `next_attempt_at`, `max_attempts`, and `dead_lettered_at`. Both set schema_version to 4.
- Impact: direct integration can create duplicate migration numbering or omit required columns, and migration history can become inconsistent.
- Required action: inspect applied migration history for every environment; preserve applied migration files; create one reviewed forward-only migration sequence that includes both feature sets without destructive changes. No source merge before this is resolved.

## RISK-0019 — Gravity webhook normalizer drops additional events in batched payloads
- Component: NC-BACKEND / WhatsApp API.
- Status: OPEN — confirmed by source inspection.
- Evidence: Gravity branch `normalizeWebhookEvent` reads only the first entry, first change, and first message/status. The branch has no loop over all messages/statuses.
- Impact: Meta batched webhooks can contain multiple messages or delivery statuses; processing only the first can silently miss later events.
- Required action: reconcile a multi-event normalizer, persist/process every event independently with stable provider event IDs, and add tests for multi-entry/multi-message/status batches and partial failure.

## RISK-0020 — Webhook PROCESSING rows can remain stuck after worker interruption
- Component: NC-BACKEND / DB / Reliability.
- Status: OPEN — confirmed by source inspection of Gravity branch.
- Evidence: webhook insert uses unique provider_event_id and INSERT OR IGNORE, which blocks duplicate inserts; existing PROCESSING rows are acknowledged as in progress. No claim lease, owner token, expiry, or recovery path is present.
- Impact: a crash after the claim but before completion can permanently quarantine the event and prevent the customer workflow from progressing. Do not weaken the unique claim or blindly replay partial side effects.
- Required action: design a lease/CAS recovery protocol with idempotent side-effect ledger or safe stage checkpoints, and prove crash/reclaim behavior before implementation.

## RISK-0021 — SQLite harness does not prove production D1 concurrency
- Component: NC-BACKEND / QA / DB.
- Status: OPEN — confirmed by test harness inspection.
- Evidence: `d1_sqlite_harness.js` uses one in-memory SQLite connection and implements batch with BEGIN IMMEDIATE. Promise.all tests share this serialized connection.
- Impact: passing local concurrency tests could be mistaken for proof of independent concurrent Cloudflare D1 requests.
- Required action: keep local tests as regression evidence, add a separately approved D1-compatible integration/concurrency test or a faithful multi-connection simulation, and label evidence by environment.


### D1 transactional-concurrency limitation — additional evidence

- Component: NC-BACKEND / DB / QA.
- Local SQLite harness models DB.batch with one connection and BEGIN IMMEDIATE. The new atomicity/lease tests have not been executed, and even passing SQLite tests would not prove independent Cloudflare D1 request concurrency or production Worker behavior.
- Status: OPEN / NOT PROVEN. Requires approved exact-SHA test execution and, where possible, a controlled D1 integration test without real customer data or sends.

## RISK-0022 — Card ciphertext is not bound to card identity in PR #6 delivery caller
- Component: NC-BACKEND / Security.
- Status: PARTIALLY MITIGATED IN SOURCE / VERIFICATION PENDING — PR #7 adds mandatory cardId AAD to the reviewed helper/composers; full ingestion/caller/key-lineage review and tests remain open.
- Evidence: PR #6 AES-GCM cipher accepts optional AAD and its unit test exercises AAD, but `composeCardDeliveryContent` calls `decryptCardPassword(ciphertext, env)` without passing stable card ID as AAD.
- Impact: the intended per-card binding is not enforced by the production caller; ciphertext could be substituted between records encrypted under the same key without this additional binding check.
- Required action: pass stable card ID as AAD on both encryption and decryption paths, define key rotation/migration behavior, and test cross-card ciphertext substitution. Never log plaintext.



### Mitigation progress — PR #7 card-ID AAD

- Status: PARTIALLY MITIGATED IN CODE / NOT VERIFIED.
- PR #7 adds a card-bound AES-GCM helper with mandatory `cardId` AAD and updates customer/admin composers to read the stable card ID from the joined card row and pass it to decryption. Tests were added but not run.
- Keep this risk open until all card encryption/import paths use the same stable card ID, existing ciphertext/key lineage is inventoried, migration/rotation behavior is verified, and exact-SHA tests pass.

## RISK-0023 — PR #6 may automatically retry an ambiguous WhatsApp send
- Component: NC-BACKEND / WhatsApp API / Safety.
- Status: OPEN — P0 confirmed by source inspection.
- Evidence: Cloud API client sets `outcomeUnknown=true` for network errors and HTTP 408/5xx, but Dispatcher records FAILED with retryable=true; PR #6's outbound migration/logic has no equivalent of Gravity's `delivery_uncertain` quarantine.
- Impact: Meta may have accepted the message while the response was lost; retry can deliver the same card credentials more than once.
- Required action: preserve UNKNOWN/uncertain quarantine; retry only definite explicit provider rejections according to policy (e.g. confirmed 429); require manual reconciliation for unknown outcomes. Add failure-injection tests for accepted-but-response-lost cases.

## RISK-0024 — PR #6 outbound result can update message without matching attempt
- Component: NC-BACKEND / DB.
- Status: OPEN — confirmed by source inspection.
- Evidence: PR #6 `recordOutboundResult` updates `outbound_messages` by lease token, then updates `outbound_attempts`; the first UPDATE is not guarded by EXISTS for the exact CLAIMED attempt. If the attempt row is missing/mismatched, the second UPDATE can affect zero rows while the message transition already occurred.
- Impact: outbound message status and immutable attempt ledger can diverge, weakening auditability and retry safety.
- Required action: restore Gravity's matching-attempt EXISTS guard in the message transition and preserve tests proving both records remain unchanged when the attempt is missing or mismatched.

## RISK-0025 — Outbound retry metadata is serviced by a disabled scheduled source path
- Component: NC-BACKEND / Reliability / WhatsApp.
- Status: PARTIALLY MITIGATED IN SOURCE / NOT ACTIVATED / VERIFICATION PENDING.
- Evidence at Backend PR #7 HEAD `f912114e925d4f7f792f8a948bb5c1b4e7c3b43a`: scheduled source selects due CUSTOMER_TEXT messages with retry/backoff/attempt/lease guards and calls the existing dispatcher. Cron configuration and both dispatch/send flags remain disabled by default.
- Impact: no autonomous processing occurs until the owner authorizes and configures staging scheduling. Images, outside-window templates and end-to-end provider delivery remain incomplete.
- Required action: verify exact-SHA scheduled execution and D1 lease behavior only after separate test authorization; keep ambiguous send outcomes quarantined and do not enable production sends.

## RISK-0026 — Existing card ciphertext format and key lineage are not yet inventoried
- Component: NC-BACKEND / Security / Data migration.
- Status: OPEN — required before enabling decryption or real sending.
- Evidence: the schema stores `password_ciphertext`, but no authoritative import/encryption workflow or inventory of existing ciphertext versions/key IDs has been verified in this stage. PR #7 adds a new `v1:keyId:iv:ciphertext` AES-GCM format with mandatory card-ID AAD.
- Impact: enabling the new decryptor against legacy rows with another format/key/AAD convention could make cards unreadable; a naive conversion could lose credentials.
- Required action: inventory formats and key sources without exposing plaintext; verify protected backup and restore; define a reversible/forward-only conversion with per-card verification and rollback plan; do not enable real sending until owner approval.

## RISK-0027 — Fenced Webhook recovery has bounded liveness
- Component: NC-BACKEND / Webhook.
- Mitigation added in Draft PR #7 migration v6: processing token, 2-minute lease, attempt count, compare-and-set reclaim, and token-guarded side effects. Stale workers cannot commit conversation effects after token replacement.
- Legacy PROCESSING rows without v6 token/lease remain quarantined; they are intentionally not reclaimed automatically.
- Residual: no lease heartbeat/renewal exists. Long-running processing may be reclaimed after lease expiry; fencing prevents stale commit. After bounded session-CAS contention, the claim is explicitly expired and the Worker returns 503 so a provider retry can reclaim it.
- Status: MITIGATED IN CODE, NOT TESTED; manual handling for legacy rows remains open.

## RISK-0028 — Conversation replies are queued but not autonomously dispatched
- Component: NC-BACKEND / Outbound / WhatsApp API.
- Migration v6 and conversation transaction now persist a CUSTOMER_TEXT body linked uniquely to its source Webhook event.
- Dispatcher can read the stored body, but no Worker scheduled() or Queue consumer/trigger is wired. WHATSAPP_SEND_ENABLED remains disabled by default.
- Status: OPEN / BLOCKING FOR CUSTOMER JOURNEY; no real send has occurred.

## RISK-0029 — Session revision fence requires complete writer inventory
- Component: NC-BACKEND / DB / Conversation.
- Conversation webhook commits use revision + last_event_id CAS. confirmOrder increments revision and clears last_event_id when completing the session.
- Residual: all future or unreviewed conversation_sessions writers must preserve the revision fence. A full writer inventory and tests are still required before approval.
- Status: MITIGATED FOR REVIEWED WRITERS; OPEN pending full audit and tests.

## RISK-0031 — No verified production card-ingestion/encryption path
- Component: NC-BACKEND / Inventory / Security.
- Evidence: PR #7 branch tree contains `card_cipher.js` and delivery composers, but no production card import/seed endpoint or service invoking `encryptCardPassword`. Existing test fixtures insert placeholder ciphertext. The format and key lineage of any preloaded card inventory are unknown.
- Impact: customer delivery decrypts fail closed; enabling issue without validating the selected card can strand an issued card in the outbound queue or expose legacy-data assumptions.
- Required: inventory the real card-loading mechanism and existing ciphertext/backup lineage; define and implement a forward-only encrypted ingestion path; verify round-trip with cardId AAD before allowing customer issue.
- Status: OPEN / BLOCKING FOR CUSTOMER ISSUANCE.

## RISK-0032 — Customer voucher image and admin notification delivery are incomplete
- Component: NC-ANDROID / NC-BACKEND / WhatsApp API / Operations.
- Android evidence at PR #3 HEAD `d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd`: `VoucherTicketGenerator.createVoucherBitmap` draws a 1000×620 voucher bitmap containing category, plan, username and password; `saveVoucherToCache` stores a PNG in app cache; `shareVoucherImage` opens Android `ACTION_SEND` with the PNG and text. This is a local/manual share path, not a backend-accessible durable media source or automatic WhatsApp Cloud API upload.
- Backend evidence at PR #7 HEAD `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`: the order creates CUSTOMER_IMAGE rows, but Worker dispatch currently selects CUSTOMER_TEXT only. `whatsapp_cloud_api.js` can send an existing image media ID or link, but no uploadMedia operation, image renderer, durable image source, or media lifecycle is wired.
- Impact: the customer receives no voucher image from the automated backend flow. Reusing Android's ACTION_SEND path would violate DEC-0008 because customer fulfillment must be Backend-only; putting plaintext card credentials in an unprotected public image URL is prohibited.
- Required: define a safe backend image-render/upload lifecycle with protected media handling, bounded retention, no credential leakage, and retry/expiry semantics. Evaluate whether a reviewed Worker-compatible PNG renderer can reproduce the Android voucher layout; do not add paid storage or rendering services without owner approval. Keep image queue rows pending until a real resolver exists.
- Admin notification remains separate: composer exists, but no ADMIN_NOTIFICATION enqueue or approved recipient/configuration contract exists.
- Status: OPEN / BLOCKING FOR COMPLETE DELIVERY EXPERIENCE. Text-only is not an approved product behavior change.

## RISK-0033 — Payment method declaration is not payment settlement
- Component: NC-BACKEND / Business Rules / Orders.
- Evidence: `paymentMenu()` states that the submitted method is a customer declaration, not proof of payment. Current conversation state stops at CONFIRM and does not issue.
- Impact: automatically issuing on a declaration may dispense stock before payment has been verified, depending on the owner's intended policy.
- Owner decision received 2026-12-27: option A approved under DEC-0009 / APR-0014. Selecting a payment method is sufficient instruction to reserve and issue automatically; it remains a customer declaration, not settlement evidence.
- Implementation evidence at Backend PR #7 HEAD `7c042a3c33b773eb38f775083c84772236969dc9`: fresh PAYMENT_METHOD selection now enters an atomic D1 batch that fences the webhook event and session revision, reserves one AVAILABLE card, creates an idempotent order keyed to the provider event, transitions card/order to ISSUED, and enqueues order text/image rows only after issuance. No-stock leaves no order and returns the session to PAYMENT_METHOD.
- The payment_method_claim remains a declaration only; no settlement field is set and no payment provider is integrated.
- Status: POLICY DECIDED / SOURCE IMPLEMENTED / VERIFICATION PENDING.



### Duplicate payment-policy statement (legacy RISK-0040 alias)

- Component: NC-WHATSAPP / Orders / Payment policy.
- Status: SUPERSEDED BY DEC-0009 / APR-0014.
- Historical risk retained: a customer selecting CASH/BANK_TRANSFER/VODAFONE_CASH/INSTAPAY declares a method; this is not proof of receipt or settlement.
- Current treatment: the owner approved automatic reservation/issuance on this declaration. The system must preserve the distinction and must not mark payment settled without independent evidence.



### Backend-specific evidence (legacy RISK-BE-PAYMENT-SETTLEMENT-0001 alias)


- Severity: High / business-policy decision before real customer dispensing.
- Evidence at Backend PR #7 head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: `validateReservationInput` validates allowed method names and `reserveCard` stores `payment_method_claim`; no settlement proof/verification is part of this function.
- Impact: if customer confirmation is treated as paid status, a card may be issued without confirmed receipt of funds.
- Owner decision: option A approved under DEC-0009 / APR-0014; the system may automatically reserve and issue after the customer's method declaration. Preserve the claim as a claim; do not record settlement without separate evidence. No paid provider or payment integration is approved.
- Required action: implement idempotent atomic customer order/issue and retain separate settlement semantics.
- Status: POLICY DECIDED / IMPLEMENTATION AND VERIFICATION PENDING.

## RISK-0042 — Android inventory cannot yet be safely synchronized to D1
- Components: NC-ANDROID / NC-BACKEND / DB / Security.
- Status: OPEN — confirmed by source inspection on 2026-12-26; no runtime migration test performed.
- Evidence: Android main uses local auto-generated Long IDs for categories/cards, Room version 1 with destructive migration fallback, and no INTERNET permission. Backup restore remaps local IDs. Backend PR #7 expects TEXT IDs and ciphertext but has no production inventory ingestion/encryption path.
- Impact: naive sync can duplicate cards across reinstalls/restores, map cards to the wrong category, lose or overwrite local stock during migration/conflicts, or store plaintext passwords in D1.
- Required action: introduce immutable UUID identity with a non-destructive Room migration; define backward-compatible backup/restore semantics; implement authenticated versioned idempotent sync with revisions/outbox and conflict/tombstone rules; encrypt passwords server-side before D1 persistence using card UUID as AES-GCM AAD; only then mark validated records centrally eligible. No sync or schema change is approved by this risk entry itself.

## RISK-0043 — تعارض الصرف المحلي Offline مع الصرف المركزي عبر WhatsApp
- Components: NC-ANDROID / NC-BACKEND / Inventory / Concurrency.
- Status: OWNER POLICY RESOLVED; IMPLEMENTATION ENFORCEMENT OPEN.
- Owner decision DEC-0008 (2026-12-26): all customer fulfillment is WhatsApp-only; Android does not dispense cards to customers, online or offline.
- The former dual-fulfillment ownership-pool proposal (LOCAL_ANDROID vs CENTRAL_WHATSAPP) is superseded and is not to be implemented.
- Remaining risk: legacy Android dispense/undo/restore paths may still exist in UI/DAO. They must be audited and safely prevented from issuing customer cards, without data loss or silent deletion of unrelated inventory-management functions. D1 must remain the only issuance authority with atomic reservation and idempotency.
- Required verification: no reachable Android customer-issuance path; all WhatsApp customer issuance is atomic; concurrent customers cannot receive the same card; stale sync cannot reopen a centrally reserved/issued card.
- No source implementation or tests are claimed by this status update.

## RISK-0044 — تذكير مالي خاطئ بسبب تحصيل محلي غير متزامن
- Components: NC-ANDROID / NC-BACKEND / Payments / WhatsApp / Sync.
- Status: OPEN — design and test required.
- If an administrator records payment in Android while offline, D1 may still show an outstanding balance when the 72-hour reminder becomes due.
- Impact: an automated reminder could be sent after the customer has already paid, creating a false or confusing notification.
- Mitigation requirement: pending local payment entries must be durable and visibly unconfirmed; reminder dispatch must have a freshness/lease gate and re-check balance immediately before enqueue/send. If current payment state cannot be proven, hold the reminder for manual review. Do not claim a freshness mechanism is safe until race tests cover offline edits, disconnect timing, reconnect, and provider dispatch.

## RISK-0034 — Android backup restore can duplicate stock on repeated import
- Component: NC-ANDROID / DB / Backup & Restore / Sync.
- Status: MITIGATION SOURCE IMPLEMENTED / VERIFICATION OPEN — Android tests NOT RUN.
- Baseline evidence (before the implementation branch): PR #2 BackupManager exported Room-local Long IDs and restore regenerated local category IDs, bypassing the category-scoped unique card index. The source implementation now replaces this path with stable UUID payloads and merge-only restore; see implementation progress below.
- Impact: repeated restore can inflate category/card inventory and cause the same credential to appear more than once, making future sync/stock accounting unsafe.
- Required action: run the migration, replay, altered-content conflict, NOCASE conflict, and legacy receipt tests on the exact implementation SHA; generate/review Room schema v2; add remaining duplicate-source and cross-device/mixed-record fixtures; obtain independent DB/Security review.
- Guardrail: do not deduplicate legacy v2 records by category name or username alone; that could merge legitimate distinct inventory. Do not clear/replace current stock as a shortcut.

## RISK-0035 — Replace-mode inventory import can delete stock before complete import
- Component: NC-ANDROID / DB / Inventory Import.
- Status: MITIGATION SOURCE IMPLEMENTED / VERIFICATION OPEN — Android tests NOT RUN.
- Baseline evidence (before the implementation branch): replace mode deleted AVAILABLE rows and inserted parsed valid rows without one encompassing transaction. Current source now routes delete+insert through a DAO transaction, passes invalid-row counts, rejects empty/all-duplicate replacement sources, and wires the CategoriesScreen file picker; see implementation progress below.
- Impact: a crash or insert failure after deletion can leave partial stock; even without a crash, replace mode can delete all previous AVAILABLE cards and replace them with only the valid subset while invalid input lines are merely reported afterward.
- Required action: run the injected-failure rollback, invalid-row, empty-source, and non-replace append tests on the exact implementation SHA; verify both HomeScreen and CategoriesScreen file/text paths. Never silently broaden deletion to ISSUED/TRASH cards.
- This risk is separate from portable backup restore RISK-0034.

## RISK-0036 — Room UUID migration and backup v3 compatibility requires verification
- Component: NC-ANDROID / DB / Backup / Sync foundation.
- Status: MIGRATION SOURCE IMPLEMENTED / VERIFICATION OPEN — Android tests NOT RUN; schema JSON pending.
- Risk: adding stable IDs incorrectly or without a tested Room 1→2 migration could break existing installs or lose category/card relationships.
- Mitigation: retain all existing Long PK/FK fields; add stable UUID columns and unique indices via one forward migration; assign random UUID per existing row; verify counts, relationships, and rollback using a real v1 fixture; export Room schemas.
- Risk: backup v3 restore semantics can overwrite changed local state or duplicate data if merge rules are ambiguous.
- Mitigation: strict prevalidation, UUID-based merge-only restore, exact-content match for existing UUIDs, reject conflicts atomically, and never delete/replace stock.
- Legacy limitation: v2 has no immutable identity. Persist a SHA-256 receipt to reject exact replay only; distinct v2 snapshots cannot be safely correlated. Do not dedupe by username/password/category name.


### RISK-0036 implementation progress — 2026-12-26
- Status remains OPEN / NOT CLOSED.
- Initial source implementation is now present on Android child branch android/room-v2-backup-v3 at SHA 3119a1290a128d972207c4c2b8f109a7ed78dd17: stable UUID fields, unique indices, Room 1→2 migration, preservation checks, FK check, and fresh seed UUID generation.
- A migration Robolectric test was added but NOT RUN. A limited Python/SQLite SQL reproduction passed only its isolated row-preservation/FK scenario; it is not Android evidence.
- Remaining mitigation gates: execute Room migration and rollback tests on exact SHA; generate and review Room schema JSON; inspect full Room schema validation; implement Backup payload v3, strict prevalidation, idempotent merge restore, legacy v2 receipt, atomic text replace import, and UI state cleanup; independent review.


### RISK-0034 mitigation progress — 2026-12-26
- Status: MITIGATION SOURCE IMPLEMENTED / VERIFICATION OPEN.
- Backup payload v3 now carries stable category/card UUIDs; DAO restore is merge-only and idempotent for exact UUID/content matches. Conflicting same-UUID content or category/name NOCASE collision throws inside one Room transaction.
- Legacy v2 exact payload replay receipt is written in the same transaction; it does not identify different v2 exports of the same logical inventory.
- Robolectric test source covers replay and two conflict classes but is NOT RUN. Do not close risk until exact-SHA Room tests and migration/schema validation pass.

### RISK-0035 mitigation progress — 2026-12-26
- Status: MITIGATION SOURCE IMPLEMENTED / VERIFICATION OPEN.
- Replace-mode import now rejects the whole replacement when parser reports invalid source rows and calls a DAO transaction containing delete AVAILABLE + all insert attempts.
- Robolectric test source uses an injected SQLite trigger to force a mid-batch failure and asserts old stock remains; invalid-row and non-replace tests also added. All are NOT RUN.
- Do not close risk until Room rollback tests pass on exact SHA and UI parser/import paths are verified.

### RISK-0036 mitigation progress — 2026-12-26
- Status: MIGRATION SOURCE IMPLEMENTED / VERIFICATION OPEN.
- Room v2 includes stable UUID fields/unique indices plus backup_import_receipts table; migration 1→2 assigns IDs, preserves Long PK/FK, checks counts/foreign keys, and creates the receipt table/index.
- Migration test source includes preservation and injected rollback cases. NOT RUN; Room schema JSON not generated. Risk remains open until build/schema/migration tests pass.

### RISK-0037 — Android schema/test evidence pending
- Component: NC-ANDROID / Room / Build / QA.
- Status: OPEN.
- Source changes are committed, but generated Room schema v2 and Android build/Robolectric results do not yet exist. A source-only migration fixture can still contain schema mismatch or Kotlin/Room compile defects.
- Mitigation: generate schema JSON using configured KSP during a real build, inspect generated v2 schema against migration DDL, run unit/Robolectric/build on exact SHA, record logs/results, and obtain independent review. Do not claim completion based on written test files or isolated Python/SQLite reproduction.


### RISK-0036 / RISK-0037 review correction — 2026-12-26
- Independent review found CategoryEntity was missing the unique stableId @Index declaration while migration DDL created the index. Corrected on Android child branch before build/test; source now aligns entity declaration and migration index name. This is why schema generation/Room validation remains a mandatory gate.
- Room v2 schema JSON remains not generated; no Android build or Room test has run. RISK-0037 remains OPEN.

### RISK-0035 additional mitigation — empty source
- Replace mode now also rejects an empty or all-duplicate source when no valid cards remain, preventing accidental deletion of all AVAILABLE stock from an empty file. UI exposes a synthetic validation message. Test source added, NOT RUN.


### RISK-0037 mitigation progress — local evidence runner
- Added a local PowerShell runner to capture exact SHA, Android test/build logs, and generated Room schema JSON in one evidence directory. The script is not yet executed or validated; risk remains OPEN until local build/schema/test evidence is inspected.


### RISK-0038 — cloud document provider availability and backup handoff
- Status: SOURCE IMPLEMENTED / DEVICE VERIFICATION OPEN.
- The Android app uses Storage Access Framework CreateDocument/OpenDocument and does not call Google Drive APIs. Google Drive appears only if its app/account exposes a document provider on the device; availability and upload completion are provider-managed and not guaranteed by source code alone.
- Mitigation: save only encrypted AES-GCM envelope; user explicitly selects provider and destination; bound file reads/writes to 14 MiB; preserve manual paste and generic share alternatives. Verify actual save and subsequent restore on device with Google Drive installed and signed in, including cancel/offline/failure behavior.
- No automatic cloud sync, OAuth token, direct Drive SDK, or additional cloud cost introduced. Android tests/build and real-device validation NOT RUN.

## RISK-0039 — plan-isolation and random-selection correctness not implemented
- Component: NC-BACKEND / D1 / WhatsApp issuance.
- Status: OPEN — REQUIREMENT SPECIFIED, SOURCE NOT IMPLEMENTED.
- Risk: current reservation source selects the oldest AVAILABLE card by `created_at, id` and does not filter by `plan`. Without plan-aware filtering, a 5 GB request could receive a 10 GB card; deterministic FIFO also exposes inventory order. A naive random offset can introduce modulo bias, and a non-conditional update can double-reserve under concurrency.
- Required mitigation: canonical allow-listed plan values; category+plan+AVAILABLE filtering; Web Crypto CSPRNG with rejection sampling; conditional atomic claim and bounded collision retry; idempotency comparison includes plan; concurrency and replay tests.
- Gate: do not implement until Android backup/restore verification gate and approved inventory ingestion/sync contract are closed. No customer sends or production activation.

## RISK-0041 — Unified test inventory and pack attribution require verification
- Components: NC-ANDROID / NC-BACKEND / Governance / QA.
- Status: SOURCE IMPLEMENTED / VERIFICATION PENDING — canonical register, source mappings, pack selectors and runner are present; disputed ID mapping and exact-SHA execution evidence remain open.
- Evidence: Android has 11 unit-test source files / 48 methods plus one instrumentation method; Backend has 15 Node test files / 92 declarations plus four separate Python SQLite scripts. The current register does not map every source test to a canonical Test ID and layer. It mixes TEST-000x umbrellas, NC-AND/NC-BE identifiers and AUD-prefixed audit/requirement entries. `NC-BE-WEBHOOK-002` references a concurrent FAILED-event retry test absent from the current webhook integration test file.
- Additional risks: `outbound_retry_failures.py` overlaps production-path retry/quarantine coverage; Python scripts use different migration ranges (0001–0002, 0001–0005, or 0001–0006); Android PR #3 verification script requires `gradlew.bat`, which is absent from the audited tree.
- Impact: running an informal subset can omit Python checks, repeat assertions at different layers, use stale schema fixtures, or fail before Android tests begin. Current inventory does not prove tests have passed.
- Mitigation: complete canonical Test ID mapping and source-of-truth/layer ownership; classify overlap candidates before retiring anything; reconcile stale registry references and historical defect statuses; implement pack manifests as selectors only; correct the Android runner precondition before the Windows batch. Preserve separate Android and Backend evidence and exact-SHA records.
- No tests were run and no test/source files were changed in this audit. Do not use GitHub Actions or CircleCI without explicit authorization.


### RISK-0041 mitigation progress — Android runner launcher precondition corrected
- Status: PARTIAL MITIGATION / VERIFICATION OPEN.
- Android PR #3 runner now supports system Gradle fallback when the project Wrapper launcher/JAR are absent, while enforcing the exact Gradle version declared by the repository (`9.3.1`). It records the selected toolchain and Java version.
- Android source commit: `8182df783634e049c171349ffa327204997896ff`; script blob: `38798c92a1611bdb03914c0e01d8d3a0ab91cbca`.
- The script has not been run or PowerShell-validated. The runner precondition is corrected in source, but the overall unified test-system risk remains OPEN because canonical ID mapping, pack manifests, and actual test execution remain incomplete. Android build/test/schema evidence is still pending.


### RISK-0041 mitigation progress — Android canonical test mapping
- Status: ANDROID SOURCE-TO-ID MAPPING COMPLETE / EXECUTION AND GLOBAL TEST-SYSTEM IMPLEMENTATION OPEN.
- At Android PR #3 exact source SHA \`8182df783634e049c171349ffa327204997896ff\`, all 48 local JUnit methods and the one instrumentation method were inspected and mapped one-to-one to canonical IDs in TEST_REGISTER. Existing IDs were retained; new IDs were assigned to existing test methods only. No test definitions were duplicated or removed.
- Remaining implementation gaps: Backend method-to-ID mapping; complete cross-component mapping and overlap adjudication; test-pack manifests and runner wiring; actual Android execution evidence and schema review.
- Scope risks retained: DAO dispense/undo tests require DEC-0008 call-site/administrative-scope review; legacy DAO restore tests require reachability/lifecycle review against BackupManager v3; MessageTemplate call sites require DEC-0008 review; SAF/Drive physical-device test remains absent.
- All mapped tests remain NOT RUN. Mapping completion is not test success. Do not close RISK-0041 or RISK-0037/0038.


### RISK-0041 mitigation progress — Backend canonical test mapping
- Status: ANDROID + BACKEND SOURCE-TO-ID MAPPING COMPLETE / EXECUTION AND GLOBAL TEST-SYSTEM IMPLEMENTATION OPEN.
- Backend PR #7 source SHA \`91acf555586811e5f3e876147e3f28ee70bb8516\`: all 92 Node test declarations and four Python executable scripts were mapped to 96 unique canonical IDs in TEST_REGISTER. Source file blob SHAs and responsibilities are recorded there. No test source or application source changed.
- Existing registry mismatch \`NC-BE-WEBHOOK-002\` is preserved as MAPPING_MISMATCH; the described concurrent FAILED-event retry claim case is absent from the exact current source. Requires source-history review; do not silently retire or repurpose.
- Python overlap candidate preserved: direct-SQL retry/quarantine script versus production-function JS tests. Migration scopes differ across Python scripts (0001–0002, 0001–0005, 0001–0006). Real D1/Worker runtime remains unverified because tests use local SQLite harness or standalone SQLite.
- Remaining system work: complete assertion-level overlap adjudication, define canonical namespace and lifecycle for historical AUD records, materialize pack manifests/selectors and runner wiring, and execute separate exact-SHA Android/Backend batches on approved local environment.
- No test was run. All 96 Backend artifacts remain NOT RUN. No CI, merge, deployment or customer message.


### RISK-0041 mitigation progress — cross-repository overlap and namespace review
- Status: SOURCE INVENTORY + METHOD-TO-ID MAPPING + INITIAL OVERLAP CLASSIFICATION COMPLETE / TEST-SYSTEM EXECUTION AND PACK IMPLEMENTATION OPEN.
- Canonical namespace is now documented: NC-AND/NC-BE are executable Test IDs; TEST-000x are suite umbrellas; AUD-* are audit/requirement/evidence records; PACK-* are selectors.
- Initial overlap decisions are recorded in TEST_REGISTER. All candidates are preserved; no tests retired/deleted. Backend direct-SQL Python scenarios and local SQLite production-function tests are explicitly distinguished by layer and migration head.
- \`NC-BE-WEBHOOK-002\` remains a source-history mapping mismatch. Android DAO issue/undo and legacy restore/MessageTemplate call-site reviews remain open.
- Pack membership is proposed only. No manifest, runner, or executable pack has been implemented; no tests were run. Overall risk remains OPEN.


### RISK-0041 mitigation progress — local test packs and runner source added (2026-12-26)
- Status: CANONICAL SOURCE INVENTORY + ID MAPPING + INITIAL OVERLAP ADJUDICATION COMPLETE / PACK SELECTORS AND RUNNER SOURCE WRITTEN / VALIDATION AND EXECUTION OPEN.
- Materialized `TEST_PACKS/netcards-test-packs.json`, `TEST_PACKS/Invoke-NetCardsTestPack.ps1`, and `TEST_PACKS/README.md` on the existing Governance review branch.
- Runner requires clean worktrees and exact pinned branch/SHA; it does not perform Git state changes or invoke CI. Evidence includes per-command logs and summary JSON/text.
- Current selector implementation is command-granular, not individual-Test-ID granular. PACK-DATABASE/CONTRACT/CRITICAL run full-suite supersets; individual IDs remain NOT_INDIVIDUALLY_CLASSIFIED.
- PowerShell validation and all pack executions remain NOT RUN. The script must be syntax/runtime checked on a Windows PowerShell host before owner use.
- Android device instrumentation/Drive roundtrip/schema review, Backend real D1/Worker integration/scheduling, and NC-BE-WEBHOOK-002 history adjudication remain open. Risk remains OPEN; no PASS evidence exists.


### RISK-0041 — test-runner audit correction (2026-12-26)
- Corrected Backend working directory to `backend/` after inspecting the actual PR changed-file paths and package manifest.
- Removed `npm ci`: no dependencies are declared and no package lockfile exists at the audited Backend head. This avoids a known failing or mutating install step.
- Exact helper path confirmed for Android. Remaining issue is PowerShell syntax/runtime validation and execution on the owner's Windows machine; risk remains OPEN.


### RISK-0041 — ID attribution boundary clarified (2026-12-26)
- The WEBHOOK-002 mismatch is an ID/source mapping issue, not a command-level exclusion: full Node suite execution still runs all current test declarations. No test source was skipped or removed.
- Android instrumentation ID NC-AND-SMOKE-003 remains outside the local helper and must be run on a device/emulator separately.

## RISK-TESTPACK-0002 — Android helper writes evidence inside application checkout
- Severity: Medium (workflow/policy compliance; ignored output does not normally dirty Git).
- Evidence: `scripts/verify-room-v2-backup-v3.ps1` creates `test-results/...` under the Android repository; Android `.gitignore` ignores `/test-results/`.
- Impact: Android evidence is not consolidated under the central evidence root; this complicates one-place archival and review.
- Mitigation: Governance runner centralizes its own logs and rejects evidence roots inside repositories. Android helper output is explicitly documented as an unresolved exception.
- Required action: Owner approval for a narrowly scoped change to the Android helper to accept an external evidence directory, followed by exact-SHA review. Do not execute PACK-ANDROID under the central-evidence policy until resolved.
- Status: MITIGATED IN SOURCE / RUNTIME VERIFICATION PENDING.


### Mitigation update — external evidence root

- Status: CLOSED — source-level correction implemented.
- The helper now writes by default to `%LOCALAPPDATA%\NetCardsPP\TestEvidence` and rejects a path equal to or inside the Android repository.
- The Governance runner passes the active pack evidence directory to the helper.
- Residual verification: PowerShell parser/runtime and Windows execution remain NOT RUN. Closure is limited to source-level path behavior; runtime acceptance remains pending.


### RISK-0013 follow-up — META_4 fixture corrected on Backend PR #7 (2026-12-26)
- The earlier supplied 76/77 run remains unattributed because it contains no commit SHA; this risk is not closed.
- Source review of Backend PR #7 confirmed production HTTP 429 classification is retryable. The failing dispatcher test fixture omitted the `retryable: true` property expected by the dispatcher's explicit error contract.
- Corrected the fixture only in Backend commit `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- No test rerun has been performed after the correction. Exact-SHA execution evidence is still required; status remains OPEN.



Source-level correction: the helper now accepts an external EvidenceRoot, defaults outside the Android checkout, rejects evidence roots inside the repository, and the Governance runner passes its pack evidence subdirectory. PowerShell parsing/runtime and Windows execution remain NOT RUN; do not mark runtime acceptance complete.

## RISK-TESTPACK-0003 — Heuristic secret scan is not a DLP guarantee
- Severity: Medium.
- Evidence: Runner scans text logs using patterns for Bearer tokens, WhatsApp-like access tokens, and credential assignments.
- Impact: False positives and false negatives are possible; binary, encoded, split, or novel secret formats may evade detection.
- Mitigation: Any match blocks the pack and writes only a redacted finding; no match is explicitly labeled as not a security certification. Human review remains mandatory before sharing logs.
- Status: MITIGATED / RESIDUAL RISK OPEN.

## RISK-BE-OUTBOUND-TRIGGER-0001 — Outbound dispatcher has no demonstrated Worker trigger

- Severity: Critical / release-blocking.
- Evidence at Backend PR #7 head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: Worker entry point `backend/src/index.js` has a `fetch` handler only; it does not import or invoke `outbound_dispatcher.js`. No `scheduled()` handler is present. `backend/wrangler.toml.example` has no Cron Trigger configuration.
- Impact: queued outbound messages have no demonstrated automatic processing path. The existence of claim/result endpoints and a dispatcher module does not establish a running queue worker.
- Required action: design and implement an owner-reviewed, bounded dispatcher trigger (Cloudflare scheduled event or another approved free mechanism), with explicit batch limits, lease safety, delivery uncertainty handling, and operational visibility. Verify free-tier limits/cost before selecting a service. No real sends until owner-approved staging.
- Status: OPEN / RELEASE BLOCKER / SOURCE REVIEW ONLY.

## RISK-BE-CUSTOMER-ORDER-FLOW-0001 — WhatsApp customer order/issuance transaction

- Severity: Critical / release-blocking until verified and outbound delivery is wired.
- Historical evidence: at Backend PR #7 HEAD `4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c`, the customer flow stopped at CONFIRM and had no order/reservation/issuance handoff.
- Current source evidence at Backend PR #7 HEAD `7c042a3c33b773eb38f775083c84772236969dc9`: a fresh allowed payment-method selection sets `autoIssue`; `commitConversationEvent` batches customer/session CAS, webhook lease ownership, card reservation, order creation with `wa-event:<providerEventId>` idempotency, card/order issuance, audit, order outbox rows, customer reply outbox, and webhook completion. A no-stock path creates no order and returns the session to PAYMENT_METHOD. The batch does not record payment settlement.
- Residual constraints: D1 transactional/concurrency behavior has not been executed or verified; CUSTOMER_TEXT/CUSTOMER_IMAGE rows still lack an autonomous Worker dispatcher/media path, so this is not end-to-end message delivery.
- Required action: review the exact diff; add/maintain regression cases and run only after separate test authorization; prove concurrent duplicate webhook and competing-customer one-card scenarios on an approved D1-compatible environment; wire safe outbound composition/dispatch separately.
- Status: PARTIALLY MITIGATED IN SOURCE / VERIFICATION PENDING / RELEASE BLOCKER.

## RISK-BE-CARD-CRYPTO-WIRING-0001 — Card encryption and delivery composition are not connected to runtime

- Severity: Critical / release-blocking.
- Evidence at Backend PR #7 head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: `card_cipher.js` contains AES-GCM helpers; `card_delivery.js` requires an injected decryptor; `outbound_dispatcher.js` requires injected provider client/content composition. The Worker entry point does not import/wire these components and no card-import/encryption endpoint or path was found in the reviewed source inventory.
- Impact: encryption helpers alone do not protect imported card passwords at rest, and the current runtime entry point does not establish safe card content composition for delivery.
- Required action: implement a validated card-ingestion path that encrypts before persistence, key configuration/rotation/recovery policy, and explicit dispatcher composition wiring. Ensure no plaintext password enters logs, admin responses, or queue metadata. Add tests for wrong key, wrong card AAD, legacy/plaintext migration, and failure-safe import.
- Status: OPEN / RELEASE BLOCKER / SOURCE REVIEW ONLY.

## RISK-BE-WHATSAPP-WINDOW-0001 — Service-window gating is source-wired; template path remains open

- Severity: High / release-blocking for compliant outbound delivery.
- Evidence at Backend PR #7 HEAD `f912114e925d4f7f792f8a948bb5c1b4e7c3b43a`: scheduled candidate selection requires `customers.last_seen_at` to be within the prior 24 hours. The Worker does not dispatch outside-window messages and does not yet select approved templates, so delayed messages remain pending rather than being sent through an unapproved free-form path.
- Impact: messages queued after the 24-hour window are not delivered; compliant template delivery remains unavailable.
- Required action: define approved template name/language/parameter contract and wire template dispatch with expiry/retry handling. Test the boundary and outside-window cases after authorization.
- Status: PARTIALLY MITIGATED IN SOURCE / VERIFICATION PENDING; TEMPLATE DELIVERY OPEN.

## RISK-BE-WEBHOOK-RECOVERY-0001 — Quarantined webhook events have no safe operator recovery workflow

- Severity: High / operational reliability blocker.
- Evidence at Backend PR #7 head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: `claimWebhookEvent` returns `quarantined` for FAILED and legacy RECEIVED rows. `processSingleWebhookEvent` acknowledges quarantined rows without replay. `backend/test/webhook_idempotency_integration.test.js` explicitly tests that FAILED/RECEIVED events are never replayed automatically. No admin route or reviewed operator workflow for inspection/recovery was found in `index.js`.
- Impact: a transient internal failure can leave a valid customer message or delivery-status event unapplied. Automatic replay is intentionally disabled to avoid duplicate side effects, but there is no demonstrated safe recovery route.
- Required action: design a fenced operator recovery workflow with payload-hash verification, prior-side-effect inspection, explicit replay eligibility, lease token ownership, audit trail, and no automatic replay of ambiguous outcomes. Keep duplicate safety as the primary invariant.
- Status: OPEN / SOURCE REVIEW ONLY.

## RISK-BE-CARD-ENCRYPTION-WIRING-0001 — Card password encryption is not wired into persistence

- Severity: Critical / security blocker before any real inventory is imported.
- Evidence at Backend PR #7 head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: `card_cipher.js` contains AES-256-GCM helpers, but Worker `index.js` does not import or call them. No production card import/persistence path applying `encryptCardPassword` was found in reviewed Worker source.
- Impact: existence of crypto helper and its unit tests does not prove that card passwords are encrypted before database storage. Existing records may remain plaintext depending on the actual import path/schema.
- Required action: trace/define the one approved card-import boundary; validate plaintext input only in memory; encrypt before INSERT/UPDATE; store only ciphertext; prevent plaintext in API responses/logs/backups; plan migration of any existing plaintext with verified backup and rollback. Do not implement until complete schema/import inventory is established.
- Status: OPEN / SOURCE REVIEW ONLY / TESTS NOT RUN.

## RISK-BE-CARD-DELIVERY-WIRING-0001 — Customer text dispatch is source-wired but delivery remains incomplete

- Severity: Critical / functional blocker until end-to-end delivery is proven.
- Evidence at Backend PR #7 HEAD `f912114e925d4f7f792f8a948bb5c1b4e7c3b43a`: Worker imports the official Cloud API client, lease-bound dispatcher, card AES-GCM decryptor and customer text composer. The scheduled source path can process conversation replies and card CUSTOMER_TEXT rows when the relevant key is configured, and only within the 24-hour service window. Cron and send flags remain disabled.
- Residual gaps: CUSTOMER_IMAGE is not dispatched and has no media resolver; card ingestion/encrypt-before-persist and key lineage are unverified; templates outside the service window are not implemented; no scheduled/runtime tests or real sends were performed.
- Required action: resolve image source/media upload, complete secure card ingestion/key lifecycle, add approved template handling, and verify exact-SHA dispatch after owner authorization. Keep real sends disabled.
- Status: PARTIALLY MITIGATED IN SOURCE / VERIFICATION PENDING / RELEASE BLOCKER.

## RISK-BE-CARD-KEY-LIFECYCLE-0001 — Encryption key provisioning, recovery and rotation operations are undocumented/unverified

- Severity: High / recoverability and confidentiality risk.
- Evidence: helper supports key IDs and a JSON key ring and includes a rotation unit test, but reviewed Worker/config does not establish secret provisioning, protected backup/escrow, rotation runbook, old-key retirement, or restore test.
- Impact: losing the active or historical key can permanently make stored card credentials unrecoverable; mishandled rotation can make cards undecryptable or extend exposure of retired keys.
- Required action: define owner-controlled secret storage and backup, key IDs, active/previous key policy, rotation/re-encryption process, restore drills, and emergency access before production import.
- Status: OPEN / OWNER SECURITY REVIEW REQUIRED.

## RISK-BE-ADMIN-CREDENTIAL-EXPOSURE-0001 — Admin notification composer includes plaintext card credentials

- Severity: High / data minimization and access-control review.
- Evidence: `composeAdminNotificationContent` decrypts the card password and `buildAdminNotificationText` places username/password, customer identifier and payment-method claim into the notification body. No production queue/recipient wiring was found.
- Impact: if wired to an unapproved recipient or weakly protected admin channel, card credentials would be disclosed beyond the customer delivery path.
- Required action: owner must explicitly approve recipient and whether admin needs full credentials. Prefer order/card identifiers and status only unless credentials are demonstrably required; enforce recipient allowlist and audit access. No real admin notifications before approval.
- Status: OPEN / NOT WIRED / OWNER APPROVAL REQUIRED.

## Status separation policy — 2026-12-26

Use the following mutually distinct states in all new risk and execution entries:
- DISCOVERED / OPEN / CORRECTION NOT STARTED: source or design review confirms a gap; no corrective code has been implemented.
- CORRECTION WRITTEN / VERIFICATION PENDING: code or test fixture has changed, but required tests/build/runtime evidence is absent. Keep the risk OPEN unless its acceptance criteria explicitly allow source-only mitigation.
- VERIFIED FIX: only after exact-commit, relevant test/build/runtime evidence is captured and reviewed. Record command, environment, commit SHA, result, and evidence location.
- OWNER DECISION REQUIRED: a policy/approval question, not a code defect and not a completed fix.
- BLOCKED: work cannot safely proceed until a named prerequisite or decision is resolved.

### Current classification snapshot
- RISK-0013: test fixture correction committed at Backend 4a92c0f4b066a68b6a16e009a2f3691b853363bf; rerun NOT RUN; OPEN / CORRECTION WRITTEN / VERIFICATION PENDING.
- RISK-BE-OUTBOUND-TRIGGER-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-CUSTOMER-ORDER-FLOW-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-CARD-CRYPTO-WIRING-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-WHATSAPP-WINDOW-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-WEBHOOK-RECOVERY-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-PAYMENT-SETTLEMENT-0001: OWNER DECISION REQUIRED / OPEN; a payment-method declaration is not settlement proof.
- RISK-BE-CARD-DELIVERY-WIRING-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-CARD-KEY-LIFECYCLE-0001: OPEN / DISCOVERED / CORRECTION NOT STARTED.
- RISK-BE-ADMIN-CREDENTIAL-EXPOSURE-0001: OWNER POLICY REQUIRED / OPEN; do not wire credential-bearing admin notifications until recipient and minimum-data policy are approved.
- RISK-TESTPACK-0002: helper path change is source-reviewed, but PowerShell/Windows runtime evidence is absent; retain the limited source-level mitigation label and do not describe runtime as verified.
- Android backup/restore and Room v2 acceptance gates: SOURCE CHANGES WRITTEN / VERIFICATION PENDING; no Android PASS.
- Android Room password-at-rest and Android→D1 sync: OPEN / NOT IMPLEMENTED OR NOT VERIFIED, respectively; retain their owning risk records.

No risk is closed merely because a helper, test, module, or PR exists. Any status promotion must cite exact-SHA evidence.

## AUD-GOV-001 — Stale test-pack source pins and command summary
- Component: Governance / QA.
- Severity: MEDIUM.
- Status: VERIFIED FIX (Governance documentation only).
- Evidence: Before correction, `TEST_PACKS/netcards-test-packs.json` pinned Backend to `91acf555586811e5f3e876147e3f28ee70bb8516` while live PR #7 was at `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; `TEST_REGISTER.md` also pinned Android to `8182df783634e049c171349ffa327204997896ff` and described PACK-BACKEND as running `npm ci`.
- Root cause: governance inventory records were not refreshed after later PR commits and runner/package correction.
- Impact: tomorrow's pack could be blocked by a stale SHA or documentation could instruct an invalid dependency-install step.
- Correction: manifest now pins Android PR #3 at `7955e4f404614825311d8173f2d07cc827ab6bdf` and Backend PR #7 at `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; register summary now reflects no npm ci because no dependencies/lockfile exist.
- Evidence commits: manifest `5fbffe0af19e9939623d8801da54590d0413f139`; register `55969ff052ce2f56a52642b1be4d5baa955969cb`.
- Verification: files were re-fetched and values checked on the Governance branch. This is not a test result; all packs remain deferred.

## AUD-GOV-002 — Diverged and parallel application PR chains
- Component: Android / Backend / Repository Governance.
- Severity: HIGH.
- Status: DISCOVERED / OPEN.
- Evidence: Android PR #1→#2 live comparison is diverged 16 ahead / 1 behind at merge base `14b20cfe5886673734fb709a867ea0d7b47d9a47`. The sole PR #1-only commit (`9693945b02ab85388ac6feb5e5f5689145f71c2c`) removes only `.github/workflows/android-ci.yml`; PR #2 independently removes the same path. No application-code change exists on the PR #1-only side. Android PR #2→#3 is linear: PR #3 is 145 ahead / 0 behind PR #2, with PR #2 head as exact merge base. Backend PR #1→#2 and PR #2→#3 divergence, older PR #4/#5 ancestry, parallel PR #6, and Gravity/PR #7 relationships remain as previously recorded and still require separate reconciliation.
- Impact: choosing the wrong base or merging parallel work can omit fixes, duplicate conflicting behavior, or lose lease/UNKNOWN/idempotency protections.
- Required action: Android PR #1/#2/#3 history has been reconciled at source-control level; preserve the existing targets and branches without rewriting history. Continue mapping Backend and parallel branch commits/files before selecting any canonical chain. Preserve Gravity unchanged. No rebase, merge, force push, or branch deletion without owner approval.
- Tests: none run; no behavior is inferred from commit ancestry.

## AUD-GOV-003 — Unlinked Android branch candidate
- Component: Android / Repository Governance.
- Severity: MEDIUM.
- Status: DISCOVERED / OPEN.
- Evidence: branch `audit-and-safety-fixes` at `3052a55618b46377250110e875469a73c63ab78f` is 7 commits ahead of Android `main`, has no associated PR in the all-state PR inventory, and adds `.circleci/config.yml` plus Android source/test changes.
- Impact: unique changes may be omitted from the canonical chain; the branch also contains a CI configuration that must not be run without authorization.
- Required action: inspect commit/file overlap and ownership, then classify as linked, stale, or orphan. Preserve until reviewed. Do not run CircleCI and do not delete the branch.

## AUD-GOV-004 — Stale PR description snapshots
- Component: Android / Backend / Repository Governance.
- Severity: LOW.
- Status: DISCOVERED / OPEN.
- Evidence: Android PR #3 description reports head `b25841766ae917a8840995db3d8c672df879ab6e` and 28 commits ahead, while live PR head is `7955e4f404614825311d8173f2d07cc827ab6bdf` and current comparison is 32 ahead. Backend PR #7 description reports 26 commits ahead, while current comparison is 27 ahead.
- Impact: reviewers may rely on stale summary metadata when assessing the current diff.
- Required action: refresh PR descriptions only after reviewing the complete current diff and with owner authorization; no PR metadata was edited during Phase 0.

## AUDIT-MASTER-001 — Phase 1 findings and revalidation — 2026-12-26

### AUD-SYNC-001 — Android inventory has no implemented path to D1
- Repository/component: Android PR #3 + Backend PR #7; cross-system synchronization.
- Severity/status: CRITICAL — DISCOVERED / OPEN (source review).
- Exact sources: Android `7955e4f404614825311d8173f2d07cc827ab6bdf`; Backend `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Evidence: Android `app/src/main/AndroidManifest.xml:7` has no INTERNET permission; recursive PR #3 tree contains no sync/network/API/outbox source path. Backend `backend/src/index.js:302-350` exposes webhook and admin category/inventory/order/outbound/operations routes only; no inventory-ingestion/sync route. Backend card schema requires `password_ciphertext`.
- Root cause: synchronization contract and implementation have not been built.
- Impact: locally imported Android cards cannot become centrally eligible for WhatsApp; no stable acknowledged transfer, replay, conflict, or deletion semantics exist.
- Minimal plan: after Android backup gate and approved sync design, define versioned authenticated batch API, stable UUID mapping, field ownership, local durable outbox/revisions, server idempotency, tombstones/conflicts, encrypt-before-D1 persistence, and explicit server acceptance before central availability.
- Acceptance: offline Android CRUD unaffected; interrupted/repeated sync has no loss/duplicates; server rejects invalid/duplicate identities; Android never overwrites central reservation/issuance state.
- Tests: deferred; none run. Related existing risk: RISK-0026.
- Residual/owner decision: no sync implementation or schema change is authorized by this audit.

### AUD-AND-001 — Card passwords remain plaintext in Android Room
- Repository/component: Android PR #3, local data security.
- Severity/status: HIGH — DISCOVERED / OPEN.
- Exact source: Android `7955e4f404614825311d8173f2d07cc827ab6bdf`, `Entities.kt:54`; `BackupManager.kt:29-74`; `CardsRepository.kt`.
- Evidence: `CardEntity.password` is a String column and add/import paths write parsed passwords directly to Room. Backup serializes plaintext JSON in memory then encrypts the portable backup envelope; this protects the exported file, not the database file at rest.
- Root cause: database-at-rest encryption/field protection is not implemented.
- Impact: access to the app's private database or an unprotected extraction can expose all stored card credentials.
- Minimal plan: threat-model local storage and Android Keystore-backed key lifecycle; design non-destructive migration with recovery/rollback and secure backup compatibility before coding.
- Acceptance: no plaintext credentials in Room/WAL/temp/log/export; old inventory migrates and restores without loss; wrong/missing key fails closed.
- Tests: deferred; none run. Related risk: RISK-0001.

### AUD-AND-002 — Legacy local undo can reopen an ISSUED card locally
- Repository/component: Android PR #3, History/Room status semantics.
- Severity/status: MEDIUM — OWNER DECISION REQUIRED / IMPLEMENTATION ENFORCEMENT OPEN.
- Exact source: Android `7955e4f404614825311d8173f2d07cc827ab6bdf`, `HistoryScreen.kt:157-158`, `HistoryViewModel.kt`, `CardsDao.kt:228`.
- Evidence: HistoryScreen exposes Undo for each issued-card row; HistoryViewModel calls repository.undoDispense; DAO unconditionally sets the row to AVAILABLE and clears issuedAt. HomeViewModel's customer dispense actions display a WhatsApp-only warning, but lower-level DAO/repository dispense methods remain.
- Root cause: legacy local issuance/history semantics remain alongside DEC-0008.
- Impact: before sync, this changes only local Room. If blindly synchronized later, it could conflict with or reopen a card already reserved/issued centrally.
- Minimal plan: owner must define whether Undo is retained only for legacy/local administrative corrections and how it is represented separately from central delivery state. Do not delete the legacy action or sync local AVAILABLE over central state without a reviewed policy.
- Tests: deferred; no runtime behavior tested. Related risk: RISK-0027.

### AUD-SEC-001 — Unsigned-webhook development bypass is not enforced by the Worker runtime config
- Repository/component: Backend PR #7, webhook security.
- Severity/status: HIGH — DISCOVERED / OPEN (conditional configuration risk).
- Exact source: Backend `4a92c0f4b066a68b6a16e009a2f3691b853363bf`, `backend/src/index.js:116-123`; `backend/src/runtime_config.js:28-36`.
- Evidence: receiveWebhook skips HMAC verification when `ALLOW_UNSIGNED_WEBHOOKS === 'true'`. runtime_config.js rejects this setting outside development, but index.js does not import/call loadRuntimeConfig or assertProductionSafeConfig.
- Root cause: runtime configuration validation is disconnected from the actual Worker entrypoint.
- Impact: if this variable is set true in staging/production, unsigned forged webhook events can reach event persistence/conversation processing. Actual deployed variable state is UNKNOWN.
- Minimal plan: enforce environment-bound configuration at Worker startup/request boundary; fail closed outside development; keep raw-body HMAC mandatory in staging/production.
- Acceptance: production/staging rejects unsigned requests regardless of variable misconfiguration; valid raw-body signature succeeds; no unsigned bypass outside isolated development.
- Tests: deferred; no runtime/config tests run.

### AUD-BE-001 — Delivery status is not reconciled to the order/card delivery archive
- Repository/component: Backend PR #7, D1 delivery lifecycle.
- Severity/status: HIGH — DISCOVERED / OPEN.
- Exact source: Backend `4a92c0f4b066a68b6a16e009a2f3691b853363bf`, `backend/src/delivery_status.js:27-54`; `backend/migrations/0001_initial.sql:55-74`.
- Evidence: applyDeliveryStatus updates only outbound_messages. Orders/cards are not advanced to DELIVERED/DELIVERY_FAILED and no delivered_at column or immutable delivery archive table exists in the reviewed migrations.
- Root cause: provider callback reconciliation is limited to message-level status.
- Impact: the system cannot provide the canonical per-customer delivery timestamp/archive required by DEC-0008 and ARCHITECTURE.md; dashboards may show message state without a canonical delivery record.
- Minimal plan: design one immutable delivery record linked to order/customer/card UUID and provider message IDs; apply monotonic, idempotent status transitions and provider timestamps without changing issuance or reissuing cards.
- Acceptance: duplicate/out-of-order callbacks converge to one accurate record; message status and order delivery archive reconcile; no credential re-delivery on callback.
- Tests: deferred; none run.

### Existing-risk revalidation notes
- RISK-BE-CUSTOMER-ORDER-FLOW-0001 remains OPEN: current CONFIRM state only stores session/payment claim and queues a text response; it does not reserve or confirm an order.
- RISK-BE-OUTBOUND-TRIGGER-0001, RISK-BE-CARD-DELIVERY-WIRING-0001, RISK-BE-CARD-ENCRYPTION-WIRING-0001, RISK-BE-WHATSAPP-WINDOW-0001, RISK-BE-WEBHOOK-RECOVERY-0001, RISK-BE-PAYMENT-SETTLEMENT-0001 and RISK-BE-ADMIN-CREDENTIAL-EXPOSURE-0001 remain OPEN.
- RISK-0027 remains policy-resolved but enforcement open: local History Undo/DAO path is still present and requires an explicit local-vs-central status contract.
- RISK-0039 remains open: reserveCard currently selects FIFO by created_at/id and does not filter by plan; the approved category+plan random-selection specification is not implemented.
- Historical RISK-0011 wording ("no reply is enqueued") is superseded by PR #7: commitConversationEvent now atomically enqueues CUSTOMER_TEXT replies, but the Worker still has no dispatcher/provider trigger. Use RISK-0028 and RISK-BE-OUTBOUND-TRIGGER-0001 for the current blocker.
- Prior Gravity/PR #6 findings for batch webhook normalization, webhook fencing, and card-ID AAD have code-level mitigations in PR #7; they remain unverified because all tests are deferred and no D1 runtime was inspected. Do not mark them VERIFIED FIX.
- All statements above are source-level only. No tests, builds, CI, deployment, D1 operations, or WhatsApp sends were run.


### AUD-BE-002 — Unmatched provider status callbacks are acknowledged without reconciliation
- PR #7 follow-up at source SHA `21bff48cb6d245eb133817fcf285eea95a74a9b4`: when `applyDeliveryStatus` returns `not_found`, the event now transitions to FAILED quarantine using the current processing token rather than being marked PROCESSED. Regression source test `NC-BE-STATUS-006` covers the quarantine and duplicate-redelivery guard; NOT RUN.
- Status: PARTIALLY MITIGATED / OPEN. The callback is no longer silently marked PROCESSED, but it is not reconciled when the outbound provider ID later appears. The first attempt currently returns HTTP 500; repeat delivery is acknowledged as quarantined. Validate provider retry semantics before production.

- Repository/component: Backend PR #7 / WhatsApp status webhook.
- Severity/status: HIGH — DISCOVERED / OPEN (source-level race).
- Exact source: Backend `4a92c0f4b066a68b6a16e009a2f3691b853363bf`, `backend/src/index.js:85-102`; `backend/src/delivery_status.js:27-54`.
- Evidence: `applyDeliveryStatus` returns `{kind:'not_found'}` when provider_message_id has no matching outbound row. `processSingleWebhookEvent` does not branch on that result and proceeds to mark the webhook event PROCESSED.
- Root cause: callback ingestion has no unmatched-status inbox/retry/reconciliation path.
- Impact: if a provider status callback arrives before the outbound provider_message_id is durably recorded, or the ID is otherwise unmatched, the callback can be permanently acknowledged and lost.
- Minimal plan: persist unmatched callbacks durably with event identity/provider timestamp; reconcile when the outbound provider ID becomes available; apply monotonic status transitions idempotently and retain audit evidence.
- Acceptance: callback-before-result-write, duplicate, and out-of-order scenarios converge to one canonical message/delivery state; no callback is discarded merely because the target row is not yet known.
- Tests: deferred; none run. Related to AUD-BE-001 and RISK-BE-WEBHOOK-RECOVERY-0001.

### Phase 1 field-ownership confirmation
- Android UUIDs identify local categories/cards, but Backend uses TEXT primary keys; no translation/ack contract exists.
- Android `AVAILABLE/ISSUED/TRASH` is not equivalent to Backend's central `AVAILABLE/RESERVED/ISSUED/DELIVERY_PENDING/DELIVERED/DELIVERY_FAILED/TRASH`.
- Legacy V2 Android backup restore creates new stable UUIDs; V3 preserves UUIDs. This distinction must be handled before any multi-device sync.
- Backend plan selection is currently FIFO by `created_at,id` and category-only; the approved category+plan random-selection requirement remains unimplemented (RISK-0039).


### AUD-AND-003 — Android inventory export can be manually sent to WhatsApp outside D1
- Repository/component: Android PR #3 / credential export and DEC-0008 boundary.
- Severity/status: HIGH — DISCOVERED / OPEN; OWNER POLICY CLARIFICATION REQUIRED.
- Exact source: Android `7955e4f404614825311d8173f2d07cc827ab6bdf`, `app/src/main/java/com/example/cardsmanager/ui/CategoriesScreen.kt:165-166,305-306`; `app/src/main/java/com/example/cardsmanager/share/WhatsAppShareHelper.kt:33-56`.
- Evidence: category export calls `getCardsExportText(..., availableOnly = false)` and sends the resulting credential text to `shareViaChooser`; pre-purge export does the same for available cards. The helper explicitly targets WhatsApp and WhatsApp Business and falls back to ACTION_SEND.
- Root cause: legacy administrative export/share capability remains a general OS share action; UI text says inventory management only, but the operating system cannot enforce the intended recipient/purpose.
- Impact: an operator can manually send card credentials to a customer from Android, bypassing Backend/D1 order/reservation/issuance/delivery audit and DEC-0008's WhatsApp-only central fulfillment authority. Export-all can include already-issued cards.
- Minimal plan: preserve the export/backup function; owner must define permitted administrative export destinations and whether WhatsApp share remains allowed for administrative use. Separate administrative file export from customer fulfillment and ensure no Android action can be treated as a customer delivery or update central status.
- Acceptance: Android retains approved inventory export; no customer credential delivery can bypass Backend/D1; any allowed admin transfer is explicit, auditable, and does not change central stock state.
- Tests: deferred; none run. Related risks: RISK-0027 and RISK-0001.

## AUD-AND-004 — Trash restore converts previously ISSUED cards to AVAILABLE
- Component: NC-ANDROID / inventory integrity.
- Severity/status: HIGH — DISCOVERED / OPEN; source-level finding, not runtime-tested.
- Exact source: Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; `app/src/main/java/com/example/cardsmanager/data/CardsDao.kt:249-253`; `CategoriesViewModel.kt:128-133`; `CategoriesScreen.kt:120-130`; `TrashScreen.kt:85-110`.
- Evidence: `softDeleteAllCardsInCategory` moves every card in a category to TRASH, including ISSUED cards. Both `restoreFromTrash` and `restoreAllFromTrash` unconditionally set status to AVAILABLE. No original-status field is retained. The per-card restore also leaves the previous `issuedAt` value intact.
- Impact: a previously issued card can reappear as available inventory after trash restoration. This can cause local inventory misrepresentation and, if later synchronized without explicit ownership rules, could reopen a card that must not be reissued.
- Required action: preserve prior status in a reversible trash model (or restrict trash operations to AVAILABLE cards); define how legacy trash rows are handled; ensure restore preserves ISSUED and its timestamp. Do not silently remove trash/restore functionality.
- Acceptance: AVAILABLE, ISSUED, and TRASH transitions round-trip without changing prior issuance state; restore cannot make an issued card available; transaction and regression evidence required.
- Tests: deferred; NOT RUN. No code changed.

## AUD-AND-005 — Optional PIN lock does not relock on app background and can retain unlocked state
- Component: NC-ANDROID / application security.
- Severity/status: MEDIUM — DISCOVERED / OPEN; source-level finding.
- Exact source: Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; `app/src/main/java/com/example/cardsmanager/ui/CardsApp.kt:80-90`; `app/src/main/java/com/example/MainActivity.kt:17-32`.
- Evidence: `isAppUnlocked` is held with `rememberSaveable(pinLockEnabled)`; after a successful unlock there is no lifecycle observer in the inspected app entry path to relock when the app backgrounds or the activity is recreated. Saved-state restoration can preserve the unlocked boolean.
- Impact: a user who expects the PIN to protect a resumed/reopened app may return to card credentials without re-entering the PIN. The PIN is an application UI gate, not database encryption or at-rest protection.
- Required action: owner to define lock timeout/background policy; implement lifecycle-aware relocking and ensure restored saved state cannot bypass the gate. Preserve the existing optional PIN feature.
- Acceptance: background/resume, activity recreation, process death/state restoration, and lock-setting changes all require PIN according to the approved policy.
- Tests: deferred; NOT RUN.

## AUD-AND-006 — Text-file import has no input-size or row-count bound
- Component: NC-ANDROID / import reliability.
- Severity/status: MEDIUM — DISCOVERED / OPEN; source-level finding.
- Exact source: Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; `app/src/main/java/com/example/cardsmanager/data/TextFiles.kt:10-19`.
- Evidence: `readTextFromUri` reads every line into an unbounded `StringBuilder` and returns one full String. Unlike encrypted backup document I/O, this import path has no maximum byte/character or row limit.
- Impact: selecting a very large or malformed text file can consume excessive memory and crash the app; no bounded failure is presented to the operator.
- Required action: define a conservative import size/row limit compatible with real inventory files, enforce it while streaming, use explicit UTF-8 decoding with malformed-input rejection, and surface a clear recoverable error. Do not change accepted import formats without compatibility review.
- Acceptance: boundary-size file succeeds; oversized and malformed files fail before excessive allocation; existing valid import formats remain supported.
- Tests: deferred; NOT RUN.

## AUD-AND-007 — Backup crypto and JSON processing run on the UI coroutine dispatcher
- Component: NC-ANDROID / backup reliability and UX.
- Severity/status: MEDIUM — DISCOVERED / OPEN; source-level call-path finding.
- Exact source: Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; `SettingsScreen.kt:154-167`; `SettingsViewModel.kt:73-84`; `BackupManager.kt:29-74,87-99`; `BackupCrypto.kt:37-79`.
- Evidence: export and restore are launched from Compose/viewModel scopes without switching CPU-heavy work to Dispatchers.Default/IO. Backup serialization, PBKDF2-HMAC-SHA256 key derivation (600,000 iterations), decryption, and JSON validation therefore execute on the caller's main dispatcher. Document stream I/O itself is moved to Dispatchers.IO, but the crypto/parse work is not.
- Impact: large inventories or slow devices can freeze the UI or trigger responsiveness/ANR problems during backup and restore.
- Required action: move CPU-heavy serialization/crypto/validation to an appropriate background dispatcher while keeping Room and document I/O boundaries correct; avoid exposing passphrases or plaintext in logs.
- Acceptance: UI remains responsive at maximum supported backup sizes; cancellation/error handling is safe; exact-SHA performance and correctness tests required.
- Tests: deferred; NOT RUN.

## AUD-AND-008 — Full database reset is not one atomic transaction
- Component: NC-ANDROID / database consistency.
- Severity/status: LOW — DISCOVERED / OPEN; source-level finding.
- Exact source: Android PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`; `CardsRepository.kt:150-153`; `CardsDao.kt:236-240`.
- Evidence: `clearAllData` invokes `clearAllCards` and `clearAllCategories` as two separate DAO calls, with no enclosing transaction.
- Impact: interruption between calls can leave a partially reset database (cards deleted while categories remain). The action is explicitly destructive and user-confirmed, but the final state is not atomic.
- Required action: retain the explicit confirmation and make the reset a single Room transaction; document that it permanently deletes inventory.
- Acceptance: injected failure rolls back the entire reset, or the UI reports a clear incomplete state without claiming success.
- Tests: deferred; NOT RUN.

## AUDIT-MASTER-001 — Remediation priority and dependency plan — 2026-12-26
This is a planning overlay only. It does not change the status of any individual risk or finding, and it does not authorize code changes.

### P0 — Release blockers / inventory and credential safety
1. AUD-AND-004: trash restore must not convert a previously ISSUED card to AVAILABLE.
2. AUD-AND-002 / RISK-0027: reconcile legacy Undo/local issuance with DEC-0008; preserve history while preventing Android customer fulfillment.
3. AUD-AND-003: close the manual credential-share bypass through an owner-approved administrative export boundary without deleting export/backup capability.
4. AUD-AND-001 / RISK-0001: Room card credentials need verified at-rest protection and a safe, recoverable migration.
5. AUD-SEC-001: enforce fail-closed webhook signature verification in the actual Worker configuration boundary.
6. RISK-0016 / RISK-0020 / RISK-0023 / RISK-0027: duplicate/reclaimed webhook and ambiguous-send behavior must remain idempotent and fenced.
7. RISK-0031 / RISK-BE-CARD-ENCRYPTION-WIRING-0001 / RISK-BE-CARD-CRYPTO-WIRING-0001 / RISK-BE-CARD-KEY-LIFECYCLE-0001: no real inventory import or issuance before encryption and key lineage are verified.
8. RISK-BE-CUSTOMER-ORDER-FLOW-0001 / RISK-BE-PAYMENT-SETTLEMENT-0001 / RISK-0033 / RISK-0040: no customer issuance until the order path and payment policy are explicit and safe.
9. RISK-BE-OUTBOUND-TRIGGER-0001 / RISK-BE-CARD-DELIVERY-WIRING-0001 / RISK-0023 / AUD-BE-001 / AUD-BE-002: no live dispatch until trigger, uncertainty quarantine and delivery reconciliation are complete.

### P1 — Required reliability and recovery
- AUD-AND-005: lifecycle-aware PIN relock after owner defines timeout.
- AUD-AND-006: bounded streaming import with compatibility-preserving validation.
- AUD-AND-007: move backup CPU/crypto/JSON work off Main.
- AUD-AND-008: atomic full reset.
- RISK-0034 / RISK-0035 / RISK-0036: execute exact-SHA migration, backup replay, restore and replace-import verification.
- RISK-BE-WEBHOOK-RECOVERY-0001 / RISK-0029: safe operator recovery and complete session-writer fencing inventory.
- RISK-BE-WHATSAPP-WINDOW-0001 / RISK-0032: compliant template/media and minimized admin notifications.
- RISK-0026 (sync) / AUD-SYNC-001: implement only after both Android and Backend data-protection gates.

### P2 — Feature completion after safety gates
- RISK-0039: plan-specific 5 GB/10 GB selection and unbiased secure random selection after ingestion/sync is verified.
- Complete customer-facing archive/receipt/admin operational visibility only after owner-approved contracts.
- Release automation and cost optimization only after the safety and test evidence gates.

### Dependency constraints
- Android migration/backup recovery precedes sync.
- Backend encrypted ingestion and key recovery precede customer issuance.
- Payment policy and idempotent order creation precede self-service CONFIRM issuance.
- Unknown-send quarantine and delivery reconciliation precede autonomous dispatcher activation.
- Sync precedes plan-specific selection only insofar as centrally eligible stock must be verified; no card is centrally eligible before server acceptance.
- Test execution remains separately gated and all current outcomes remain NOT RUN / DEFERRED.

## Phase 4 first Android inventory-integrity wave — remediation status (2026-12-26)
This addendum records source changes at Android head `2f3a7e6de5009d0dfe77d4c0f3ae4f7f4ce52b30`; it supersedes no historical evidence and does not classify any item as verified.

### AUD-AND-004 — trash restore state
- Status: CORRECTION CODED / VERIFICATION PENDING.
- DAO restore queries now restore TRASH rows to ISSUED when `issuedAt` is non-null, otherwise AVAILABLE; `issuedAt` is preserved. Both single-row and restore-all paths are covered by test source.
- No schema/migration change was needed because soft-delete already retains `issuedAt`.
- Residual: test execution and review of legacy/anomalous rows remain pending.

### AUD-AND-002 — local history undo
- Status: IMPLEMENTATION ENFORCEMENT CODED / VERIFICATION PENDING.
- DAO undo now has an ISSUED-only predicate and returns affected-row count. History requires confirmation and states that the action affects local inventory only, not WhatsApp delivery.
- This does not create any Android-to-D1 sync authority. Any future sync must continue to treat local undo as non-authoritative over central issuance.

### AUD-AND-003 — credential export/share boundary
- Status: PARTIALLY MITIGATED / OWNER AUTHORIZATION MODEL OPEN.
- Category and pre-purge exports now show a warning confirmation before the OS share chooser. Existing export/share capability is preserved.
- This is not authentication or role-based authorization. The Android app has no verified admin-role gate in this source path. Do not describe export as technically admin-only until an owner-approved authorization model is designed and implemented.
- Customer delivery remains WhatsApp Backend-only under DEC-0008.

### Verification boundary
- Test source exists; tests NOT RUN. Build, Room schema generation, device checks and CI NOT RUN.
- No data was changed and no migration was added.

## Android credential export — PIN authorization boundary (APR-0010)
- Status: CODED / VERIFICATION PENDING.
- Category and pre-purge export now require the existing administrator PIN after the credential warning and before opening the Android share chooser. Missing PIN fails closed and points the owner to Settings.
- Existing PIN changes require the current PIN first; this closes the direct settings reset path that would otherwise bypass the export gate.
- Residual security risk: PIN remains four digits and its PBKDF2-derived verifier remains in SharedPreferences. TASK-0049 adds Keystore-HMAC integrity to the failed-attempt record, but this is a local access barrier, not server-side identity or role enforcement; replay of an older correctly signed record and rooted/process-instrumented devices remain outside the protection guarantee. The PIN hash remains susceptible to offline enumeration if extracted.
- Customer delivery is unaffected and remains Backend/WhatsApp-only. No PIN is requested for automated customer fulfillment.
- Verification: build, UI tests, device test and manual export scenarios NOT RUN. Keep the finding unverified until evidence is collected.

## APR-0010 follow-up — export payload handoff defect corrected in source
- Initial PIN-gate code cleared the pending export payload before PIN success, preventing successful sharing. Corrected in Android commit 780d1823645910fe7121414f51c24b3157c2bf24 by retaining a separate pending payload and clearing it on success/cancel/missing PIN.
- Source-level control-flow inspection confirms the intended handoff; runtime verification remains NOT RUN.
- PIN detail correction: SettingsRepository derives the four-digit PIN hash with PBKDF2-HMAC-SHA256 at 120,000 iterations and stores the result in SharedPreferences. TASK-0048 adds persistent throttling in the same preference store; Android Keystore/HMAC binding remains unimplemented.
- Status remains CODED / VERIFICATION PENDING, not VERIFIED.


## RISK-AND-PIN-THROTTLE-001 — PIN attempt throttling and local state integrity
- Component: Android / PIN authentication / local credential export and app-unlock gates.
- Severity: MEDIUM. Status: SOURCE MITIGATED / VERIFICATION PENDING; not closed.
- Android branch: `android/room-v2-backup-v3`; task checkpoint head: `f384d7310b3f9ad43eb4f8cba21e1262532899a0`; PR #3 remains Draft/open/unmerged.
- Progressive throttling from TASK-0048 remains: fifth consecutive wrong PIN starts 30 seconds; subsequent failures after expiry escalate to 60/120/240/480/600 seconds. Active cooldown rejects attempts without incrementing the count; correct PIN/new PIN resets the count; no permanent lockout is encoded.
- TASK-0049 adds a dedicated Android Keystore HMAC-SHA256 key alias, separate from the AES card-password key. A versioned fixed-length record authenticates failed-attempt count, elapsedRealtime deadline, BOOT_COUNT and sequence. The record and MAC are committed together; legacy unsigned TASK-0048 fields are removed in the same commit.
- Missing/modified record or MAC, or a missing key while a signed record remains, is handled as tampering/key loss and enters a bounded 600-second fail-closed recovery wait. A permanently invalidated HMAC key is replaced only while persisting this fail-closed recovery state; if the platform cannot delete/recreate the key, the process-local fallback remains. Legacy active/suspicious unsigned state is migrated conservatively to the maximum wait. If Keystore/SharedPreferences persistence is unavailable, the current process uses a 600-second in-memory fail-closed fallback; process death during persistent storage failure cannot be covered by that fallback.
- Reboot handling still uses BOOT_COUNT to re-arm the active tier. If BOOT_COUNT is unavailable (-1), powered-off elapsed time cannot be reconstructed reliably.
- Important guarantee boundary: HMAC detects modification of the stored record but does NOT prevent rollback/replay of an older record that still has a valid MAC. The sequence is authenticated but is not anchored to a hardware monotonic counter. Standard Android Keystore does not expose a general rollback-resistant monotonic counter for this purpose. Do not claim full anti-rollback protection.
- Threat-model limits: a rooted device or process instrumentation that can invoke the app's Keystore key can still ask the app to authenticate attacker-chosen state; clearing both app preferences and the installation Keystore key (for example, full app-data reset/reinstall) is indistinguishable from a fresh install. Keystore hardware backing varies by device. The four-digit PIN PBKDF2 verifier remains susceptible to offline enumeration if extracted. The TASK-0049 HMAC currently authenticates the attempt-state record only; it does not bind the separate `saved_pin` verifier value, so replacement/removal of that verifier remains a separate integrity/recovery gap and must not be described as solved.
- No Room schema, inventory, backup payload, Android UI flow, Backend, or WhatsApp behavior was changed. Existing PIN call sites and cooldown tiers remain.
- Tests NC-AND-AUTH-007..016 are source-written/updated and NOT RUN; NC-AND-AUTH-017 adds an Android Keystore instrumentation source test for sign/verify, tamper rejection, non-exportability and missing-key re-creation; it is also NOT RUN. No build, Keystore runtime, Robolectric, UI, emulator/device, PowerShell, CI, backup/restore or performance verification was performed under APR-0012. The instrumentation test is written but not executed.
- Required follow-up: separately authorize targeted PIN repository tests and a physical-device Keystore test covering key creation, sign/verify, app restart, key loss/invalidation and persistence failure. A replay/rollback claim requires a separately designed platform-supported anchor; do not attempt a software-only sequence counter and describe it as anti-rollback.

## AUD-AND-001 / RISK-0001 — Android Room password-at-rest encryption checkpoint (APR-0011)
- Status: CODED / VERIFICATION PENDING — NOT CLOSED.
- Android branch: android/room-v2-backup-v3; source commit: 2a92f2b3c308d004fb870ae22780681fe532324a; Android PR #3 remains Draft/open/unmerged.
- Room card passwords now map to BLOB ciphertext using AES-256-GCM with an Android Keystore per-install key. Each ciphertext authenticates the immutable card stableId as AAD; cross-card ciphertext substitution is rejected by the CardEntity accessor.
- Room schema version is 3. The v2→v3 migration rebuilds only the cards table and preserves card/category IDs, stable UUIDs, names, plans, statuses, timestamps, foreign keys and indexes. Existing v1 installs use the non-destructive v1→v2→v3 chain.
- Migration verifies each encrypted value and row count and checks foreign keys. SQLite secure_delete is enabled before dropping the old table; the first-open callback truncates WAL and VACUUMs once to reduce ordinary plaintext remnants.
- Existing encrypted portable backup v3 remains passphrase-based and unchanged. Legacy v2 plaintext backup import remains behind the existing explicit warning and is encrypted on local Room insertion. AndroidManifest has allowBackup=false; Keystore key material is not exported.
- Test source covers migration, rollback, BLOB storage, randomized/tamper behavior, wrong-key rejection and per-card UUID binding. All tests NOT RUN. No build, generated Room schema, device migration, restore drill, CI or runtime verification occurred.
- Required release gate: create a portable encrypted backup before upgrading a real existing installation and verify restore; run exact-SHA migration/backup tests and physical-device upgrade/restore; independently review generated Room schema and migration.
- Residual risks: Keystore key loss while the DB survives makes local ciphertext unreadable; recovery depends on the encrypted portable backup and passphrase. Hardware-backed Keystore support varies by device. Key rotation/escrow is not implemented. secure_delete/WAL checkpoint/VACUUM do not guarantee forensic erasure from flash wear-levelled media. Plaintext remains transiently in application memory and in the intentional owner-PIN-gated manual export path.
- Do not mark AUD-AND-001 or RISK-0001 resolved until the exact-SHA test and recovery evidence gates pass.

## REV-AND-001 — First-open cleanup runs on fresh databases
- Severity: P2 reliability/performance; status OPEN.
- Evidence: CardsDatabaseCallback.onOpen checks a SharedPreferences flag and, when absent, executes PRAGMA wal_checkpoint(TRUNCATE) and VACUUM. The onCreate path does not mark a fresh database as already clean, so new installations also perform this cleanup.
- Impact: avoidable work on first database open; if checkpoint reports busy/error, the callback throws and can prevent Room from opening.
- Mitigation: distinguish onCreate from an upgrade of an existing plaintext database; test fresh install, upgraded database, zero-row database, and checkpoint-busy behavior. Do not weaken cleanup of legacy plaintext remnants without a safe alternative.
- No fix applied; source review only.

## REV-AND-002 — Generated Room schema snapshots missing
- Severity: P1 release gate; status OPEN.
- Evidence: KSP schemaLocation is configured to app/schemas, but no generated Room schema JSON appears in the current Android PR branch tree/file list.
- Impact: migration validation and review cannot be completed from source alone; generated v3 schema must match the entity and migration SQL.
- Mitigation: run authorized Gradle/KSP build at exact SHA, review generated schema and migration validation, then commit generated schema artifacts on the same PR. Do not hand-author schema JSON.

## REV-AND-003 — Migration batch-boundary coverage missing
- Severity: P2 verification; status OPEN.
- Evidence: current migration fixtures contain one/two card rows; MIGRATION_2_3 uses 256-row keyset batches.
- Impact: no test evidence covers continuation across the batch boundary or preservation of all rows over multiple batches.
- Mitigation: add a 257+ row fixture and assert exact count, IDs, stable UUIDs, status/timestamps and decryptability for every row. Test remains NOT RUN.

### Review remediation status after exact-SHA source update
- REV-AND-001: CODED / VERIFICATION PENDING. Fresh DB onCreate now marks cleanup complete; legacy upgraded DB still performs cleanup once. Checkpoint-busy path remains fail-closed and is not runtime-tested.
- REV-AND-003: TEST SOURCE ADDED / NOT RUN. 257-row fixture crosses the 256-row batch boundary and checks all persisted fields/identities.
- REV-AND-002: OPEN / RELEASE GATE. Generated Room schema JSON is still absent pending authorized KSP build.
- REV-AND-004: OPEN. No PowerShell validation, Gradle build, KSP, tests or device restore has been run.
- Exact-SHA verification batch prepared for Android commit 4d63aef786ef83c2ef2de03a64f867e3d2820cad; no execution authorized/performed.

## 2026-12-27 remediation progress — APR-0012 (source-only, NOT VERIFIED)

### Android
- AUD-AND-005: CODED / VERIFICATION PENDING. PIN-protected app now relocks on lifecycle ON_STOP; unlocked state is not persisted with rememberSaveable, so process recreation returns to locked state. Timeout policy is immediate-on-background. Lifecycle/device behavior NOT RUN.
- AUD-AND-006: CODED / VERIFICATION PENDING. TextFiles.readTextFromUri streams with an 8 KiB buffer, rejects inputs above 10 MiB, and rejects malformed/unmappable UTF-8. ViewModel reports read failure through import summary. Compatibility/boundary checks NOT RUN.
- AUD-AND-007: CODED / VERIFICATION PENDING. SettingsViewModel moves backup JSON/crypto calls to Dispatchers.Default. Responsiveness/performance NOT measured.
- AUD-AND-008: CODED / VERIFICATION PENDING. Full reset now calls a single Room @Transaction wrapper deleting cards before categories; UI no longer reports success when reset throws. Rollback NOT tested.
- No finding is VERIFIED. Room schema unchanged by these changes.

### Backend
- AUD-SEC-001: CORRECTION CODED / VERIFICATION PENDING. Unspecified APP_ENV now defaults to production; Worker fetch validates runtime configuration and production-safe constraints before routing. Tests/config runtime NOT RUN; deployment environment values remain UNKNOWN.
- New source finding during review: loadContext omitted conversation_sessions.last_event_id even though commitConversationEvent uses it in unchanged-session compare-and-set and completion checks. Corrected by selecting s.last_event_id AS last_event_id in commit d695621db2b6ede5925377188ce37f5c0634a5e6. Source-only; no D1 concurrency evidence. Track under RISK-0029 until exact-SHA tests.
- AUD-BE-002 remains OPEN: unmatched provider status callbacks can be acknowledged without a durable reconciliation workflow.
- RISK-BE-OUTBOUND-TRIGGER-0001, RISK-BE-CUSTOMER-ORDER-FLOW-0001, RISK-BE-CARD-CRYPTO-WIRING-0001, RISK-BE-CARD-ENCRYPTION-WIRING-0001, RISK-BE-CARD-DELIVERY-WIRING-0001, RISK-BE-WHATSAPP-WINDOW-0001, RISK-BE-WEBHOOK-RECOVERY-0001, RISK-BE-CARD-KEY-LIFECYCLE-0001 remain OPEN/BLOCKED.
- RISK-BE-PAYMENT-SETTLEMENT-0001 remains OWNER DECISION REQUIRED. A payment-method claim is not settlement proof; do not issue a customer card based on an assumed payment rule.
- RISK-BE-ADMIN-CREDENTIAL-EXPOSURE-0001 remains OWNER POLICY REQUIRED. Do not wire credential-bearing admin notifications without approved recipient and data-minimization policy.
- No tests/build/CI/D1 operation/deployment/WhatsApp send occurred.


## 2026-12-27 — Backend PR #7 current-head re-review (source inspection only)

- Exact source reviewed: Backend PR #7 branch `feat/backend-reconcile-gravity-2026-12-26`, HEAD `4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c`.
- Files re-opened at that exact branch head: `backend/src/index.js`, `conversation_transaction.js`, `conversation.js`, `orders.js`, `outbound.js`, `outbound_dispatcher.js`, `card_cipher.js`, `card_delivery.js`, `delivery_status.js`, `whatsapp_cloud_api.js`, migrations 0001 and 0003–0006, and `wrangler.toml.example`.
- Current-head findings (reconfirmed):
  1. **RISK-BE-CUSTOMER-ORDER-FLOW-0001 / RISK-0033:** `planConversation` stores the customer in `CONFIRM`, but has no CONFIRM handler that reserves/issues an order; a subsequent message falls through to the generic START response. `confirmOrder` is only exposed through an admin-protected HTTP route. Payment settlement policy remains owner decision; no issuance change is authorized by this review.
  2. **RISK-0012 / RISK-0028 / RISK-BE-OUTBOUND-TRIGGER-0001:** `index.js` has a fetch handler only, does not import/invoke `dispatchOutboundMessage`, and has no `scheduled()` handler. `wrangler.toml.example` has no cron trigger. Queued messages therefore have no demonstrated autonomous runtime path.
  3. **RISK-BE-CARD-CRYPTO-WIRING-0001 / RISK-BE-CARD-DELIVERY-WIRING-0001:** AES-GCM helper and card content composer exist as separate modules, but the Worker does not import/wire them; no Android-to-D1 ingestion/encrypt-before-persist path is present in the reviewed runtime. The helper alone does not establish encryption of persisted inventory.
  4. **RISK-0032:** order confirmation queues a CUSTOMER_IMAGE row, but the current Worker has no media resolver/composer/provider dispatch wiring for that image. Image delivery is not complete.
  5. **RISK-BE-WEBHOOK-RECOVERY-0001:** FAILED and legacy RECEIVED webhook events are quarantined by `claimWebhookEvent`; no admin inspection/recovery route is exposed in `index.js`. Automatic replay remains disabled, preserving duplicate safety but leaving liveness/recovery unresolved.
  6. **RISK-BE-ADMIN-CREDENTIAL-EXPOSURE-0001:** source contains an admin notification composer that formats plaintext card credentials. It is not wired into the Worker, but any future wiring must restrict recipient, minimize fields, redact logs, and require a deliberate owner-approved destination.
- Positive evidence: migration 0003 has a partial unique index on `(order_id, kind)`, so repeated order enqueue attempts are constrained to one row per outbound kind for non-null order IDs. This does not solve dispatch or delivery.
- Scope: read-only source review and governance documentation. No Android/Backend source edits, no tests/build/CI/PowerShell/runtime/device checks, no D1 access, no real WhatsApp sends, no deployment, no merge, and no paid service.
- Status: source findings CONFIRMED at the stated SHA; implementation/verification remain OPEN. Do not treat older SHAs in historical risk entries as current evidence.


### TASK-0018 source implementation update — Backend PR #7 (2026-12-27)

- Exact current source head: `7c042a3c33b773eb38f775083c84772236969dc9`.
- DEC-0009 / APR-0014 is implemented in the customer conversation source: only a fresh valid payment-method message while the session is PAYMENT_METHOD triggers automatic issuance.
- Reservation, order creation, card/order issuance, session finalization, audit, order outbound rows, customer reply outbox, and webhook completion are included in one D1 batch and guarded by the event processing token plus session revision/last_event_id.
- Stable idempotency key is derived from the provider event ID. The same event is fenced by webhook processing and cannot start a second order after PROCESSED.
- No-stock outcome leaves the card/order untouched, creates no order/outbound order rows, and returns the session to PAYMENT_METHOD for a later attempt.
- Payment method remains payment_method_claim only; no settlement is recorded.
- This is source-level mitigation only. No tests/build/CI/PowerShell/runtime/D1/device checks were run. Dispatcher, media resolution, card ingestion/encryption wiring and delivery compliance remain separate blockers.


## RISK-AND-CATEGORY-STATS-001 — Home category statistics previously materialized the full card inventory
- Component: NC-ANDROID / Data access / UI responsiveness / Sensitive-data minimization.
- Severity: P2 scalability and memory efficiency.
- Confirmed prior evidence at Android PR #3 base head `d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd`: `CardsRepository.getCategoriesWithStats()` combined `allCategories` with `allCards`, materialized every `CardEntity` (including encrypted password BLOBs and their converter values) in memory, then filtered/counts per category on the application side. Both HomeViewModel and CategoriesViewModel subscribe to this aggregate.
- Source mitigation at Android PR #3 current head `7ed774641255392e538088b20db8de3b8725b483`: Room now performs LEFT JOIN + GROUP BY + conditional aggregate counts and returns only category metadata/counts via `CategoryStatsProjection`; Repository maps the projection to the existing UI model. No schema or migration change.
- Expected effect: removes full inventory materialization and repeated per-category filtering from this statistics path. It does not by itself prove measured startup/render performance.
- Required verification: Room/KSP query validation and tests for empty category, available/issued/trash counts, multiple categories, reactive invalidation after insert/status/soft-delete/restore, and parity with previous behavior. Test/build/performance measurement remain NOT RUN.
- Status: SOURCE MITIGATED / VERIFICATION PENDING.


## RISK-AND-HISTORY-LIST-SCALING-001 — القوائم الإدارية غير محدودة الحجم (2026-12-27)

- Component: NC-ANDROID / Room queries / UI memory / sensitive inventory handling.
- Severity: P2 scalability and responsiveness.
- Evidence before mitigation at Android PR #3 SHA `7ed774641255392e538088b20db8de3b8725b483`: HistoryViewModel fetched issued-card results and filtered by category in Kotlin, so category-specific views materialized issued rows from unrelated categories. Category cards, Trash, and unfiltered issued history are also exposed as full-list Flow queries; Compose LazyColumn virtualizes row composition but does not prevent Room from materializing the full result list in memory.
- Source mitigation at Android PR #3 HEAD `4d6854fee2386cfb40279cee5f625a81a891e3cd`: history search and optional category predicate now execute in one Room SQL query; the ViewModel no longer filters the complete issued-card list in Kotlin. Deterministic secondary ordering by card ID was added. Compose lists for categories, category cards, issued history, history filters and Trash now use stable database IDs as item keys, improving item identity during list changes but not bounding Room result materialization. At Android PR #3 HEAD `dfe34481a2568026264f25c3f63255db8dde326c`, category-card, Trash, and issued-history queries now have an initial LIMIT of 100 with explicit load-more increments of 100; history and Trash expose independent full-result count flows. Room Flow reactivity is retained, and bulk restore/empty-trash/export operations remain full-set DAO operations independent of the visible-list limit.
- Residual scope: progressive LIMIT-prefix loading is not cursor paging: each increment re-queries the larger ordered prefix and memory grows if the user loads all rows. Export intentionally materializes the selected export set. No Paging 3 dependency or schema/index migration was introduced.
- Required next review: determine practical supported inventory size, inspect all list actions (delete/restore/export/undo), then design bounded keyset paging or explicit incremental loading without changing ordering, selection, bulk actions, or export completeness. Measure memory/latency only under a separately authorized verification batch.
- Status: SOURCE MITIGATED WITH PROGRESSIVE LIMIT / VERIFICATION PENDING. DAO tests are source-added but not run; no build/performance measurement run.


## RISK-AND-IMPORT-EXPORT-RESOURCE-001 — import/export work and credential materialization

- Component: NC-ANDROID / import parser / administrative export / UI responsiveness / credential exposure.
- Severity: P2 responsiveness and resource control; security exposure reduced by source mitigation.
- Confirmed at Android PR #3 pre-task head `dfe34481a2568026264f25c3f63255db8dde326c`:
  - Text import parsing was invoked directly inside the ViewModel main coroutine after the bounded file read.
  - Full category/pre-purge export rows were fetched, decrypted through CardEntity accessors and formatted into a plaintext String before the warning and administrator PIN flow completed; the pending Compose state retained the plaintext export.
- Source mitigation at Android PR #3 head `bd4a9567adaaaeb884c247edf4b4575f8fa7f8ed`:
  - Text parsing now runs on `Dispatchers.Default`.
  - Export formatting now runs on `Dispatchers.Default`.
  - Compose pending export state retains only category/export metadata. Credential rows are fetched/decrypted/formatted only after the warning and successful PIN verification, immediately before share chooser invocation.
- Preserved behavior: full category export and AVAILABLE-only pre-purge export still operate on the complete intended DAO result, not the visible list limit. Import replace/append rules remain unchanged.
- Residuals:
  - The text parser still uses whole-string line splitting and accumulates row objects; the 10 MiB input cap bounds bytes but not worst-case line/object count.
  - Full-set export still materializes all selected CardEntity rows and one complete plaintext export String. It is now post-PIN and off Main, but not streaming/keyset bounded.
  - Backup v3 export materializes the full snapshot before enforcing payload byte/count limits, then creates JSON object trees, plaintext and encrypted copies. Backup restore similarly builds a full JSON tree and import lists. The 14 MiB document reader also creates a decoded String after buffering bytes.
- Required next design: bounded line parser/row limits with explicit all-or-nothing overflow behavior; backup preflight or keyset/streaming serialization and authenticated streaming encryption; full-set export design that preserves completeness while controlling memory. Do not lower existing user inventory limits or change backup compatibility without owner approval.
- Verification: source inspection only. Tests/build/performance/RAM/device checks NOT RUN; no measured improvement is claimed.
- Status: PARTIALLY MITIGATED / VERIFICATION PENDING.


### RISK-AND-IMPORT-EXPORT-RESOURCE-001 follow-up — bounded text parser source mitigation

- Android PR #3 source head: `7ce38914b863890b465471e28e0c982c0ad8c01c`.
- The whole-string `split(Regex)` line list has been replaced by lazy `splitToSequence` iteration.
- Parser now rejects inputs exceeding 100,000 lines, any single line exceeding 64 KiB, or the parser's 10 MiB character-count bound. File input retains its separate 10 MiB byte limit and strict UTF-8 decoder.
- CategoriesViewModel catches parser/import exceptions and reports them through the existing import summary. Parsing remains on Dispatchers.Default.
- Because validation completes before `repository.importCardsBatch`, line/size rejection occurs before the replace-mode transaction can delete AVAILABLE stock. This is source-level control-flow evidence only; a failure-injection test remains NOT RUN.
- Residuals remain: up to 100,000 parsed/invalid row objects are still accumulated; export remains full-set; backup export/restore remain full-memory JSON workflows.
- Status: SOURCE MITIGATED / VERIFICATION PENDING; no runtime or memory measurement.

## RISK-AND-IMPORT-EXPORT-RESOURCE-002 — Pasted backup classifier on Android Main thread
- Component: NC-ANDROID / Backup & Restore.
- Status: MITIGATED IN SOURCE / VERIFICATION PENDING.
- Evidence at Android PR #3 branch after TASK-0027: `SettingsScreen.kt` previously invoked `BackupManager.isEncryptedBackup(restoreJsonText.trim())` directly from the UI click callback. The classifier parses JSON. Pasted text was not size-checked before this call, unlike the bounded 14 MiB file-picker reader.
- Impact: a large pasted backup could block Compose's Main thread during trimming and JSON classification, causing visible UI stalls or an ANR. The subsequent restore itself already runs on `Dispatchers.Default`.
- Source mitigation: enforce a 14 MiB character ceiling before classification; short-circuit oversized strings in `BackupManager.isEncryptedBackup`; move trim/classification to `Dispatchers.Default`; remove the repeated Main-thread trim from legacy confirmation.
- Residual: this does not make backup/restore streaming and does not reduce peak memory for accepted large files. Keep RISK-AND-IMPORT-EXPORT-RESOURCE-001 open until bounded-memory format/implementation and exact-SHA restore evidence exist.
- Required verification: `NC-AND-BACKUP-UI-001` plus responsiveness/oversize behavior on the exact Android SHA. No tests/build/device checks were run.

#### Current PR #7 revalidation after TASK-0029–0031
- Current Backend source head: `21bff48cb6d245eb133817fcf285eea95a74a9b4`.
- TASK-0029 adds authenticated, bounded, read-only `GET /api/admin/webhooks/events`; raw payload/customer text is omitted. This partially closes observability only; no replay/recovery action exists.
- TASK-0031 changes unmatched delivery-status behavior: `applyDeliveryStatus(...)=not_found` now enters FAILED quarantine rather than PROCESSED. `NC-BE-STATUS-006` covers the behavior, but is NOT RUN.
- Earlier notes in this register stating that no admin inspection route exists are historical and superseded by TASK-0029. Safe operator recovery and delivery-status reconciliation remain OPEN.
- All current source mitigations remain CODED / VERIFICATION PENDING; no tests/build/CI/D1/Worker/device checks were run.

- Follow-up TASK-0029 at Backend PR #7 SHA `6efc96dd9dac71dce81d61e6a78aecbc9fb1d4f7`: added an authenticated read-only `GET /api/admin/webhooks/events` route. It returns bounded, allow-listed status metadata and payload hashes only; it omits raw `payload_json`. Test source for auth/limit/redaction was added but not run.
- This partially mitigates the observability gap only. FAILED/RECEIVED events still have no replay/recovery operation; no event is automatically replayed. Recovery risk remains OPEN.

- Revalidated at Backend PR #7 source head `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`.
- `claimWebhookEvent` quarantines FAILED and legacy RECEIVED events; expired PROCESSING events with a token can be reclaimed using token/expiry compare-and-set.
- Conversation side effects are fenced by the PROCESSING token in the D1 batch. Non-text delivery-status path still performs audit, status update and event completion as separate operations; exceptions mark the event FAILED. Quarantined events are acknowledged without replay.
- Current Worker routes expose no operator Webhook-event inspection/recovery endpoint.
- Impact remains: transient processing failures can leave a valid inbound or delivery-status event unapplied with no supported operator recovery. This is a HIGH operational blocker, distinct from the duplicate-processing defect found on the older PR #6 path; current PR #7 has stronger claim fencing and should not be described as having the old P0 defect.
- Next safe action: implement read-only, redacted inspection first; then design event-type-specific recovery only after side-effect state is provable. Never replay ambiguous outbound send events or blindly replay a partially committed event.
- Status: OPEN / CURRENT-HEAD REVALIDATED / NO RECOVERY CODED / TESTS NOT RUN.

## TASK-0032 follow-up — delivery-status reconciliation source mitigation
- Backend PR #7 branch head: 6c30b6de11100348c1d46c83edbfad15c89c7c57.
- Added authenticated exact-event reconciliation for FAILED status.* Webhook events. It reads the stored payload internally, re-normalizes it, requires the normalized provider event ID/type to match the stored event, and requires the exact outbound provider message ID to exist.
- A single D1 batch performs monotonic outbound status update, FAILED→PROCESSED event transition, and deduplicated audit insertion. Concurrent/repeated reconciliation is fenced by the event's FAILED state. The operation is metadata reconciliation only: it never sends a message, replays an inbound webhook, or changes order/card issuance.
- Source regression NC-BE-STATUS-007 added; NOT RUN.
- Residual: raw webhook payload remains stored in message_events.payload_json under the existing retention model; this endpoint does not expose it. No retention/erasure policy or operator UI workflow has been added. D1 production batch semantics and concurrent admin requests remain unverified.
- Status: SOURCE MITIGATED / VERIFICATION PENDING; no test/build/CI/D1/Worker checks run.

## TASK-0033 — malformed/out-of-range delivery timestamp hardening
- Source fix: finite numeric timestamps that exceed the JavaScript Date range now normalize to null; malformed metadata no longer throws during status normalization.
- Added NC-BE-STATUS-008 regression. Backend SHA: e06554b6dd0bd33d7ea50bd0be897d4ddc1bad40. NOT RUN.
- The provider status itself remains processable because the delivery-status state transition does not depend on the optional provider timestamp.

## TASK-0034 — bounded FAILED conversation-event recovery
- Added a protected admin recovery operation limited to FAILED message.text events that were marked conversation-required but not committed. It verifies the exact normalized payload hash and provider event identity.
- Conditional claim requires no existing order idempotency record, outbound source-event row, or received audit row; it also refuses if a customer's session points to an event that is not provably older. Recovery attempts are capped at five and the existing fenced conversation transaction is reused.
- Tests NC-BE-WEBHOOK-RECOVERY-001/002 added; NOT RUN. Backend SHA: dbda77cf1e3ca0de0ca047ec7e51d3ff198da5d7.
- Residual: only this narrow conversation-event class is recoverable. FAILED non-conversation events, legacy RECEIVED events, expired legacy PROCESSING rows without tokens, and ambiguous outbound sends remain quarantined. The chronology guard relies on local message_events insertion order. D1 batch and concurrent admin-recovery behavior are not verified against live D1.

- TASK-0034 chronology hardening: recovery now checks later PROCESSED conversation events through conversation_customer_id, in addition to session last_event_id ordering. This closes the stale-replay gap for later messages that did not advance session revision. NC-BE-WEBHOOK-RECOVERY-003 added; NOT RUN. Backend SHA: fc6b0078529ee13f07e7ab377212afa727d0d8f9.

## TASK-0036 — backup snapshot preflight source mitigation
- Added transactional COUNT(*) preflight before materializing all card/category rows, plus compact JSON serialization. Existing version 3 payload semantics and encryption envelope are retained.
- NC-AND-BACKUP-IO-002 added; NOT RUN. Android SHA: 875b8f949b9ab7f2c7faa1d29259059a0e7086bb.
- Residual: inventories below count caps still materialize all entities, JSONObject arrays/tree, plaintext JSON, UTF-8 bytes, ciphertext and Base64 envelope. Restore still materializes the full encrypted envelope, decrypted JSON, JSONObject tree and parsed import lists. This is not streaming; large-but-under-count inventories may still pressure memory.

## TASK-0037 — backup UTF-8 preflight mitigation
- Removed pre-validation full-size UTF-8 byte-array copies from BackupManager export and restore size guards; byte counts are computed with a bounded UTF-8 scan, rejecting malformed surrogate sequences.
- NC-AND-BACKUP-IO-003 added; NOT RUN. Android SHA: 1c56ba6145a77685df674b598fc6f16d19f6175d.
- This reduces duplicate allocation only; BackupCrypto and JSONObject still materialize full plaintext/ciphertext/envelope representations. Streaming export/restore remains open.

## TASK-0038 — Android ↔ Backend inventory sync is not ready for implementation
- Android uses unique category/card stable UUIDs but local Room Long IDs; Backend uses TEXT IDs. This identity mapping is feasible but not yet implemented.
- CRITICAL credential incompatibility: Android Room password BLOB is encrypted with a per-install Keystore key and card UUID AAD. Backend expects its own v1:keyId:iv:ciphertext AES-GCM format and server key ring. Copying the Room BLOB to D1 would make credentials undecryptable; transmitting plaintext outside authenticated TLS or persisting/logging it before Backend encryption would expose card secrets.
- CRITICAL authorization gap: no device enrollment/revocable mobile credential contract or inventory-ingest endpoint was established in the reviewed Backend source. Do not embed the admin API secret in Android.
- CRITICAL state ownership gap: Android AVAILABLE/ISSUED/TRASH values cannot be copied to Backend because Backend alone owns reservation, order, issue, and delivery lifecycle. A blind overwrite could release a reserved card or erase WhatsApp fulfillment history.
- Category/card deletion needs explicit tombstones and server-side refusal when a card has order/reservation/audit history; no such sync contract is implemented.
- Conflict semantics for same stable UUID with changed category, username, plan, or category metadata remain to be approved.
- No tests/build/CI/D1/device verification is authorized or performed for this audit. No sync code has been added.
- Mitigation: keep Android local/offline behavior independent; treat this as a hard blocker. Complete enrollment, field ownership, encryption, tombstone, conflict, bounded batch and acknowledgement design before creating any endpoint or uploader.

- TASK-0038 route-scope clarification: Backend already exposes authenticated GET /api/admin/inventory, but it returns aggregate category counts only. It is not an ingest/sync API. No card-write sync route was found in the inspected router; retain the authorization and ingest gap.

## TASK-0039 — WhatsApp image and admin notification are not end-to-end
- CUSTOMER_IMAGE rows are created, and sendImage/buildImagePayload primitives exist, but scheduled due-message selection only returns CUSTOMER_TEXT. Image rows can remain PENDING indefinitely.
- The scheduled content composer only builds card text; there is no configured image asset resolver returning Meta media id or HTTPS link. Sending a guessed/unstable URL is prohibited.
- No approved image asset, upload/refresh lifecycle, ordering rule, or image-specific operational reconciliation is documented. A partially enabled image queue could accumulate pending rows without operator visibility.
- ADMIN_NOTIFICATION content composition exists, but enqueueOutboundMessages creates no admin notification row and no recipient is configured. Do not infer a recipient from customer data or embed an unapproved number.
- No real send, media upload, Cron activation, D1, or tests were performed. Keep outbound flags and Cron disabled pending owner approval and a tested staging path.

## TASK-0040 — Al-Bahri plan isolation and random selection not implemented
- Current Backend conversation omits the plan-selection state. Auto-issue SQL and reserveCard choose FIFO within category only and do not constrain cards.plan. A request could not currently guarantee the approved plan isolation.
- The feature requires uniform CSPRNG selection from AVAILABLE cards matching both category and canonical plan; Math.random, FIFO, ORDER BY RANDOM(), and modulo-biased offsets are explicitly disallowed. No bounded rejection sampling/atomic retry implementation exists.
- Orders do not preserve plan in the reviewed schema, so plan-aware idempotency and audit lineage are incomplete.
- Android CardEntity already has plan, but end-to-end Add/Edit/import/export/backup readiness has not been verified. Feature spec blocks plan implementation until Android exact-SHA backup/restore, generated Room schema, and physical-device SAF/Drive roundtrip gates close.
- Existing Android seeded floor categories must remain intact; do not replace them with a guessed interpretation of المبنى البحري. The approved model is one category plus 5 GB/10 GB plan values.
- Automatic issue on allowed payment-method declaration is approved by DEC-0009 / APR-0014; this declaration must never be treated as payment settlement evidence.
- Status: SPECIFICATION APPROVED / SOURCE GAP CONFIRMED / IMPLEMENTATION BLOCKED BY DOCUMENTED GATES. PLAN-001..015 are acceptance requirements, not individual Test IDs.
- Current-head revalidation on 2026-12-27 at Backend PR #7 HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60`: `backend/src/orders.js` blob `7a04e24913808c66c0f2a849a4a056a3685465ea` still filters only `category_id` + `status='AVAILABLE'` and uses `ORDER BY RANDOM()`; `validateReservationInput` and the existing-order idempotency comparison have no plan field. `backend/src/conversation_transaction.js` blob `feee668aef8d5966ab1656731a271caf8a6fd1cb` independently repeats category-only `ORDER BY RANDOM()` in the WhatsApp auto-issue batch; the conversation state has no plan-selection step. These are confirmed source gaps at the current head, not runtime/test findings.
- The existing conditional status claim and D1 batch are useful protections, but they do not satisfy the approved CSPRNG/rejection-sampling rule or category+canonical-plan isolation. Do not describe `ORDER BY RANDOM()` as cryptographically secure or uniformly sampled under the approved specification.


 
## TASK-0041 — Verification helper fixed in source; runtime still unverified
- Prior helper contained a duplicated appended script body and a stale hard-coded commit SHA. This could invalidate the exact-SHA verification gate.
- Prior EvidenceRoot containment check used a doubled literal backslash in its prefix, risking failure to detect a repository-local evidence subdirectory.
- Source fixes are committed to Android PR #3. Structural source inspection only; PowerShell syntax/runtime and actual path behavior have not been tested.
- The helper invokes KSP schema generation, Android unit/Robolectric tests, and debug build. Do not run it until separate owner authorization; test execution remains false/NOT_AUTHORIZED.
- Residual gate: run only after explicit authorization on a clean checkout of the exact latest Android SHA, then perform the separate physical-device Google Drive SAF save/restore roundtrip.

 
## TASK-0042 — Room schema evidence label corrected; generation not verified
- The helper previously risked reporting pre-existing schema JSON as newly generated even when KSP failed. This could lead to an invalid Room schema review.
- The source now distinguishes KSP success from failure and labels copied files UNVERIFIED whenever KSP did not succeed.
- No execution was performed; actual KSP output and generated schema remain unverified until the authorized Android batch runs.

## TASK-0043 — Reject lossy UTF-8 decoding during encrypted backup restore
- ID: RISK-AND-BACKUP-UTF8-001
- Severity: MEDIUM. Status: CODE CHANGED / VERIFICATION PENDING.
- Affected: Android PR #3, `BackupCrypto.decrypt`, `app/src/main/java/com/example/cardsmanager/data/BackupCrypto.kt`.
- Root cause: Java/Kotlin `String(byteArray, UTF_8)` uses replacement behavior for malformed byte sequences instead of rejecting them. This could silently alter authenticated plaintext before JSON validation.
- Correction: strict UTF-8 decoder configured with REPORT for malformed/unmappable input; malformed plaintext is rejected and the decrypted byte buffer is cleared in finally.
- Regression: `NC-AND-BACKUP-CRYPTO-001` constructs an authenticated AES-GCM envelope with malformed UTF-8 plaintext and expects SecurityException. Test source added; NOT RUN.
- Exact Android head: `4542c4db8fa3a7681c1ae0ba3b48c0eade294036`.
- No test/build/KSP/PowerShell/CI/device/SAF/Drive verification. Do not mark VERIFIED FIX until the authorized exact-SHA pack and physical restore gate complete.
- Other reviewed restore properties: Room v3 and legacy v2 import methods are transaction-scoped and merge-only; source review did not identify a confirmed partial-commit path. Runtime rollback remains unverified.
- Residual memory risk remains: JSON parsing, encryption/decryption, and import materialization are not streaming.

## TASK-0044 — Whole-card integrity and stock ledger acceptance
- New owner-approved invariant: random selection chooses one complete existing card record; credentials/plan/category and other linked fields must remain tied to the same stable card identity. Field-level randomization or mixing records is prohibited.
- Issuance, card-state transition, order link, and inventory movement must be atomic/idempotent. Audit must identify the card and operation without logging plaintext credentials.
- Remaining stock must be reconcilable from authoritative card states and movement history. A standalone counter must not become a second source of truth.
- Added acceptance criteria PLAN-016..019 to the Al-Bahri feature spec. Backend implementation remains blocked by Android backup/restore and secure inventory-sync prerequisites. No tests executed.

## RISK-AND-BACKUP-ENCRYPT-PLAINTEXT-001 — Temporary plaintext backup buffer was not cleared after AES-GCM encryption
- Component: Android / Backup / Cryptography.
- Severity: MEDIUM. Status: CODE CHANGED / VERIFICATION PENDING.
- Affected source: `app/src/main/java/com/example/cardsmanager/data/BackupCrypto.kt` on Android PR #3.
- Evidence at prior head `5e1a4e9072c25cf20ad9109e086f71b0fd224b9b`: `encrypt()` passed `plainJson.toByteArray(UTF_8)` directly to `Cipher.doFinal`, leaving the temporary plaintext byte array without an explicit clearing path.
- Correction at head `3ef0cf270095ce5071cf0683e25bb5c490f0c1da`: retain the UTF-8 bytes in `plaintextBytes`, call `doFinal` inside `try`, and clear the byte array with `fill(0)` in `finally`, including when encryption throws.
- Source verification: the updated file was re-fetched from GitHub; blob SHA `f20aea4a7d55ce1b1a302243ce316ced00f2153b`; the explicit clearing path is present and the inline allocation call is absent.
- Limits: the input `String` and the full JSON/crypto representations remain managed in memory and cannot be zeroed by this byte-array cleanup. This is not streaming backup encryption and does not establish forensic erasure.
- Existing round-trip/tamper/UTF-8 test sources remain NOT RUN. No new test was added specifically for memory zeroization; source inspection is not runtime evidence.
- No Android build, KSP, Robolectric, PowerShell, CI, device, SAF/Drive, or performance verification. APR-0012 remains in force; no tests/build/CI were run.


## RISK-AND-VERIFY-ENV-001 — APR-0018 execution environment unavailable
- Component: Android verification / Room / backup and restore.
- Owner approval APR-0018 is active for a narrow exact-SHA test set, but the current execution runtime has Java 21 only; no Gradle executable, no repository-root Wrapper, no Android SDK, no adb, no physical device/emulator, and no local Android checkout.
- Impact: authorized tests and physical-device roundtrips cannot currently execute. This is an environment blocker, not a code/test failure.
- Status: OPEN / BLOCKED. All APR-0018 IDs remain BLOCKED / NOT RUN; no PASS/FAIL evidence exists.
- Mitigation: provide clean exact-SHA checkout, compatible Gradle/Android SDK and isolated physical Android device; use dummy inventory only. Revalidate branch/head/clean state and toolchain before execution. Do not use GitHub Actions, CircleCI, PowerShell, full packs, or a simulated substitute for SAF/Drive device testing.


### TASK-0052 source-readiness follow-up — canonical plan values and inventory evidence
- Android PR #3 at `f384d7310b3f9ad43eb4f8cba21e1262532899a0` stores `CardEntity.plan` as optional/free-text String. Add Card UI accepts arbitrary optional text; import parser accepts an arbitrary third field/default; repository trims but does not validate against canonical `5 GB` / `10 GB` allow-list. Backup source serializes/restores the value, but runtime preservation is unverified.
- Backend D1 schema has `cards.plan`, but current orders and conversation sessions do not persist the selected plan. Both current reservation paths remain category-only; exact current Backend SHA is `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- Actual D1 inventory values were not queried. Existing values (including blanks, aliases such as 5GB/5 GB, case/whitespace variants, and per-plan counts) are UNKNOWN. Any normalization requires a measured inventory report and an approved mapping; do not guess or bulk rewrite.
- This finding strengthens the existing Android plan-readiness and sync gate. Backend source changes remain BLOCKED until the feature specification's Android backup/restore/schema/physical-device gate, Android canonical-plan readiness, and secure inventory-sync prerequisites are closed or explicitly changed by a separate owner decision.
- No source, schema, data, tests, build, CI, D1, device, or WhatsApp operation was changed or run.


### TASK-0053 — Current-head Android plan and sync readiness revalidation
- Exact Android HEAD: `f384d7310b3f9ad43eb4f8cba21e1262532899a0`; exact Backend HEAD: `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- Android plan readiness remains OPEN: Add UI accepts optional free text; parser accepts arbitrary third-field/default plan; repository trims but does not enforce canonical `5 GB` / `10 GB`. Backup source preserves plan values, but generated Room schema and physical restore remain unverified. Do not normalize unknown local values without an inventory report and owner-approved mapping.
- Android sync client is not implemented in the reviewed source tree. The manifest explicitly omits INTERNET permission; Retrofit/OkHttp dependency declarations alone do not establish an active sync path.
- Credential boundary remains CRITICAL: Room AES-GCM BLOB uses a per-install Android Keystore key and AAD prefix `NetCards++:cards.password:v1:`; Backend expects its separate versioned text envelope and server key ring with different AAD. No direct BLOB upload is safe or compatible. A controlled authenticated re-encryption protocol is required.
- Backend inventory API gap remains CRITICAL: `GET /api/admin/inventory` returns category aggregates only; no card ingest/sync write route or device enrollment/revocation contract was found. Never place the admin API secret in Android.
- Ownership and lifecycle gaps remain CRITICAL: Android local status values cannot overwrite Backend reservation/order/delivery states. Tombstones, server-side deletion guards, same-UUID changed-content conflict rules, idempotent batch semantics and durable acknowledgements are not implemented.
- No live D1 inventory was queried. Existing card plan spellings, blanks, aliases and counts remain UNKNOWN. No data mapping or bulk normalization is authorized.
- Required mitigation: keep Offline Android independent; close APR-0018 backup/restore and Room-schema evidence; approve canonical plan handling; then approve device enrollment, field ownership, encryption transfer, tombstones, conflict policy, idempotent batches and acknowledgements before any sync code.
- Status: OPEN / BLOCKED / SOURCE-RECONFIRMED. No tests, build, KSP, device, D1 or runtime verification was performed.
