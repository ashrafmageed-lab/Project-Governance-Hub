# NetCards++ Risk Register

## RISK-0001 — Room card passwords at rest
- Component: NC-ANDROID
- Status: OPEN (reported)
- الوصف: لم يثبت تشفير كلمات مرور الكروت داخل Room.
- المعالجة: تصميم تشفير وترحيل آمن مع الحفاظ على البيانات واختبار الاستعادة.

## RISK-0002 — Stuck webhook PROCESSING
- Component: NC-BACKEND
- Status: OPEN (partially addressed in later source; verification pending).
- الوصف: يجب ألا يؤدي استرداد حدث PROCESSING بعد توقف Worker إلى تداخل عامل قديم وجديد أو تكرار side effects.
- Read-only review: the older branch path returns duplicate/inProgress for an existing PROCESSING event, preventing replay but potentially leaving it stuck. PR #7 documents newer fenced recovery work; exact-head behavioral tests and crash/recovery evidence remain pending.

## RISK-0003 — Ambiguous WhatsApp send
- Component: NC-BACKEND
- Status: MITIGATING (code reported; unverified)
- الوصف: قد تقبل Meta الرسالة ثم تضيع الاستجابة؛ إعادة الإرسال قد تكرر تسليم بيانات الكارت.
- المعالجة: UNKNOWN/quarantine وتسوية إدارية واختبارات lost response.

## RISK-0004 — Outbound dispatcher trigger
- Component: NC-BACKEND
- Status: OPEN / SCHEDULED HANDLER CODED, NOT ACTIVATED.
- الوصف: يوجد الآن Worker `scheduled()` ومعالج bounded dispatcher، لكن `wrangler.toml.example` يبقي Cron معلّقًا، كما أن `WHATSAPP_SEND_ENABLED` و`OUTBOUND_DISPATCH_ENABLED` مضبوطتان على false. لا يوجد تشغيل تلقائي فعلي مثبت، ولا يجوز تفعيل Cron أو الإرسال دون موافقة المالك واختبار staging.

## RISK-0005 — Test evidence gap
- Components: NC-ANDROID and NC-BACKEND.
- Status: OPEN (updated 2026-12-27).
- TEST-0006 remains PASS 6/6 only on SHA `924b3b1ae11187cb7792dc3c81b417edaa47995e`.
- PR #7 pre-repair SHA `fc6b0078529ee13f07e7ab377212afa727d0d8f9` produced PASS 1 / FAIL 5; four Python checks stopped before assertions due Windows SQLite temporary-file handling.
- Harness and source-test corrections were committed through `32269285d1c1b7351e33bec4f1a0ed1ef11c4831`, but TEST-0008 is NOT RUN. No new validation evidence exists yet.
- Android build/Robolectric/backup-restore, broader integration and end-to-end tests, and production-like WhatsApp scenarios remain unverified. The earlier local evidence has not been independently inspected in the Governance Hub.
- Do not close this risk based solely on TEST-0006 or source changes.

## RISK-0006 — Historical claims not revalidated
- Component: Governance
- Status: OPEN
- الوصف: بيانات التنفيذ السابقة منقولة من ملخص محادثة وتحتاج مراجعة GitHub.



