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
- Status: OPEN (reported)
- الوصف: لم يثبت وجود trigger تلقائي موثوق للطابور.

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



## RISK-0007 — Random whole-card selection verification
- Component: NC-BACKEND.
- Status: OPEN / CODE CHANGED / VERIFICATION PENDING.
- The pre-repair `reserveCard` query selected the oldest AVAILABLE card using FIFO ordering, conflicting with the owner's approved random whole-record selection requirement.
- PR #7 now uses `ORDER BY RANDOM()` while updating and linking one card row by its stable ID. A regression asserts the random SQL clause and verifies the selected card's username, ciphertext, plan, and ID remain from the same row.
- No tests have run on the changed SHA. Keep open until exact-SHA regression and relevant D1 concurrency behavior are validated.


## RISK-0008 — Webhook async error boundary and D1 test harness fidelity
- Component: NC-BACKEND.
- Status: OPEN / CODE CHANGED / VERIFICATION PENDING.
- Test batch TEST-0009 at SHA `32269285d1c1b7351e33bec4f1a0ed1ef11c4831` produced 4 PASS and 2 FAIL. The failures exposed missing unbound D1 `.all()` support, asynchronous webhook rejection escaping the Worker fetch try/catch, and invalid duplicate-order test seed data.
- PR #7 follow-up commits `d5b83ff`, `91d184f`, and `a690389` address those three causes without weakening the production database uniqueness constraint or webhook signature/runtime configuration.
- Candidate SHA `a6903897ff1c7fc6806af4c818b565e2796e2701` has not been tested. Keep open until exact-SHA regression batch and review are complete.

## RISK-0009 — Webhook integration test fixture integrity
- Component: NC-BACKEND.
- Status: OPEN / FIXED IN TEST SOURCE / VERIFICATION PENDING.
- TEST-0011 at SHA a6903897ff1c7fc6806af4c818b565e2796e2701 produced 5 PASS / 1 FAIL; the two failing assertions were within T02. Read-only source review confirmed the authenticated admin inspection request omitted its Bearer header and the recovery test payload sender did not match the seeded customer's provider ID.
- Commit f81573eff820e256d79063d2da4820838cf29a7e corrects both fixtures in backend/test/webhook_idempotency_integration.test.js only. Production authorization and recovery guard logic were not changed.
- Exact-SHA six-test verification remains pending. Do not close this risk until the approved test batch reaches the affected assertions and passes.

