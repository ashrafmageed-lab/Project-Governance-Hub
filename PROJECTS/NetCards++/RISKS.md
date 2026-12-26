# NetCards++ Risk Register

## RISK-0001 — Room card passwords at rest
- Component: NC-ANDROID
- Status: OPEN (reported)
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
- Status: OPEN — confirmed by source inspection, not a runtime migration test.
- Evidence: `CardsDatabase.kt` at Android main commit `1a73065e1c480bf416fd1041f95e023f4c814473`; Room version 1, `exportSchema=false`, and `fallbackToDestructiveMigration(dropAllTables = true)`.
- Impact: an unsupported schema upgrade can drop user tables and card inventory.
- Required action: review migration policy and introduce non-destructive migration coverage before any schema upgrade; preserve old database fixtures and prove restore. No code change made in this inventory step.

## RISK-0008 — Backup encryption path not verified end-to-end
- Component: NC-ANDROID
- Status: OPEN — partial source evidence; final export/share path not yet audited.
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

## RISK-0012 — Outbound Dispatcher has no autonomous trigger
- Component: NC-BACKEND.
- Status: OPEN — confirmed by PR #6 diff review.
- Evidence: Dispatcher implementation is modified, but Worker entrypoint has no scheduled() handler or Queue consumer/trigger wired to claim and dispatch due messages.
- Impact: outbound messages can remain PENDING indefinitely; the WhatsApp journey is not operationally complete.
- Required action: implement a reliable Cloudflare scheduled/Queue trigger with lease, backoff, bounded batch size, idempotent attempts, and WHATSAPP_SEND_ENABLED=false default. Do not enable real sending.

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