## RISK-0007 — Random whole-card selection across every issuance path
- Component: NC-BACKEND.
- Status: CODE CHANGED / REGRESSION ADDED / VERIFICATION PENDING.
- `orders.js::reserveCard` already uses `ORDER BY RANDOM()` and has a regression checking card ID, username, ciphertext, and plan remain linked to one stored row.
- Owner-approved PR #7 implementation commit `6aae5c8fb922811f5c350f8de8cd049fcf7c8b6b` changes the actual WhatsApp self-service path in `conversation_transaction.js::commitConversationEvent` from FIFO ordering to `ORDER BY RANDOM()` inside the existing atomic UPDATE-by-selected-card-ID flow.
- Added regression `WhatsApp automatic issuance randomly selects one whole available card record atomically` in `backend/test/webhook_idempotency_integration.test.js`. It exercises `commitConversationEvent`, asserts the random selector is used and FIFO is absent, then checks the issued order's card ID, username, ciphertext, plan, status, and order linkage all belong to the same row; it also checks one issued card, two remaining available cards, one order, and the paired outbound rows.
- Final implementation branch head: `b2e8cfd3e0ca2304f18fcd57053fa51dd898a455`.
- The new regression and all existing tests are NOT RUN on this SHA. Keep this risk open until an owner-authorized exact-SHA test batch passes and the D1 concurrency implications are separately reviewed. No merge, deployment, D1 operation, Cron activation, or real WhatsApp send is authorized.


## RISK-0008 — Webhook async error boundary and D1 test harness fidelity
- Component: NC-BACKEND.
- Status: OPEN / CODE CHANGED / VERIFICATION PENDING.
- Test batch TEST-0009 at SHA `32269285d1c1b7351e33bec4f1a0ed1ef11c4831` produced 4 PASS and 2 FAIL. The failures exposed missing unbound D1 `.all()` support, asynchronous webhook rejection escaping the Worker fetch try/catch, and invalid duplicate-order test seed data.
- PR #7 follow-up commits `d5b83ff`, `91d184f`, and `a690389` address those three causes without weakening the production database uniqueness constraint or webhook signature/runtime configuration.
- Candidate SHA `a6903897ff1c7fc6806af4c818b565e2796e2701` has not been tested. Keep open until exact-SHA regression batch and review are complete.

## RISK-0009 — Webhook integration test fixture integrity
- Component: NC-BACKEND.
- Status: OPEN / TEST FIXTURE CORRECTIONS COMMITTED / VERIFICATION PENDING.
- TEST-0011 at SHA a6903897ff1c7fc6806af4c818b565e2796e2701 identified the initial missing Bearer header and mismatched sender/customer IDs.
- Commit f81573eff820e256d79063d2da4820838cf29a7e corrected those two fixtures. TEST-0012 then showed test #83 passing but exposed a second missing Authorization header on the status=UNKNOWN request, which expected 400 but received 401 because the route authenticates first.
- Owner authorized a test-only correction. Commit 2d66d329516f20a7df0492217629472955b7e865 adds the Bearer header to that invalid-status request and preserves the separate unauthenticated 401 assertion. No production code changed.
- TEST-0013 at SHA 2d66d329516f20a7df0492217629472955b7e865 is NOT RUN. Keep this risk open until the exact-SHA test batch passes and the evidence is reviewed. Do not weaken production authentication.



## RISK-0010 — Customer image and outside-window template delivery incomplete
- Component: NC-BACKEND / WhatsApp.
- Status: OPEN / PARTIALLY CODED.
- Auto-issuance creates both CUSTOMER_TEXT and CUSTOMER_IMAGE rows, but `listDueOutboundTextMessageIds` selects only `kind = 'CUSTOMER_TEXT'`; `runScheduledOutbound` only invokes text composition and dispatch. No image media resolver/dispatch path is wired, so CUSTOMER_IMAGE remains pending.
- The 24-hour customer service-window filter excludes messages for older customer activity. A template payload builder exists, but the scheduler has no due-template selection, template name/language configuration, template parameter composition, or template send branch. Outside-window delivery therefore remains pending rather than being sent via an approved template.
- Do not claim the requested image+text customer delivery cycle is complete. Keep outbound flags and Cron disabled until the media/template policies and tests are completed and the owner authorizes staging.

## RISK-0011 — Android inventory ingestion and card encryption lifecycle missing
- Component: NC-ANDROID / NC-BACKEND / Database.
- Status: OPEN / DESIGN AND CRYPTO PRIMITIVES ONLY.
- Current PR #7 Worker routes do not expose an Android inventory sync/ingestion endpoint. `encryptCardPassword` exists as a primitive, but the production Worker imports the decryptor only; no production card ingestion path invokes encryption or establishes ciphertext/key lineage for imported Android cards.
- Stable cross-installation card UUIDs, authenticated/versioned idempotent sync, outbox/revision/conflict/tombstone handling, Backend encrypt-on-ingest using card UUID as AES-GCM AAD, and acknowledgement before cards become AVAILABLE remain unimplemented/unverified.
- Do not populate production D1 stock manually as a substitute for the approved Android-to-Backend ownership model. No card should become eligible for WhatsApp issuance until its identity and encrypted credential are validated and acknowledged.

## RISK-0012 — Delivery status can regress from FAILED to SENT
- Component: NC-BACKEND / WhatsApp Webhooks.
- Status: **SOURCE FIXED / 3 TARGETED TESTS PASS — OPERATOR-REPORTED / RAW EVIDENCE REVIEW PENDING — OPEN**.
- Confirmed root cause: both `applyDeliveryStatus` in `backend/src/delivery_status.js` and admin reconciliation in `backend/src/index.js` allowed a late SENT event to overwrite FAILED.
- Bounded source correction on PR #7: both SENT transition guards now exclude FAILED, DELIVERED, and READ. FAILED remains unchanged when a stale SENT arrives; the status event itself can still be processed/reconciled without resending.
- Regression coverage: TEST-0019 / `NC-BE-DELIVERY-STATUS-MONOTONIC-001` adds a unit SQL guard plus normal webhook and admin-reconciliation integration cases.
- Candidate SHA: `1348d80479b7d62ef1014f73d7bce9a58bff6e60`. Source readback confirmed; TEST-0020 records three targeted cases as PASS — OPERATOR-REPORTED. Raw evidence review and independent code review remain pending, so RISK-0012 stays OPEN. Do not claim D1 runtime behavior or production readiness from this local test report.

## RISK-0013 — Administrative notification path is not connected
- Component: NC-BACKEND / Operations.
- Status: OPEN / COMPOSER ONLY.
- `composeAdminNotificationContent` and an ADMIN_NOTIFICATION branch exist in the dispatcher, but `OUTBOUND_KINDS` in `backend/src/outbound.js` accepts only CUSTOMER_TEXT and CUSTOMER_IMAGE, and the issuance transaction enqueues only customer text/image rows. No admin recipient/configuration or issuance notification enqueue path was found in the reviewed PR files.
- The expected management notification containing customer number, issued card reference/credentials, payment-method declaration, and delivery status is not established. Define a secure recipient contract and redact operational logs; never confuse a payment-method declaration with settlement.


## RISK-0014 — Conversation session last-event CAS context mismatch
- Component: NC-BACKEND / WhatsApp conversation transaction.
- Status: CODE CHANGED / REGRESSION UPDATED / NOT RUN.
- Root cause: `loadContext()` selected `s.last_event_id` inside the session row but did not expose it as `context.lastEventId`, although the session CAS reads that top-level property. For existing sessions with a non-NULL previous event ID, the CAS therefore bound NULL and could fail/retry.
- Owner approval: APR-0013, bounded implementation and regression authoring only.
- Production correction: `backend/src/conversation_transaction.js::loadContext` now returns `lastEventId: row.last_event_id ?? null`, preserving the actual previous event pointer for both session-write and non-persisting CAS paths.
- Regression: the existing stable test ID `NC-BE-AUTOISSUE-RANDOM-WHOLE-CARD-001` now seeds an existing customer, a prior PROCESSED event, and a session with non-NULL `last_event_id`; it asserts successful auto-issuance, whole-row card linkage, session revision increment, and replacement of `last_event_id` with the current event ID.
- Final implementation branch head: `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- Test remains NOT RUN. Do not infer runtime correctness from source inspection. A separate exact-SHA test authorization is required; local SQLite regression does not prove live D1 concurrency safety.

## RISK-0015 — Exact-SHA local Backend batch evidence not yet independently inspected
- Component: NC-BACKEND / QA / Governance.
- Status: OPEN / OPERATOR-REPORTED PASS / RAW EVIDENCE REVIEW PENDING.
- Owner/operator reports NC-BE-BATCH-PR7-001 ran six commands on exact SHA 21112a5a42c141529b4cf44024f6c2f79195bdf3 with PASS 6 / FAIL 0 / BLOCKED 0 / NOT RUN 0; all exit codes reported as 0.
- Reported pre/post HEAD is unchanged and working tree clean; environment and execution restrictions are recorded in TEST-0017 and TASK-0021.
- The evidence directory and its raw stdout/stderr/meta files are listed in the report but have not yet been uploaded to Governance Hub or this conversation. Therefore integrity, metadata consistency, and detailed test output remain unverified independently.
- Do not describe this batch as independently audited or evidence-corroborated until the archive is supplied and checksum/content checks are completed.
- Even after evidence review, local harness success does not prove production D1 concurrency, full WhatsApp delivery, Android synchronization, or production readiness. Keep related risks open until their own gates are satisfied.



### Evidence review update — 2026-12-27
- The archive for NC-BE-BATCH-PR7-001 was uploaded and inspected. Its ZIP integrity, contents, six metadata files, raw stdout/stderr, combined logs, T02 TAP totals, and pre/post snapshot consistency were independently checked; see TEST-0018 and TASK-0022.
- RISK-0015 is **CLOSED for the narrow issue of missing/raw evidence archive inspection**. The supplied evidence supports PASS — OPERATOR-EXECUTED / EVIDENCE-CORROBORATED on SHA `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- This does not directly witness the Windows host or rerun the commands. It does not close the separate live Cloudflare D1 concurrency, WhatsApp provider delivery, Android synchronization, or production-readiness risks.
- RISK-0007 whole-card selector and RISK-0014 previous-event CAS now have the corresponding local SQLite regression reported in T02/test #84 as PASS and evidence-corroborated; their live D1/runtime validation remains OPEN.
### RISK-0012 update — targeted regression result reported (2026-12-27)
- New classification: **OPEN / TESTS REPORTED PASS / RAW EVIDENCE REVIEW PENDING**.
- Exact SHA: `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- Owner/operator reports that all three TEST-0020 cases ran once and passed (3/3, exit 0, 7.370s, stderr empty) on a detached clean worktree at the exact SHA.
- The command and test names are recorded in TEST-0020 and TASK-0024.
- Raw logs/metadata/archive were not located for independent inspection during this documentation pass; the result is not yet EVIDENCE-CORROBORATED.
- The previous six-command batch PASS applies only to SHA `21112a5a42c141529b4cf44024f6c2f79195bdf3`; it is not evidence for this SHA.
- Keep RISK-0012 OPEN until the three-test raw evidence is reviewed and an independent code review is complete. Even then, live D1 concurrency and production Worker behavior remain separate validation gates.
- No repeat run is requested on the same unchanged SHA; no new test authorization is granted here.


### RISK-0012 evidence status addendum — 2026-12-27
- Reconciled against TASK-0024 and TEST-0020: the three targeted regressions were reported executed once on exact PR #7 HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60`, with 3 PASS / 0 FAIL and exit code 0.
- This supersedes the earlier "NOT RUN" snapshot above for execution status only; it does not change the source-fix history.
- Raw stdout/stderr, metadata, and portable archive remain unavailable for independent review. Therefore the result is **PASS — OPERATOR-REPORTED**, not evidence-corroborated.
- Keep this risk OPEN pending raw evidence inspection and independent review. Do not rerun the same three tests on the unchanged SHA solely to recreate the report.
- No exact-SHA test execution approval was found in APPROVALS.md. No new execution is authorized by this documentation correction.
- Live D1 concurrency, production Worker behavior, provider delivery, merge, and deployment remain unproven / unauthorized.
