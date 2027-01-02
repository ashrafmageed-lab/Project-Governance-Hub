# NetCards++ Execution Log

> البنود التالية منقولة من تقارير جلسات سابقة ولم تُراجع حيًا في GitHub عند إنشاء هذا السجل. لا تعتبر إثباتًا مستقلًا.

## TASK-0001 — Android PIN hardening
- Component: NC-ANDROID
- الحالة: CODE_COMPLETE (reported); tests not verified.
- PR reported: https://github.com/ashrafmageed-lab/NetCards/pull/1
- Commit reported: 14b20cfe5886673734fb709a867ea0d7b47d9a47

## TASK-0002 — Android encrypted backups
- Component: NC-ANDROID
- الحالة: CODE_COMPLETE (reported); build/restore tests not verified.
- PR reported: https://github.com/ashrafmageed-lab/NetCards/pull/2
- Commit reported: 9942d2c91dc7d3b6d4f0d483cbb0f9d39b6424ca

## TASK-0003 — Backend webhook idempotency
- Component: NC-BACKEND
- الحالة: CODE_COMPLETE (reported); tests not verified.
- PR reported: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/1
- Commit reported: 5b675bc3d4004d9a92ad28ece013ffae5425e230

## TASK-0004 — Backend ambiguous send quarantine
- Component: NC-BACKEND
- الحالة: CODE_COMPLETE (reported); tests not verified.
- PR reported: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/2
- Commit reported: 6c29994b233452366ae9940c855f3cd3c1f024e4

## TASK-0005 — تأسيس Governance Hub
- Component: Governance Hub
- الحالة: IN_PROGRESS أثناء التأسيس؛ أول ملفات الحوكمة أضيفت إلى main.
- لا يتضمن ذلك دمجًا أو نشرًا في مستودعات التطبيقات.

## VER-0002 — Initial layered test inventory (2026-12-21)
- Android repository inspected at `main`, commit `1a73065e1c480bf416fd1041f95e023f4c814473`.
- Full Android Git tree inspected: 112 entries; 6 test source files; 18 `@Test` cases (15 behavior-focused, 3 example/smoke).
- The discovered test cases and source blob SHAs are cataloged in `TEST_REGISTER.md`; no test files were changed or removed.
- Confirmed gaps: Room migration/upgrade, persistent database restart, backup/restore, real concurrent dispense, Offline/recovery, and Android↔Backend contract coverage are not represented in the discovered Android test files.
- Confirmed code-review observations for follow-up: Room version 1 with `exportSchema=false` and `fallbackToDestructiveMigration(dropAllTables = true)`; BackupManager JSON includes password fields, while end-to-end encryption path remains unverified.
- Backend default branch `master`, private. README says planning/foundation stage. The connector could fetch known documents but did not expose a complete private repository tree; inventory remains BLOCKED/INCOMPLETE, not “no tests”.
- Local execution environment: JDK 21 and Git available; Gradle absent; outbound GitHub network resolution unavailable. Android tests were NOT RUN. No PASS/FAIL claim is made.
- No Android or Backend source files were modified. No test execution, production send, or deployment occurred.
- Next: obtain a complete Backend tree (or ZIP/`git ls-files` output), finish Android backup/restore call-path review, then design missing test cases and runner packs before adding tests.

## TASK-0006 — Backend production-path and Webhook integration coverage
- Component: NC-BACKEND
- الحالة: CODE_COMPLETE (reported in Draft PR); behavioral tests NOT RUN / BLOCKED.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/3
- Branch: \`fix/dispatcher-lease-lost-outcome-2026-12-21\`
- Commit SHA: \`5c9edb5a90a131acbfcee4702eee85fd6680bd25\`
- Added production-path tests for order reservation/confirmation, outbound queue claim/result/quarantine, Dispatcher persistence ambiguity, and Worker Webhook idempotency/signature verification.
- A syntax-only \`node --check\` was performed on the new Webhook integration test file; this is not behavioral test evidence.
- All new behavioral tests remain BLOCKED/PENDING until run on an approved alternate environment and attached to this exact SHA.
- No GitHub Actions usage, no production send, no deployment, and no merge.

## TASK-0007 — Branch-chain consolidation and CI policy enforcement
- Component: NC-ANDROID + NC-BACKEND + Governance Hub
- الحالة: IN_PROGRESS.
- Backend PR chain: PR #1 \`audit/phase-1-delivery-and-webhook-safety\` → PR #2 \`security/quarantine-ambiguous-whatsapp-sends\` → PR #3 \`fix/dispatcher-lease-lost-outcome-2026-12-21\`.
- Android PR chain: PR #1 \`audit/phase-1-safety-and-data-integrity\` → PR #2 \`security/encrypted-portable-backups\`.
- Removed the proposed GitHub Actions workflow files from the active Backend and Android PR branch chains. GitHub remains in use only for source/branch/PR management.
- No branch was created for the Webhook integration tests; they were added to the existing Backend PR #3 branch.
- All five application PRs remain Draft and unmerged. Their branch chains are review dependencies, not five competing implementations.
- An Android branch \`audit-and-safety-fixes\` has no open PR association, is 7 commits ahead of \`main\`, and diverges from the current encrypted-backup branch (21 commits behind it); it adds a CircleCI config and changes backup/database files. Mark it ORPHAN/STALE for review; do not merge or delete without content review and owner approval.
- GitHub Actions is prohibited under the owner-approved protocol. No workflow execution, restart, or failure-log inspection is permitted.

## VER-0004 — Live review of Backend PR #6 (2026-12-26)
- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/6
- Head SHA: b9882904c3f20b99f4406e237c186186d880e720; base: master; Open, non-Draft, not merged at review time.
- PR #6 reports implementation of backend phases A1-A3, B1-B3, C1-C2, E1-E3 and schema version 4. Its diff includes runtime configuration integration, AES-GCM card cipher, reservation audit/idempotency changes, outbound backoff/dead-letter, batched webhook normalization, ticket image generation, admin notification, and operations retry.
- Confirmed blocking findings: (1) .github/workflows/backend-ci.yml adds automatic pull_request and push triggers, contrary to the owner prohibition; (2) processConversation returns reply previews but the webhook path does not enqueue/send those replies; (3) no Worker scheduled() or Queue consumer/trigger is wired to run the Dispatcher; (4) continuation prompt has stale baseline claims and wrongly calls Android read-only / proposes an Android copy inside Backend; (5) PR body test claims require exact-SHA evidence.
- A detailed blocking review comment was posted to PR #6 (GitHub comment ID 8096498067). A formal REQUEST_CHANGES review could not be submitted because GitHub disallows requesting changes on the PR author's own PR.
- Test reconciliation: supplied Windows output for node --test test/*.test.js reports 77 tests, 76 pass, 1 fail (META_4 retryable classification), EXIT_CODE=1; exact commit SHA is absent. PR #6 claims 77/77, but no exact-SHA artifact was independently verified. Neither result is accepted as PASS for PR #6 until tied to its exact head SHA and reproduced.
- No source code was modified by this review. No tests, GitHub Actions, deployment, or WhatsApp sends were run. No PR was merged.
- Next: remove prohibited workflow; wire reply enqueue and safe scheduled/Queue trigger; add integration tests; reconcile test evidence on exact SHA; correct continuation prompt; perform independent security/database/QA review.

## VER-0005 — Backend branch divergence review (2026-12-26)
- Component: NC-BACKEND / Governance.
- Compared master, PR #3 head, integration/reconcile-pr1-pr2-pr3-2026-12-26, and PR #6 head.
- PR #6 branch feat/phase-a-audit-hardening is 4 commits ahead of master, but diverges from fix/dispatcher-lease-lost-outcome-2026-12-21 by 4 ahead / 45 behind.
- The integration/reconcile-pr1-pr2-pr3-2026-12-26 branch is 8 commits ahead of master; PR #6 diverges from it by 4 ahead / 8 behind.
- Overlapping changed paths include backend/src/index.js, outbound.js, outbound_dispatcher.js, whatsapp_cloud_api.js, and related tests.
- A second blocking comment was posted to PR #6 (GitHub comment ID 8096551240) warning against direct merge and requiring a single canonical linear chain/reconciliation.
- Status: confirmed branch topology; no branch was rebased, deleted, closed, merged, or force-updated.

## VER-0006 — Webhook duplicate-claim regression found in PR #6 (2026-12-26)
- Component: NC-BACKEND / QA / DB.
- Evidence: PR #6 processSingleWebhookEvent reads an existing event, returns early only for PROCESSED, and otherwise proceeds; it changes FAILED to PROCESSING but does not atomically claim an existing PROCESSING event or use a lease/CAS owner token before side effects.
- Assessment: concurrent deliveries for the same providerEventId can both execute conversation processing. This risks reintroducing the duplicate side effects defect fixed in the existing PR #1 chain.
- A P0 blocking comment was posted to PR #6 (GitHub comment ID 8096566768).
- No source code was modified and no concurrency test was run in this review.

## TASK-0008 — Owner-approved continuation plan and removal of prohibited workflow (2026-12-26)
- Component: NC-BACKEND / Governance.
- Owner approval: explicit approval received to remove only `.github/workflows/backend-ci.yml` from Backend PR #6 branch; the owner also approved the previously prepared eight-discipline engineering prompt as the project execution plan and roadmap.
- Backend branch: `feat/phase-a-audit-hardening`.
- Removed path: `.github/workflows/backend-ci.yml`.
- Pre-delete blob SHA: `214e5b6baa767a63cba734f24c6d4d8de392b185`.
- Deletion commit / resulting branch head: `51e29a9521d11f2718cbe4610a00d6f99da2d739`.
- Verification: fetching the same path from the branch returned GitHub 404 NOT_FOUND; compare against master also lists the workflow as removed. No GitHub Actions were run or inspected.
- No other source file was changed in this deletion action; no PR merge, deployment, or real WhatsApp send occurred.
- Important preservation instruction: `integration/reconcile-pr1-pr2-pr3-2026-12-26` was produced using the owner's full-month Gravity quota. Treat it as a protected, high-value engineering artifact. Do not delete, overwrite, rebase, force-push, close, or discard its commits. Preserve it intact while conducting commit-by-commit and file-by-file review and extracting compatible work into the single canonical linear chain. Its value does not imply automatic acceptance of every change.
- Live comparison after deletion: integration branch is 8 commits ahead of master and contains 20 changed paths, including production-path tests and .circleci/config.yml; PR #6 branch is now 5 commits ahead of master. Integration vs PR #3 branch is diverged (6 ahead / 43 behind), so it is valuable but not yet proven to be the canonical continuation. Preserve first; reconcile only after evidence-based review.
- The approved execution plan is now recorded in ROADMAP.md and ENGINEERING_TEAM.md. Eight disciplines remain: architecture, Android, Backend, WhatsApp API, database, security, QA, and DevOps/independent review.
- Current code status remains NOT MERGED and tests NOT RUN in this task. No test PASS is claimed.

## VER-0007 — Audit of protected Gravity integration branch (2026-12-26)
- Component: NC-BACKEND / Architecture / DB / QA / Security.
- Protected branch reviewed: `integration/reconcile-pr1-pr2-pr3-2026-12-26`. No write was made to this branch.
- Live comparison: 8 commits ahead of `master`, 20 changed paths. The branch includes production-path tests, a D1-compatible SQLite harness, and a manual-only `.circleci/config.yml` whose pipeline parameter defaults to false. No CircleCI workflow was run.
- Confirmed valuable implementation: unique `orders.idempotency_key`; conditional card reservation and issue transitions; D1 batch-based confirmation that queues CUSTOMER_TEXT and CUSTOMER_IMAGE in the same batch as issue; unique order/kind outbound index; lease-bound outbound attempts/results; quarantine of uncertain delivery after lease expiry; admin dashboard without returning lease tokens.
- Confirmed incomplete product path: webhook processing only returns `replyPreview`; it does not enqueue customer conversation replies. `processConversation` has no CONFIRM command handler, so the intended WhatsApp self-service journey cannot issue an order from the conversation. The Worker export has `fetch` only; no `scheduled()` or Queue consumer invokes the Dispatcher. These are not production-complete.
- Confirmed webhook normalization limitation on this branch: `normalizeWebhookEvent` reads only `entry[0].changes[0]` and the first message/status. Multi-entry/multi-message webhook batches can therefore leave additional events unprocessed. PR #6 has a multi-event normalizer, but its changes require reconciliation rather than direct merge.
- Webhook duplicate safety: unique `provider_event_id` plus `INSERT OR IGNORE` prevents a second delivery from inserting a second PROCESSING row. However, a crash after insertion can leave the row PROCESSING indefinitely; duplicates are acknowledged as in-progress and there is no lease/recovery mechanism. This is a liveness/recovery gap, not evidence that two workers both pass the unique insert.
- Test-quality limitation: `backend/test/helpers/d1_sqlite_harness.js` implements `batch()` using one SQLite connection and `BEGIN IMMEDIATE`; its Promise.all test does not reproduce independent concurrent Cloudflare D1 requests. These tests are useful local regression tests but do not prove D1 production concurrency. No tests were run in this audit.
- Cross-branch migration collision confirmed: Gravity branch has `0004_ambiguous_delivery_quarantine.sql` (delivery_uncertain/retryable); PR #6 has a different `0004_outbound_retry_backoff.sql` (next_attempt_at/max_attempts/dead_lettered_at). Both set schema_version=4. They cannot be applied as two independent version-4 migrations. Reconcile migration history before any code integration; never rewrite an already-applied migration.
- Cross-branch security finding: PR #6 adds AES-GCM card cipher with optional AAD, but its card delivery composer calls decrypt without card-ID AAD. The encryption test proves AAD works when supplied, not that production callers bind ciphertext to the card identity. Must fix and test during reconciliation.
- Compare result: PR #6 branch is 5 commits ahead and 8 behind the Gravity integration branch; the branches diverge and overlap in index.js, outbound.js, outbound_dispatcher.js, whatsapp_cloud_api.js and tests. No direct merge/cherry-pick was performed.
- Branch SHA: the branch-search/compare connector response did not expose the exact current head SHA in this audit. Do not invent one; retrieve it from GitHub branch metadata before any SHA-bound test or transfer.
- Status: CODE REVIEW ONLY. No source code changes, no tests, no CircleCI run, no GitHub Actions, no deployment, no WhatsApp sends, no merge, no rebase, no force push, and no branch deletion.
- Next gate: preserve Gravity branch intact; identify exact head SHA; reconcile the two schema-v4 migrations and shared source files; retain the stronger multi-event webhook logic only after review; implement safe event recovery, conversation reply enqueue, CONFIRM/order path, and autonomous bounded Dispatcher trigger; then run tests on exact SHA in an approved runner.

## VER-0008 — Critical outbound/webhook regression comparison against PR #6 (2026-12-26)
- Component: NC-BACKEND / DB / Security / QA.
- Follow-up source review of PR #6 found two additional P0 blockers and one consistency defect relative to the protected Gravity branch.
- Webhook: `processSingleWebhookEvent` returns early only for PROCESSED. For an existing event it changes FAILED to PROCESSING but proceeds for existing RECEIVED/PROCESSING states; duplicate concurrent deliveries can both run side effects. This confirms RISK-0016. Review comment posted to PR #6, comment ID 8096889646.
- Ambiguous send: Cloud API client marks network failures and HTTP 408/5xx as `outcomeUnknown`, but Dispatcher maps them to FAILED and retryable=true; PR #6 outbound schema/logic lacks Gravity's `delivery_uncertain` quarantine. If Meta accepted a request but the response was lost, retry can send the same card data again. P0 blocker.
- Attempt ledger: PR #6 result handling updates outbound_messages before verifying that the exact matching CLAIMED attempt exists. A zero-row attempt update does not by itself roll back the preceding message update; the function can return lease_lost with message/attempt records inconsistent. Gravity has an EXISTS guard and tests for missing/mismatched attempts. Preserve this protection.
- Review comment posted to PR #6 (ID 8096889646). No code was changed; no tests were run; no Actions/CircleCI/deployment/WhatsApp sends occurred.
- Reconciliation rule: retain Gravity's uncertain-delivery quarantine and lease-bound attempt consistency; retain PR #6's useful multi-event normalization, backoff/dead-letter, AES-GCM, and confirmation journey only after fixing the claim/retry/AAD/migration issues. Explicitly distinguish definite provider rejection from unknown acceptance.

## VER-0008A — Gravity-based Backend reconciliation branch and outbound retry foundation (2026-12-26)
- Component: NC-BACKEND / DB / Outbound / QA.
- Protected baseline: `integration/reconcile-pr1-pr2-pr3-2026-12-26`, exact head SHA `7651def287e6d3d41fdab966d69f441c54a66dec`. The branch was not modified.
- Created working branch `feat/backend-reconcile-gravity-2026-12-26` from that exact SHA. It is a direct child of the protected baseline; no rebase, force push, or history rewrite.
- Opened Draft PR #7 targeting the protected Gravity integration branch: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7. PR #7 is not merged; initial mergeable state was false and must be rechecked after GitHub recalculates it.
- Current head SHA at this checkpoint: `11dfc70427c5990b143363a8c91d5aa4e5fcb41e`.
- Added `backend/migrations/0005_outbound_retry_backoff.sql` to avoid the conflicting schema-v4 migration names. It adds next_attempt_at, max_attempts (default 5, constrained 1–100), dead_lettered_at, retry index, and advances schema metadata to 5. Migration is additive; it does not modify inventory/order/card state.
- Updated Node D1 harness and Python retry harness to include migration 0005; added tests for schema-v5 defaults/index, exponential backoff due-time, permanent-failure dead-letter, and attempt-limit dead-letter.
- Updated `backend/src/outbound.js`: claims now respect due time, attempt limit and dead-letter state; explicit retryable failures use exponential backoff (30 seconds base, capped at 30 minutes); permanent/exhausted failures are dead-lettered; UNKNOWN remains delivery_uncertain and is not retried; result writes still require the matching CLAIMED attempt and lease.
- Commits: migration `20981dd00cb184cc1e1bc664a6bd323e61f3cb63`; Node harness `af32b3e8509e7a66d03d8edb46b7aff81edc42f6`; schema tests `b9a4d8c291bf312c7e0f2770020893802481fc25`; outbound retry logic `ac67cf7c23f2591fedd7829d3adb414cf7a75e8d`; Python harness `7a4d0ae71ae7df5735be6fab028f8d0b9050e70f`; retry tests `11dfc70427c5990b143363a8c91d5aa4e5fcb41e`.
- Verification: live compare confirms 6 commits ahead of protected baseline, 0 behind, 5 changed files. Source diff was reviewed. Tests were added but NOT RUN. No CircleCI, GitHub Actions, deployment, WhatsApp sends, or merge.
- Remaining scope: integrate dead-letter/next-attempt data into operations views; reconcile Webhook multi-event handling and safe claim/recovery; implement idempotent conversation reply queue and customer CONFIRM path; connect Dispatcher to a bounded scheduled trigger; port card cipher with mandatory card-ID AAD; run exact-SHA test batch in an approved environment.

## VER-0009 — Multi-event Webhook normalization and guarded per-event processing (2026-12-26)
- Component: NC-BACKEND / WhatsApp API / Idempotency / QA.
- Continued on the same working branch and Draft PR #7; protected Gravity baseline remains unchanged.
- Added `normalizeWebhookEvents` in `backend/src/whatsapp.js` to enumerate every message/status across entries and changes. Event payload hashes are based on each individual provider event, not the enclosing webhook batch, so a message redelivered in a differently composed batch remains the same event.
- Updated Worker webhook receive path to process events sequentially. Each new event is inserted with `INSERT OR IGNORE` and status `PROCESSING` in one unique-key claim; duplicates in PROCESSING/PROCESSED do not repeat side effects; legacy RECEIVED and FAILED rows remain quarantined; payload-hash conflicts return 409.
- Added integration tests for two messages in one batch and for redelivery of the same message in a different batch composition.
- Latest branch head: `b0c07e56d26d3fef95b063098c9e72c92bfd51d9`. Compare against protected baseline: 9 commits ahead / 0 behind, 8 changed files.
- Updated Draft PR #7 title/body and verified GitHub now reports mergeable=true; it remains Draft, open, and not merged.
- Tests remain NOT RUN. No CircleCI, GitHub Actions, deployment, WhatsApp sends, or production changes.
- Important remaining liveness gap: a worker crash after claiming an event can leave PROCESSING indefinitely. This patch intentionally does not reclaim it; safe recovery needs fencing/checkpoints so a stale worker cannot commit side effects after another worker takes over.

## VER-0010 — Dead-letter visibility added to operations dashboard (2026-12-26)
- Component: NC-BACKEND / Operations / QA.
- Updated `operations.js` summary and message listing to expose `dead_letter_messages`, `max_attempts`, `next_attempt_at`, `dead_lettered_at`, and `isDeadLetter`; added optional `deadLetter=true` filter.
- Updated Worker operations messages route to pass the filter.
- Updated dashboard to display dead-letter count, next retry time, and dead-letter status. No manual requeue or send action was added.
- Updated Python operations regression harness to apply migration 0005 and include a dead-letter record in expected metrics.
- Latest working branch SHA: `84bfcd473ebf18152f7e1d29be8c14b2da90ae1a`; compare to protected Gravity baseline: 13 commits ahead / 0 behind, 11 changed files.
- Draft PR #7 remains open, Draft, mergeable=true, not merged; target/base SHA remains Gravity `7651def287e6d3d41fdab966d69f441c54a66dec`.
- Tests remain NOT RUN. No CI runner, CircleCI, GitHub Actions, deployment, or real WhatsApp send used.

## VER-0011 — Card-bound AES-GCM and lease-bound delivery composers (2026-12-26)
- Component: NC-BACKEND / Security / WhatsApp delivery / QA.
- Added `backend/src/card_cipher.js`: versioned AES-256-GCM format, key ID, IV, key-ring lookup for rotation, and mandatory card ID AAD on both encrypt and decrypt. Missing card ID fails closed; wrong card ID/key returns a stable decryption error.
- Replaced the older Gravity `card_delivery.js` helper with the stronger lease-bound customer/admin composers from PR #6, corrected to select `c.id AS card_id`, require the card ID, and pass it as AAD to the decryptor. Both paths require matching outbound lease and ISSUED order/card state.
- Added card cipher tests for wrong-card substitution, mandatory AAD, key rotation, malformed ciphertext and invalid key length; updated card delivery tests for customer/admin composers and missing card ID. Added card_cipher.js to syntax-check command.
- Latest branch head: `2c29cab78158408ed8a84b79e8de417a5bd54193`; 20 commits ahead / 0 behind Gravity, 16 changed files. PR #7 remains Draft/open/mergeable and not merged.
- Tests NOT RUN. Encryption/decryption helper is not yet connected to a card import/seed path or autonomous Dispatcher. Existing stored ciphertext format/key lineage must be inventoried before enabling this decryptor in a live send path.
- No CI, deployment, real WhatsApp send, or merge.

## TASK-0009 — Atomic conversation reply outbox and fenced Webhook recovery (2026-12-26)
- Component: NC-BACKEND / Architecture / DB / WhatsApp API / QA.
- Backend PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7
- Working branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Gravity base remains unchanged at `7651def287e6d3d41fdab966d69f441c54a66dec`.
- Implemented additive migration `0006_atomic_conversation_outbox.sql`: event processing token/lease/attempt metadata; conversation-required/commit markers; session revision and last-event fence; outbound reply body/source-event ID with unique source-event index; database trigger that rejects PROCESSED for a conversation event unless its session and reply outbox row exist.
- Added `conversation_transaction.js`: atomically claims new Webhook events, reclaims only expired v6 PROCESSING rows with a valid prior token, fences stale workers by token, calculates session transitions, and commits customer/session/reply/audit/event completion in one DB batch. Session revision plus `last_event_id` guards concurrent messages, including initial-session creation.
- Legacy PROCESSING rows without v6 lease metadata remain in-progress/quarantined; no blind recovery is attempted.
- Updated outbound claim projection and Dispatcher text-input fallback so queued conversation reply bodies are available to the existing outbound processing boundary. This does NOT wire an autonomous Dispatcher trigger.
- Updated `confirmOrder` to increment the session revision and clear the last-event fence when it moves CONFIRM to COMPLETED, preventing a stale conversation writer from overwriting order completion.
- Added regression cases for conversation reply persistence, duplicate reply prevention, expired fenced-event recovery, legacy PROCESSING quarantine, and order-completion session revision.
- A minimal isolated SQLite DDL/trigger smoke check was executed for the new migration shape; it is not a full migration-chain test and is not a project test-suite PASS.
- Follow-up hardening expires a deferred claim after bounded session-CAS retries so a provider retry can reclaim it without waiting for the original lease.
- Full project tests, `npm run check`, D1 production concurrency, and real WhatsApp dispatch were NOT RUN. No CircleCI or GitHub Actions execution.
- Latest Backend head at this checkpoint: `91acf555586811e5f3e876147e3f28ee70bb8516`. PR #7 remains Draft/open/unmerged; no deployment or real sends.
- Remaining: review full diff, run exact-SHA test batch in an approved local runner, implement WhatsApp CONFIRM→reservation/issuance with idempotency, then design bounded autonomous Dispatcher scheduling. Preserve Gravity and keep sending disabled.

## TASK-0010 — Customer CONFIRM / reservation / issuance path audit (2026-12-26)
- Backend repo: `ashrafmageed-lab/netcards-whatsapp-automation`.
- Reviewed PR #7 branch `feat/backend-reconcile-gravity-2026-12-26`, head `91acf555586811e5f3e876147e3f28ee70bb8516`.
- PR #7 remains Draft/open/unmerged; no code changes were made in this audit stage.
- Confirmed: `orders.js` already has `reserveCard` and `confirmOrder`; HTTP endpoints are admin-only. `confirmOrder` uses a DB batch and the unique `(order_id, kind)` index to avoid duplicate text/image queue rows for an issued order.
- Confirmed: `conversation_transaction.js` moves PAYMENT_METHOD to CONFIRM and queues a preview that explicitly says no card has been issued; subsequent CONFIRM-state input currently falls through to a generic START reply. There is no WhatsApp customer command that calls reserveCard/confirmOrder.
- Confirmed: the card text composer decrypts with cardId-bound AES-GCM, but the backend branch tree contains no production card-import/seed endpoint or service that calls `encryptCardPassword`. The ciphertext format and key lineage of any preloaded inventory are not established.
- Confirmed: image rows can be queued by `confirmOrder`, but no image-content composer/configuration was found in the reviewed delivery path; dispatcher requires an image media ID or link. Admin notification composer exists, but order issuance does not enqueue ADMIN_NOTIFICATION and no configured admin recipient contract was found.
- Payment semantics: `paymentMenu()` explicitly tells customers that their payment method is a declaration, not proof of payment. Automatically issuing immediately on that declaration is a payment-policy decision and must be confirmed by the owner before implementation.
- Safety decision: do not connect WhatsApp conversation input to issuance yet. Without an approved payment rule and a verified encrypted-card ingestion/key contract, doing so could issue stock that cannot be safely delivered or may be issued without the intended payment control.
- No tests were run in this audit; it is a source-code review only. No GitHub Actions/CircleCI, deployment, real WhatsApp sends, merge, or Gravity changes.
- Next gate: owner confirms whether a self-declared payment method is sufficient for immediate automatic issue or whether admin payment approval is required. In parallel, design the encrypted card-ingestion contract and image/admin delivery configuration; then implement the complete atomic customer journey and tests.

## TASK-0011 — اعتماد Android كمصدر مخزون WhatsApp ومراجعة جاهزية المزامنة (2026-12-26)
- Component: NC-ANDROID / NC-BACKEND / Architecture / DB / Security.
- Owner decision: الكروت التي سيصرفها WhatsApp تصل إلى D1 من تطبيق Android عبر المزامنة.
- Android source reviewed on `main`: `README.md`, `app/build.gradle.kts`, `AndroidManifest.xml`, `Entities.kt`, `CardsDao.kt`, `CardsDatabase.kt`, `CardsRepository.kt`, and `BackupManager.kt`.
- Confirmed: Room `CardEntity.id` and `CategoryEntity.id` are local auto-generated Long keys; there is no immutable cross-installation card UUID. Backup restore creates new IDs and does not preserve card IDs. Room schema is version 1, `exportSchema=false`, and builder uses `fallbackToDestructiveMigration(dropAllTables=true)`. Manifest has no INTERNET permission although Retrofit/OkHttp dependencies exist. Card passwords are stored as plain String in the inspected Room entity and serialized into BackupManager JSON; final backup encryption call chain remains outside this review.
- Backend PR #7 schema v1 expects TEXT card/category IDs and `password_ciphertext`; the reviewed backend branch has AES-256-GCM card-bound cipher helpers but no production Android inventory ingestion/encryption endpoint. This confirms the two sides do not yet have a compatible sync contract.
- Required before implementation: stable immutable UUIDs; non-destructive Room migration and backup compatibility; authenticated versioned sync endpoint; idempotent per-record revisions/outbox; explicit conflict and deletion/tombstone rules; server-side encryption-on-ingest using card UUID as AAD; central eligibility only after server validation.
- Governance DEC-0007 and ARCHITECTURE.md updated. No Android or Backend application source changed in this task. No tests/build/runner executed; no PASS claimed. No GitHub Actions/CircleCI, no merge, no deployment, no real WhatsApp send, and protected Gravity branch untouched.
- Next: complete the Android backup/export/restore call-chain audit and inspect prior Android PR branches/migrations; then draft the exact sync contract and review impact before creating an Android implementation branch.

## VER-0012 — Follow-up review of active Android PR chain (2026-12-26)
- Component: NC-ANDROID / DB / Security / Sync.
- Live PR search confirmed Android PR #1 (base main, head `audit/phase-1-safety-and-data-integrity`, head SHA `9693945b02ab85388ac6feb5e5f5689145f71c2c`) and PR #2 (base PR #1 branch, head `security/encrypted-portable-backups`, head SHA `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`) are both Draft/open/unmerged.
- Reviewed PR #2 branch `CardsDatabase.kt`: destructive migration fallback has already been removed in the active PR chain; Room remains schema version 1 and no migration for new sync identity exists yet. Do not duplicate the PR #1 fix.
- Reviewed PR #2 `BackupManager.kt`, `BackupCrypto.kt`, `CardsDao.kt`, and `AndroidManifest.xml`: backup export uses AES-256-GCM/PBKDF2 and restore runs category/card inserts in one Room transaction; legacy plaintext backup requires explicit warning confirmation. This protects portable backup files, not Room fields at rest.
- Stable UUIDs are still absent; card/category IDs remain local auto-generated Long values. Restore remaps old category IDs to newly inserted local IDs and creates new card IDs, so these IDs cannot be used as global sync identity. INTERNET permission is still absent.
- Correction to the prior source note: destructive fallback is present on main but removed on the proposed PR #1→#2 branch chain. PRs remain unmerged, so main is unchanged. No source change, build, or test was made/run in this follow-up.

## TASK-0013 — كشف تعارض الصرف Offline بين Android وD1 (2026-12-26)
- Components: NC-ANDROID / NC-BACKEND / Inventory / Concurrency.
- Reviewed Android PR #2 branch files: `Entities.kt`, `CardsDao.kt`, `CardsRepository.kt`, `BackupManager.kt`, `BackupCrypto.kt`, `CardsDatabase.kt`, `SettingsViewModel.kt`, `SettingsScreen.kt`, `AndroidManifest.xml`, and version catalog. Reviewed Backend PR #7 migration v1, `index.js`, `card_cipher.js`, and README.
- Confirmed Android local dispense operations include `dispenseNextCard`, `dispenseNextCards`, undo, restore-from-trash, and batch import/replace. Backend D1 independently reserves cards. A local offline issue cannot be observed by D1 until reconnection.
- Critical consequence: if a card is centrally eligible and Android can also dispense it while offline, eventual sync is too late to prevent a double issue. Idempotency does not solve independent concurrent writers with no connectivity.
- Recorded RISK-0027, ARCHITECTURE boundary, roadmap gate, and AUD-SYNC-002. Candidate safe design is mutually exclusive per-card ownership/pools (LOCAL_ANDROID vs CENTRAL_WHATSAPP), but it is NOT approved and must not be implemented until owner decision.
- No Android/Backend application code changed; no build/tests run; no merge/deploy/real sends; no GitHub Actions/CircleCI; protected Gravity branch untouched.

## TASK-0014 — اعتماد أرشيف التسليم والتحصيل وتوضيح قناة الصرف الوحيدة (2026-12-26)
- Owner clarified and approved: لا يوجد صرف كروت للعملاء Offline؛ جميع العملاء يستلمون الكروت عبر WhatsApp فقط.
- DEC-0008 records WhatsApp as the sole customer fulfillment channel. Android remains an offline-capable inventory/admin application, but not a customer-issuance channel.
- Saved detailed planned feature specification at `FEATURE_SPECS/CUSTOMER_DELIVERY_PAYMENT_ARCHIVE_AND_REMINDERS.md`: customer delivery archive, payment ledger, partial payments, weekly debt filters/reports, and 72-hour WhatsApp reminder.
- Updated ARCHITECTURE.md, DECISIONS.md, ROADMAP.md, and RISKS.md. Superseded the proposed LOCAL_ANDROID/CENTRAL_WHATSAPP dual-pool model; RISK-0027 now tracks enforcement of WhatsApp-only issuance. Added RISK-0028 for false reminders caused by offline pending payment updates.
- Important design constraint: D1 owns canonical customer delivery/payment state. Android may record admin payment changes offline as pending sync, but no automated reminder may be sent if payment freshness cannot be established; hold for review.
- Status: DOCUMENTATION ONLY / FEATURE PLANNED. No Android or Backend source changed. No tests/build executed. No merge, deploy, or real WhatsApp send. No GitHub Actions/CircleCI. Protected Gravity branch untouched.

## VER-0013 — Android backup/export/restore source audit (2026-12-26)
- Component: NC-ANDROID / Android / DB / Security / QA / Sync.
- Reviewed active PR chain live: PR #1 head `9693945b02ab85388ac6feb5e5f5689145f71c2c`; PR #2 head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`. Both Draft/open/unmerged; PR #2 targets PR #1 branch. No application branch was changed.
- Reviewed `BackupManager.kt`, `BackupCrypto.kt`, `CardsDao.kt`, `Entities.kt`, `CardsDatabase.kt`, `CardsRepository.kt`, `SettingsViewModel.kt`, `SettingsScreen.kt`, `WhatsAppShareHelper.kt`, `AndroidManifest.xml`, backup XML rules, Gradle configuration, and existing Robolectric tests.
- Confirmed positive controls: export obtains categories/cards through a Room `@Transaction` snapshot; portable backup payload is AES-256-GCM encrypted using PBKDF2-HMAC-SHA256 (600,000 iterations), random 16-byte salt and 12-byte nonce, 128-bit GCM tag, and authenticated format parameters; legacy plaintext restore is blocked unless the user explicitly accepts a warning; restore inserts categories/cards in one Room transaction and rolls back when a card references a missing imported category; PR #1 removed destructive migration fallback on the proposed chain (main remains unchanged).
- Confirmed defect VER-0013-A: repeated restore is not idempotent. Each import creates fresh auto-generated category IDs; card uniqueness is scoped to (categoryId, name), so re-importing the same backup can create duplicate categories and duplicate cards. Current backup format exports only local Long IDs and restore remaps them; there is no immutable cross-install identity.
- Confirmed defect VER-0013-B: restore silently skips card rows with empty/missing name or password instead of rejecting the entire backup. This can produce a reported successful partial restore without an explicit data-loss warning.
- Confirmed defect VER-0013-C: imported card status is accepted as an arbitrary string; status/issuedAt consistency and duplicate category source IDs are not validated before database writes.
- Confirmed design limitation VER-0013-D: export is shared as an encrypted `text/plain` message through Android Sharesheet/WhatsApp, not as a named backup document/file; restore requires manual paste into a text field. This is a UX/large-inventory usability limitation; no size-limit failure was executed.
- Confirmed security boundary: backup encryption protects the portable exported file only; Room `CardEntity.password` remains plaintext at rest. Android Auto Backup is disabled via `allowBackup=false`; the XML backup rules are empty templates. This audit does not treat platform backup as a recovery mechanism.
- Confirmed UI issue: restore cancel button closes the dialog without clearing the in-memory restore text/passphrase state; dismiss path clears them. Review required before deciding whether to fix in this phase.
- Existing tests cover crypto round-trip/wrong passphrase/tamper/short phrase, category ID remapping, and transaction rollback for invalid category references. No test currently proves repeated-backup replay idempotency or BackupManager end-to-end restore semantics.
- PR #2 adds/changes `.github/workflows/android-ci.yml`; GitHub Actions remains prohibited and was not run, inspected for execution evidence, or relied upon.
- Status: SOURCE AUDIT FINDINGS CONFIRMED; runtime behavior and Android build remain NOT VERIFIED. No Android source change, build, Robolectric run, merge, deployment, or real WhatsApp send occurred in this audit checkpoint.
- Required next: design a forward-only Room migration for immutable category/card UUIDs and a versioned backup format preserving legacy v2 import; reject malformed/partial imports atomically; define explicit restore semantics and idempotency; add full BackupManager integration tests and migration fixtures; run exact-SHA tests on an approved local environment. Do not start sync implementation until this gate is closed.


### VER-0013 follow-up — inventory text import/export paths
- Extended the Android source audit to `CardsRepository.importCardsBatch()`, `HomeViewModel.rechargeFromText()/rechargeFromFile()`, `CategoriesViewModel.importBatch()`, `CardTextParser`, `CategoriesScreen`, `HomeScreen`, and `Components.kt`.
- Confirmed import defect VER-0013-E: replace mode calls `deleteAvailableCards(categoryId)` before inserting parsed records, but the delete-plus-insert loop is not wrapped in a single Room transaction. A crash/exception after deletion can leave the category partially empty. The parser also separates invalid lines from valid cards; replace mode proceeds with only valid rows, so invalid source lines can cause existing available stock to be deleted and replaced by an incomplete subset.
- Confirmed export path: card text export includes usernames/passwords and is shared as `text/plain` through the Sharesheet/WhatsApp. This is distinct from encrypted portable backup and must not be described as encrypted. Under DEC-0008, the reachable Android local dispense/share-to-customer path requires a separate enforcement review; preserve administrative inventory features.
- Confirmed UI discrepancy: HomeScreen wires the Storage Access Framework file picker; CategoriesScreen passes a no-op `onPickFileClick` for its recharge dialog, although text import remains wired.
- These are source-level findings only. No import/restore scenario was executed and no application source changed.


### VER-0013 limited reproduction evidence
- An isolated in-memory SQLite script reproduced the current SQL semantics: replaying the same import sequence twice resulted in 2 categories and 2 cards; a simulated failure after deleting AVAILABLE stock and inserting only the first replacement row left a partial result.
- This is a limited SQL semantics check only, not a Room/Android execution and not a project test PASS. Exact details are recorded in TEST_REGISTER.md.

## VER-0014 — Room v2 / backup payload v3 design (2026-12-26)
- Baseline rechecked from Android PR #2 head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`: Room v1, local Long IDs, category-scoped NOCASE card-name uniqueness, encrypted envelope format v3 wrapping plaintext payload v2, and current restore/import code.
- Read project master, engineering team roles, implementation roadmap, and testing/free-CI policy from the supplied project reference files.
- Created design specification: `FEATURE_SPECS/ANDROID_BACKUP_V3_AND_ROOM_V2_DESIGN.md`, commit `0924541f55085906edc1864de0ee7c67fd7e222a`.
- Design: additive Room 1→2 migration; stable UUIDs on category/card while retaining local Long PK/FK; unique UUID indices; export Room schema; payload backupVersion 3 distinct from existing encrypted envelope crypto version 3; strict whole-payload validation; merge-only idempotent restore; legacy v2 warning + SHA-256 import receipt for exact replay; atomic replace-mode text import.
- Important compatibility limitation: legacy v2 exports do not contain stable identities. A receipt blocks exact payload replay only; it cannot prove that a separately re-exported v2 snapshot is the same logical inventory. No unsafe dedupe by names/passwords/category labels is allowed.
- No Android source code changed in this design checkpoint. No migration, build, Room test, Robolectric run, merge, or deploy occurred.
- Next execution: create one child branch from Android PR #2 head, implement Room migration + stable IDs + v3 backup/restore + strict validation + atomic replace import + tests; keep Draft/unmerged and record exact SHA evidence. No GitHub Actions or CircleCI.


### Implementation branch prepared
- Created Android child branch `android/room-v2-backup-v3` from exact PR #2 head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- Branch is currently source-identical to PR #2; no Android source files or commits have been added yet.
- It is reserved for the Room v2 / backup payload v3 implementation described in the design spec. Do not merge PR #1/#2 or change main.

## VER-0015 — Room v2 stable identity foundation (2026-12-26)
- Re-verified Android child branch android/room-v2-backup-v3 was exactly at PR #2 head 74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f before editing.
- Implemented Room schema version 2 source changes on the child branch:
  - Added canonical lowercase UUID stableId fields to CategoryEntity and CardEntity while preserving existing Long primary keys and category foreign key.
  - Added unique stableId indices for both tables.
  - Added forward-only Room MIGRATION_1_2, adding non-null stableId columns with SQL default '' and assigning a new UUID to every existing row, verifying row counts/non-empty IDs, and checking foreign-key integrity.
  - Registered the migration in the database builder.
  - Updated the fresh-database category seed path to explicitly generate UUIDs, avoiding repeated empty default IDs against the new unique index.
  - Enabled Room schema export and configured KSP schema output to app/schemas.
- Added CardsDatabaseMigrationRobolectricTest.kt covering a legacy v1 fixture, preservation of category/card IDs and data, UUID validity/uniqueness, and new-entity UUID generation.
- Android commits: 796096b9e54d29c97e9968b1029066ded65c8094 (migration/UUID/schema export); 7edf28c1aabe9caaeea213a43db0c15caf434a79 (seed UUID correction and cursor-safe ID collection); 3119a1290a128d972207c4c2b8f109a7ed78dd17 (migration test source).
- Independent source diff review found and corrected the initial-database seed issue before the second commit. Final source was re-fetched/reviewed at the recorded head.
- A separate Python/SQLite reproduction of the migration SQL preserved the sample category/card rows and returned no foreign-key violations. This is limited SQL evidence only, not a Room/Android PASS.
- Status: SOURCE IMPLEMENTED / TEST WRITTEN / NOT RUN. Android build, Room schema generation, Robolectric, migration rollback injection, and full migration validation remain NOT RUN. No schema JSON was hand-authored.
- No Android PR was opened yet; the child branch remains a work branch pending completion of backup v3, strict restore, atomic text import, and further tests. PR #1/#2/main unchanged; no merge, deployment, CI, or WhatsApp sends.

## VER-0016 — Room v2 / backup v3 implementation checkpoint (2026-12-26)
- Continued implementation on child branch android/room-v2-backup-v3, originally based on exact PR #2 head 74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f. Current Android head: 4873381f152e2f83cde728b93ab7458c2676d7b2.
- Added backup_import_receipts to Room schema v2 and migration, with a unique SHA-256 fingerprint index. Receipt records contain only fingerprint/import timestamp, never card credentials.
- Replaced portable backup writer with payload backupVersion 3; category/card stable UUIDs and categoryStableId references are exported, not Room-local IDs. Encrypted envelope format/crypto version 3 remains unchanged.
- Added strict whole-payload v3/v2 parsing: required fields/types, canonical UUIDs, positive legacy IDs, allowed statuses, nonblank card credentials, NOCASE duplicate detection, category references, timestamp checks, and payload/count limits. Malformed encrypted envelopes are not reinterpreted as plaintext legacy files.
- Added transactional v3 merge-only restore: exact UUID/content matches skip; same UUID with altered content or category/name NOCASE conflict throws and rolls back. Added legacy v2 SHA-256 receipt in the same transaction to block exact payload replay only.
- Fixed replace-mode text import: full parser result reaches repository; invalid source rows reject replacement; DAO wraps deletion and all insert attempts in one Room transaction. Added trigger-based rollback fixture and invalid-row tests.
- DEC-0008 source enforcement: removed local dispense/multi-dispense controls and customer sharing from HomeScreen; HomeViewModel dispense entry points now refuse local issuance; HistoryScreen retains administrative review/undo/delete but no WhatsApp/copy customer actions. Category export remains an administrative inventory export and is labeled as such.
- Restore dialog cancel/dismiss clears pasted JSON and passphrase state. No credentials are added to logs or receipt rows.
- Added Robolectric test sources: migration/preservation/rollback, backup v3 export/replay/conflict/strict status, legacy receipt replay, malformed envelope, and atomic/invalid-row stock import. All test source remains NOT RUN.
- Created Android Draft PR #3 targeting PR #2 branch security/encrypted-portable-backups: https://github.com/ashrafmageed-lab/NetCards/pull/3. PR #3 head is tracked by GitHub; no merge.
- Independent source diff review via PR comparison: 20 commits ahead, 0 behind, 15 changed files. Re-fetched key files and reviewed migration DDL, DAO transactions, backup parser, tests, and UI paths. No Android build or Kotlin compiler was available/executed in this stage.
- Limited Python/SQLite migration SQL reproduction preserved sample rows, verified distinct UUID assignment, and returned no foreign-key violations. This remains isolated SQL evidence, NOT Room/Android PASS.
- Status: IMPLEMENTATION SOURCE WRITTEN / TESTS NOT RUN / ROOM SCHEMA JSON NOT GENERATED. No GitHub Actions/CircleCI, merge, deployment, or real WhatsApp send.
- Residual review gates: execute build and Robolectric tests on exact SHA; generate and review Room schema v2; complete validation matrix/fault-injection; independent Android/DB/Security/QA review. Android→D1 sync remains blocked until this gate closes.

## VER-0017 — independent review corrections and import path completion (2026-12-26)
- Independent Room schema review found the migration created index_categories_stableId but CategoryEntity initially lacked the matching @Index declaration. This would cause Room schema validation mismatch. Corrected by adding the unique stableId index to CategoryEntity before any build/test claim. Latest Android head now 6e0e9e485b4e165d4d909ae97b8dae956a8bc8c3.
- Extended backup tests with category stableId unique-index enforcement, dangling category UUID rejection, and legacy v2 import failure rollback proving the category rows and receipt roll back together.
- Extended import protection: empty/all-duplicate replace source is rejected rather than deleting all AVAILABLE stock; added Robolectric test source. ViewModels surface a synthetic invalid-row explanation.
- Fixed the previously audited CategoriesScreen no-op file picker: OpenDocument now routes selected file through TextFiles and the same strict/atomic import path.
- DEC-0008 review wording corrected in Home empty state and History empty state; administrative export is explicitly labeled as inventory administration, not customer delivery.
- Repeated independent source inspection of Entities, migration, DAO, BackupManager, import ViewModels, Compose screens, and new test fixtures. Python/SQLite reproduction confirms migration index names, row preservation, FK check, receipt index, and four fresh seed categories with distinct UUIDs. Separate SQL transaction reproduction confirms rollback restores old stock. These are isolated SQL checks only.
- Tests/build remain NOT RUN; Room schema JSON remains pending KSP generation by a real build. No Actions/CircleCI, no merge, no deployment, no real WhatsApp send.

## VER-0018 — local exact-SHA verification runner (2026-12-26)
- Added scripts/verify-room-v2-backup-v3.ps1 to Android child branch. It requires the intended branch and a clean worktree, captures the current branch + exact HEAD SHA, runs testDebugUnitTest and assembleDebug separately, saves per-command logs and SUMMARY.txt under test-results/room-v2-backup-v3-<sha>-<timestamp>, and copies generated Room schema JSON files from app/schemas into the evidence folder.
- Added /test-results/ to .gitignore so local logs do not pollute Git status; generated app/schemas remains visible for review/commit after KSP generation.
- The script is a local helper only. It has NOT been executed or PowerShell-validated in this environment. It does not use GitHub Actions or CircleCI and does not upload/send anything.
- Latest Android source head: 628f4a7e10d31558180af04336143b85c1c45185. Draft Android PR #3 remains open/unmerged.

## VER-0019 — Google Drive-compatible backup document storage (2026-12-26)
- Source review confirmed the previous backup flow generated encrypted JSON and opened a generic share chooser; restore required manually pasting JSON. There was no dedicated save-to-document or file-picker restore flow and no direct Google Drive API integration.
- Added Android Storage Access Framework integration in SettingsScreen: CreateDocument(application/json) saves the encrypted backup to a user-selected document provider; OpenDocument reads a selected backup from local storage or an available cloud document provider such as Google Drive. The screen explicitly tells the user that Google Drive is selected from the Android system picker.
- Existing generic share action is preserved as a separate option. Restore still supports manual paste and legacy v2 warning/compatibility.
- Added BackupDocumentIO with a 14 MiB bounded read/write and strict UTF-8 decode; added four unit-test sources for roundtrip bytes and empty/oversized rejection.
- This is user-mediated SAF/provider integration, NOT direct Drive API/OAuth, automatic background cloud sync, or a guarantee that Drive appears on every device. Google Drive app/account and its document provider must be available; user chooses Drive in the system picker. No extra Drive SDK, cloud service, or paid dependency added.
- Android build, Robolectric/unit tests, and real-device Google Drive save/restore are NOT RUN. Latest Android head b25841766ae917a8840995db3d8c672df879ab6e; Draft PR #3 remains open/unmerged.

## VER-0020 — Al-Bahr Al-Mabni random plan-selection feature specification (2026-12-26)
- Owner confirmed the requirement: category `المبنى البحري`, plans `5 GB` and `10 GB`, WhatsApp flow through payment-method declaration, and random selection of an existing card.
- Source review: Android `CardEntity.plan` already exists. Backend PR #7 `reserveCard` currently filters by category only and selects FIFO by `created_at ASC, id ASC`; idempotency comparison currently omits plan.
- Created detailed specification `FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md` including role assignments, component boundaries, CSPRNG/rejection-sampling design, atomic claim/retry requirements, test matrix PLAN-001..015, risks, and staged gates.
- Governance-only change. No Android or Backend application source changed; no feature code, migration, build, or tests executed.
- Existing Android backup/restore gate remains OPEN: Android build/Robolectric tests, generated Room schema review, and physical-device Google Drive save→restore are NOT RUN. Backend inventory sync and issuance prerequisites also remain open.
- Payment-method selection is a declaration, not settlement proof; owner policy decision required before customer issuance.
- No GitHub Actions/CircleCI, no merge, no deployment, no real WhatsApp sends, and no change to protected Gravity.

## VER-TEST-GOV-0001 — Audit of unified layered testing and feature test overlap (2026-12-26)
- Reviewed live Governance Protocol, canonical TEST_REGISTER, and Al-Bahr feature specification on the current governance branch.
- Confirmed the anti-overlap design is already approved: one test has one responsibility; prove behavior at the lowest suitable layer; higher layers verify component collaboration rather than repeat the same assertion; packs are selectors of canonical IDs, not duplicated test inventories.
- Confirmed important status distinction: policy is APPROVED, but implementation is still PROPOSED / NOT IMPLEMENTED. Complete source inventory, duplicate/orphan classification, pack manifests, and runner wiring are not yet evidenced.
- Clarified PLAN-001..PLAN-015 are feature acceptance requirement IDs, not Test IDs. They must map to canonical tests; no one-to-one test creation is allowed without demonstrating a gap.
- No application files or test files changed; no test/build was run. No CI, merge, deployment, or WhatsApp send.
- Tomorrow's computer session is reserved for the Android exact-SHA local verification batch only; backend remains a separate component and must not be mixed into Android results.

## VER-TEST-GOV-0002 — Live test inventory and no-overlap audit (2026-12-26)
- Audited Android PR #3 head `b25841766ae917a8840995db3d8c672df879ab6e`, Backend PR #7 head `91acf555586811e5f3e876147e3f28ee70bb8516`, and Governance PR #3 head `83947c4e7040d7ee5bb1ec75ee78c6b437a9910b`.
- Android inventory: 11 `app/src/test` files / 48 JUnit methods plus one instrumentation file / one method. Backend inventory: 15 Node test files / 92 `node:test` declarations plus four standalone Python SQLite/assertion scripts. Backend package scripts were inspected; `npm test` does not run the Python scripts.
- Confirmed current test ID map is incomplete. `NC-BE-WEBHOOK-002` points to a concurrent FAILED-event retry case not present in the current webhook integration test file. The register also mixes broad TEST-000x suite entries, NC-AND/NC-BE IDs, and AUD-prefixed requirement/audit records without a complete canonical mapping.
- Overlap review: `outbound_retry_failures.py` is an overlap candidate with production-path JS retry/quarantine tests, but it uses raw SQL and migrations 0001–0005 while the JS harness uses production functions/current migration chain. `outbound_queue.py` and `reservation_concurrency.py` provide separate multi-thread SQL race scenarios and are not equivalent to sequential production-function tests. No tests were removed.
- Android DEC-0008 scope review required: DAO dispense/undo tests remain in source although customer fulfillment is WhatsApp-only. No deletion or behavior change was made.
- Runner blocker: Android exact-SHA PowerShell script requires `gradlew.bat`, but the audited Android tree has no root `gradlew.bat` or `gradlew`. The script will stop before Gradle unless its invocation is corrected or wrapper launchers are added. No runner change made.
- No tests/builds executed; no PASS/FAIL results produced. No source code changed. No GitHub Actions/CircleCI, merge, deployment or real WhatsApp send.
- Inventory status: source tree and package commands inventoried; canonical Test ID mapping, duplicate adjudication, pack manifests and runner wiring remain IN PROGRESS / NOT IMPLEMENTED.

## VER-0021 — Android Windows verification runner preflight repair (2026-12-26)
- Re-fetched Android PR #3 and confirmed it remains Draft/open/unmerged on `android/room-v2-backup-v3` at the audited parent before this change; no work was made on `main` or protected branches.
- Inspected the exact runner and project Gradle configuration. `gradle-wrapper.properties` declares Gradle `9.3.1`, but the tree lacks root `gradlew.bat` (and the wrapper launcher/JAR pair is incomplete), causing the prior script's unconditional wrapper check to exit before Gradle.
- Updated `scripts/verify-room-v2-backup-v3.ps1` to prefer a complete project Wrapper, otherwise discover system Gradle, parse the required version from wrapper properties, and refuse mismatched versions. It records the selected Gradle source/version and Java version while preserving exact-SHA, clean-tree, separate test/build logs, summary, and schema-copy behavior.
- Android change commit: `8182df783634e049c171349ffa327204997896ff`. Script blob SHA: `38798c92a1611bdb03914c0e01d8d3a0ab91cbca`.
- Verification status: SOURCE UPDATED / NOT EXECUTED / NOT POWERSHELL-VALIDATED. No build, tests, KSP schema generation, CI, merge, or deployment occurred. User must run the script on Windows and return the generated `SUMMARY.txt` and logs.
- Android PR #3 remains Draft/open/unmerged. No test source, application source, wrapper binaries, or test definitions were changed.

## VER-TEST-AND-0001 — Android test-to-ID mapping (2026-12-26)
- Source inspected at exact Android PR #3 commit \`8182df783634e049c171349ffa327204997896ff\`, branch \`android/room-v2-backup-v3\`.
- Read all 11 files under \`app/src/test\` and the single \`app/src/androidTest\` file; enumerated every JUnit \`@Test\` declaration and reviewed method assertions/fixtures.
- Reconciled inventory: 48 local JUnit methods + 1 instrumentation method = 49. Every method now has exactly one canonical Test ID in Governance \`TEST_REGISTER.md\`. Existing IDs were retained; new IDs were assigned only to already-existing methods. No test source or application source was changed.
- New ID groups: \`NC-AND-SEC-001..005\`, \`NC-AND-BACKUP-001..009\`, \`NC-AND-DOC-001..004\`, \`NC-AND-DB-007..011\`, \`NC-AND-IMPORT-001..004\`, and \`NC-AND-AUTH-001..004\`. Existing \`NC-AND-UNIT-001..009\`, \`NC-AND-DB-001..006\`, and \`NC-AND-SMOKE-001..003\` retained.
- Source blob SHAs and one-responsibility descriptions are recorded beside each method in TEST_REGISTER. All mapped tests are ACTIVE as source inventory only; execution remains NOT RUN / BLOCKED. No PASS/FAIL claim.
- Adjudications left open, with no deletion: DAO dispense/undo tests versus DEC-0008; legacy DAO restore tests versus current BackupManager v3 restore; legacy MessageTemplate use versus DEC-0008; SAF/Google Drive physical-device coverage remains absent.
- Android test execution, Gradle build, KSP schema generation, device tests, CI, merge, deployment and WhatsApp sends were NOT performed.
- Governance TEST_REGISTER update commit: \`f3c33baac7e11af3826e1c74ac34202cc4dfa7b9\`.

## VER-TEST-BE-0001 — Backend test-to-ID mapping (2026-12-26)
- Backend source PR #7 exact SHA: \`91acf555586811e5f3e876147e3f28ee70bb8516\`; tree SHA \`7f83ed846cfc564e96123645272293a9c12d37f1\`; branch \`feat/backend-reconcile-gravity-2026-12-26\`.
- Inspected 15 \`backend/test/*.test.js\` files, four Python executables, package scripts, D1 SQLite harness, and migrations 0001–0006 at that exact SHA.
- Mapped all 92 individual Node \`node:test\` declarations to 92 unique canonical \`NC-BE-*\` IDs and all four Python script-level executables to four unique \`NC-BE-PY-*\` IDs. Total mapped artifacts = 96. Python files are standalone scripts with top-level SQL/assertions, not pytest/unittest test methods.
- Existing IDs retained where a matching source declaration exists: ORDER-001..002, OUTBOUND-001..003, DISPATCH-001, WEBHOOK-001, WEBHOOK-003..005. \`NC-BE-WEBHOOK-002\` remains a mapping mismatch: registry describes a concurrent FAILED-event retry claim test absent from this exact source SHA; not reassigned or retired.
- \`AUD-*\` records remain audit/requirement bundles; \`TEST-0003\` remains a suite umbrella. They are not individual canonical Test IDs.
- Important schema/overlap distinctions: reservation concurrency Python script applies migrations 0001–0002 and direct SQL; outbound queue Python applies 0001–0006 and direct SQL; retry and operations Python scripts apply 0001–0005. Retry Python assertions overlap conceptually with JS production-path retry/quarantine tests but use a different layer and migration head; no test was deleted.
- JS production-path tests use local Node SQLite through a D1-compatible harness, not real Cloudflare D1. They do not establish deployed Worker scheduling or real D1 multi-process concurrency.
- Exact-SHA package commands are documented in TEST_REGISTER. No test, Node check, Python script, Worker, D1 deployment, CI, or WhatsApp send was run. All 96 artifacts remain NOT RUN.
- Governance TEST_REGISTER mapping commit: \`8a06ab70785df0c8557169036d5a52569cc21a54\`; follow-up ID normalization commit is recorded in the same file history.

## VER-TEST-UNIFIED-0001 — Cross-repository overlap and test namespace adjudication (2026-12-26)
- Defined namespace: \`NC-AND/NC-BE\` = executable Test IDs; \`TEST-000x\` = suite umbrellas; \`AUD-*\` = audit/requirement/evidence records; \`PACK-*\` = selectors only.
- Classified Android legacy restore vs BackupManager v3, DAO issue/undo vs DEC-0008, and MessageTemplate callers as scope/overlap candidates; preserved all tests.
- Classified Backend Python retry script vs JS production-path tests as different layers/schema heads; reservation Python direct SQL vs production reserve/confirm tests as complementary but stale-schema/FIFO reproduction; outbound queue direct SQL vs application-level functions as complementary; operations SQL metrics vs API input/dashboard shell tests as different responsibilities.
- Kept \`NC-BE-WEBHOOK-002\` explicitly MAPPING_MISMATCH pending source-history review; no reassignment or retirement.
- Added proposed PACK-ANDROID/BACKEND/DATABASE/CONTRACT/CRITICAL/QUICK/RELEASE membership rules. These are logical selectors only; no manifest or runner was created.
- No application/test source changes and no test execution. No PASS claim. No CI, merge, deployment or WhatsApp send.
- Governance TEST_REGISTER cross-repository adjudication commit: \`e353759ad5dc8ba9ab500efe8455ede6e601b376\`.

## 2026-12-26 — Unified test pack and local runner source implementation
- Added `TEST_PACKS/netcards-test-packs.json` with PACK-QUICK, ANDROID, BACKEND, DATABASE, CONTRACT, CRITICAL, and RELEASE selectors. Canonical Test IDs remain owned by TEST_REGISTER.
- Added `TEST_PACKS/Invoke-NetCardsTestPack.ps1`: preflight checks exact branch/SHA and clean tree; executes only declared local commands; captures per-command logs and summary artifacts; no automatic Git operations.
- Added `TEST_PACKS/README.md` with Windows invocation examples, exit codes, scope, and limitations.
- Pinned Android `8182df783634e049c171349ffa327204997896ff` and Backend `91acf555586811e5f3e876147e3f28ee70bb8516`.
- PACK-BACKEND includes all four standalone Python scripts in addition to Node checks/tests. PACK-DATABASE/CONTRACT/CRITICAL currently execute safe full-suite supersets; no per-ID test filtering is claimed.
- Instrumentation `NC-AND-SMOKE-003`, physical Drive roundtrip, Room schema review, and real D1/Worker integration remain separate gates. `NC-BE-WEBHOOK-002` remains excluded pending mapping review.
- Runner source has NOT been executed or parsed by PowerShell; PowerShell is unavailable in the authoring environment. No Android/Backend command, test, build, or CI was run. No application repo changed; no merge/deployment/real WhatsApp send.
- Commit sequence on Governance PR branch: manifest `f3b3e1772fb3a4ba021652380653828db2ffe499`; initial runner `ec9398f9a752520cda2f61ca662076b5f564991d`; manual-gate status correction `1445d0294e7bcc1112a9bea86c3ec7d3c99f2792`; README `23b0a769158254ed41480b527ea86b718a84ef93`; exit-code correction `a07cf49963cb4123b8e1f13b49b7b794775b15be`.


### Test-runner audit correction — 2026-12-26
- Verified Backend project root is the repository's `backend/` subdirectory; manifest and runner now execute package scripts and Python files from that working directory.
- Verified package scripts from `backend/package.json`: `test`, `test:concurrency`, `test:queue`, `test:retry`, `test:operations`, and `check`. The pack explicitly calls the four Python files, so coverage does not rely on `npm test` alone.
- `backend/package.json` has no declared dependencies and `backend/package-lock.json` is absent; removed `npm ci` rather than invoking a command that would fail or modify dependency state.
- Confirmed Android helper exists at `scripts/verify-room-v2-backup-v3.ps1` on the pinned Android branch.
- Runner now records available local toolchain versions in its evidence summary. Still NOT PowerShell-validated or executed.


### Test ID attribution clarification — 2026-12-26
- `NC-BE-WEBHOOK-002` is excluded only from canonical ID-level attribution until historical mapping is resolved. The full Node test suite still executes all current declarations; no source test was skipped or removed.
- `NC-AND-SMOKE-003` remains a separate instrumentation/device gate and is not executed by the JVM/Robolectric helper.

## VER-TEST-PACKS-0002 — Independent runner review and corrective implementation (2026-12-26)

### Re-inspection
- Re-fetched the live Governance PR #3 head before editing; it was `47801f7258a1fd721d47d31af699a95f0f3c587c`, Draft/open/unmerged.
- Re-inspected the current Test Packs runner, manifest, README, Android helper, and Backend package scripts.
- Confirmed the prior review's statement that the Governance runner default evidence path was inside its own repository was stale: current runner defaults to `TEST_PACKS/evidence`; this was corrected to a default outside all repositories.
- Confirmed the Android helper still writes to Android `test-results/`, which is ignored by `.gitignore`. It does not normally dirty Git, but violates the stronger centralized evidence policy. No Android repository file was changed because the task's owner-approval boundary requires explicit approval for that cross-repository change.

### Implemented Governance-only corrections
- Runner now requires `-ExpectedGovernanceSha` (40 hex chars) and validates Governance branch, exact SHA, clean tree, and normalized GitHub origin repository.
- Runner validates each participating app repository's pinned branch/SHA/clean state before each command and after each command; identity drift blocks the pack.
- Default evidence root moved to `%LOCALAPPDATA%\NetCardsPP\TestEvidence`; caller-supplied evidence paths inside any participating repository are rejected.
- Added heuristic evidence scan for Bearer tokens, WhatsApp access-token-like strings, and credential assignments. It records file/line/pattern only, withholds matched values, and blocks the pack for human review on any match. A clean scan is not a security certification.
- README updated with mandatory Governance SHA argument, evidence behavior, scan limitations, and Android helper owner-approval boundary.
- Manifest now declares canonical Governance repository and branch identity.

### Commits
- Runner identity/evidence correction: `2c036887d2942c18a27ed30ba3c3d98112bac575`.
- Remote normalization correction: `c091afb6d2d316217881e10bd5ba98147381de3b`.
- Manifest identity metadata: `39294caa76ae6becae2498990f3457d559b5b5dd`.
- README operating instructions: `4c9fcdb413658b6d7935b85bb26a27f48b374a71`.

### Verification status
- Source review: completed for files listed above.
- JSON parse/serialization: executed in authoring environment before manifest update.
- PowerShell parser/runtime validation: NOT RUN (no PowerShell execution evidence).
- Windows execution: NOT RUN.
- Android/Backend tests and builds: NOT RUN.
- No GitHub Actions, CircleCI, app code changes, merge, deployment, or WhatsApp send.
- Independent post-change review and live Windows acceptance remain outstanding.

## VER-TEST-PACKS-0003 — Android helper evidence isolation (2026-12-26)

### Owner authorization
The owner explicitly approved a narrowly scoped change to the single Android helper file `scripts/verify-room-v2-backup-v3.ps1`, solely to move verification evidence outside the Android repository. No other Android application/source file was authorized or changed.

### Android change
- Added optional `-EvidenceRoot` parameter.
- Default evidence root is now `%LOCALAPPDATA%\NetCardsPP\TestEvidence`; if LOCALAPPDATA is unavailable, the script requires an explicit external path.
- Rejects an evidence root equal to or inside the Android repository.
- Writes the run directory, logs, SUMMARY.txt, and copied Room schema JSON under the selected external root.
- Existing test/build commands, branch/SHA/clean-tree preflight, and Gradle version checks were not intentionally changed.

### Governance runner integration
- The Test Packs runner now creates `android-helper` under the active pack evidence directory and passes it to the Android helper using `-EvidenceRoot`.
- The Android audited head in the Test Packs manifest was updated to the actual helper-change commit.

### Commits
- Android helper external evidence support: `cc49ae4696edc10bc13764134f31f277c99a2ec5`.
- Android evidence path guard: `ecf0230f08b841fab8ae5e493854b723ee346db5`.
- Android external default: `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Governance runner integration: `d175220f4fd7731dac2e14b2b4b371ecfff7b566`.
- Governance manifest Android SHA pin: `d380e72ca47dfa0e782d5eea973592d1edaf9e4d`.

### Verification
- GitHub source files re-fetched after updates; exact content and latest PR heads checked.
- Static source inspection: completed.
- PowerShell parser validation: NOT RUN.
- Windows execution: NOT RUN.
- Android tests/build/Room schema generation: NOT RUN.
- No CI, merge, deployment, or WhatsApp send.

## Backend PR #7 — META_4 retry fixture correction (2026-12-26)

- Re-fetched live Backend PR #7 metadata and confirmed it remains Draft/open/unmerged at head `91acf555586811e5f3e876147e3f28ee70bb8516` before the correction.
- Inspected production retry classification: `backend/src/whatsapp_cloud_api.js` marks HTTP 429 as retryable; `backend/src/outbound_dispatcher.js` persists the explicit `error.retryable` value and does not infer retryability from a status field alone.
- Confirmed the test fixture in `backend/test/outbound_dispatcher.test.js` created a plain error with status 429/providerCode 4 but omitted the `retryable` property. This was a test-contract mismatch, not evidence of a production dispatcher defect.
- Changed only that test fixture: added `retryable: true` and `outcomeUnknown: false`. No application runtime file, retry policy, migration, database logic, or WhatsApp send behavior changed.
- Backend commit: `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Governance TEST_REGISTER update: `dba4d3bf150f409ec081de8ffb0bcf83a623cf92`.
- Verification: source review completed; test rerun NOT RUN. The supplied prior 77-test output had no commit SHA and remains classified as an unattributed failed local run. Do not claim a pass until rerun on exact SHA.
- PR #7 remains Draft/open/unmerged. No CI, merge, deployment, or real WhatsApp send.

## Backend PR #7 — Customer order and outbound runtime source review (2026-12-26)

- Re-fetched the live Backend PR #7 and reviewed exact source at head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Confirmed `backend/src/index.js` exports only the Worker `fetch` handler; it does not import or invoke `outbound_dispatcher.js`, `card_delivery.js`, `card_cipher.js`, or `whatsapp_cloud_api.js`. No `scheduled()` handler is present.
- Confirmed `backend/wrangler.toml.example` contains the Worker and D1 binding only; no Cron Trigger is configured. The package scripts contain static checks/tests, not a production queue scheduler. Therefore the outbound dispatcher exists as a module but has no demonstrated automatic runtime trigger/wiring.
- Confirmed the WhatsApp conversation transition to `CONFIRM` in `backend/src/conversation_transaction.js` produces a confirmation reply/session state only. It does not call `reserveCard` or `confirmOrder`. In `backend/src/index.js`, those order operations are exposed only through admin-protected routes.
- Confirmed `card_cipher.js` provides AES-GCM helper functions, while `card_delivery.js` requires an injected decryptor and the dispatcher requires injected client/content composition. The reviewed Worker entry point does not wire these components or provide a card-import/encryption path. Production card encryption and delivery composition therefore remain unintegrated.
- Positive source finding: migration `0003_outbound_delivery_queue.sql` defines a partial unique index on `outbound_messages(order_id, kind)`, protecting one message of each kind per order; `confirmOrder` performs issue/order/audit/session/outbound queue statements in one D1 batch. This is source-level evidence only, not runtime test evidence.
- Tests/build/Cloudflare D1 execution/Worker scheduling/Meta sends: NOT RUN. No app source changed, no deployment, no merge.
- Classification: SOURCE REVIEW COMPLETE / THREE RUNTIME-INTEGRATION BLOCKERS CONFIRMED / IMPLEMENTATION NOT STARTED.


### Additional outbound policy finding
- Reviewed `backend/src/whatsapp_delivery_policy.js`, `backend/src/whatsapp_cloud_api.js`, and `backend/src/outbound_dispatcher.js`: the 24-hour service-window/template policy and Cloud API template method exist, but the dispatcher currently routes only text/image and does not select a template based on customer activity. Delayed retry after the service window therefore has no demonstrated compliant template dispatch path.
- Added `RISK-BE-WHATSAPP-WINDOW-0001` to RISKS.md. No application source changed; no tests or real sends performed.

## Backend PR #7 — Webhook failure recovery and payment-claim boundary review (2026-12-26)

- Re-fetched source at Backend head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: `security.js`, `index.js`, `conversation_transaction.js`, `orders.js`, `outbound.js`, and webhook integration tests.
- Confirmed Meta webhook verification uses HMAC-SHA256 over the raw request body and compares the supplied `x-hub-signature-256` digest before parsing/persisting. Invalid signatures return 401. This is source review only; no live Meta verification performed.
- Confirmed webhook `FAILED` and legacy `RECEIVED` events are deliberately quarantined and never replayed automatically; current integration tests explicitly assert this behavior. The outer handler may return a failure to Meta on the first attempt, but a subsequent retry of an event already marked FAILED is acknowledged as quarantined. This is a fail-closed duplicate-safety choice, not an accidental replay.
- Gap: no owner/admin recovery workflow was found for inspecting and safely resolving quarantined message events. This can leave a legitimate customer conversation or delivery-status update unprocessed after a transient internal failure. Do not change to blind automatic replay; define a fenced, auditable operator recovery process.
- Confirmed `reserveCard` validates a payment method claim and persists it as `payment_method_claim`; it does not verify settlement. This matches the distinction already documented in project decisions: customer declaration is not proof of payment. Business policy/verification requirements remain an owner decision before enabling real orders.
- Confirmed existing order reservation uses conditional `UPDATE cards ... WHERE status='AVAILABLE'`, order/card linkage and a unique idempotency key; confirmation batches card issuance, order status, audit, session completion, and outbound enqueue. Existing production-path tests are present but NOT RUN at this head.
- Tests/builds/live D1/Meta/Worker execution: NOT RUN. No application source changed, no deployment, no merge.
- Classification: SOURCE REVIEW COMPLETE / SECURITY SIGNATURE CHECK SOURCE-PRESENT / OPERATOR RECOVERY GAP CONFIRMED / PAYMENT SETTLEMENT POLICY OWNER DECISION.

## Backend PR #7 — Card encryption and delivery-content source review (2026-12-26)

- Reviewed exact Backend head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`: `card_cipher.js`, `card_delivery.js`, `outbound_dispatcher.js`, `outbound.js`, `orders.js`, and Worker `index.js`; inspected corresponding cipher/delivery/dispatcher tests as source only.
- Positive source finding: `card_cipher.js` implements AES-256-GCM, 12-byte random IVs, card-ID-bound AAD, key IDs, and key-ring lookup. Ciphertext format is versioned `v1:keyId:iv:ciphertext`. Unit tests are authored for round-trip, card-ID binding, key rotation lookup, wrong-key and malformed-ciphertext rejection. Tests NOT RUN.
- Confirmed integration blocker: Worker `index.js` does not import or invoke `encryptCardPassword`, `decryptCardPassword`, `composeCardDeliveryContent`, `dispatchOutboundMessage`, or `createWhatsAppCloudApiClient`. The reviewed Worker has no card import route/path that encrypts passwords before persistence. Thus encryption and delivery helpers are not demonstrated as production runtime paths; do not claim stored card passwords are encrypted.
- Confirmed delivery composer reads `password_ciphertext`, decrypts it in memory bound to card ID, and constructs a plaintext WhatsApp body. This helper itself does not log the plaintext. However, it is not wired into Worker dispatch.
- Confirmed image outbound rows are queued, but no Worker runtime image-content/media resolver or provider client wiring was found. `buildProviderInput` requires a media ID or link supplied by an external composer; no such production wiring is present in reviewed Worker.
- Admin notification composer exists and includes card username/password, customer identifier, category, and payment-method claim in its plaintext message. No reviewed production path creates/sends this admin notification. Before wiring it, owner must approve recipient and exact data-minimization policy; do not expose card credentials to an admin channel by assumption.
- Key lifecycle/operations remain unproven: no documented secret provisioning, backup/escrow, rotation procedure, old-key retirement, or recovery test was found in reviewed Worker/config path. Existing unit test describes key-ring rotation behavior only; it is not operational evidence.
- No application source changed. No tests/build/live D1/Meta/Worker execution, no deployment, no real messages, no merge.
- Classification: CRYPTO PRIMITIVES SOURCE-PRESENT / PRODUCTION ENCRYPTION WIRING ABSENT / DELIVERY AND IMAGE RUNTIME WIRING ABSENT / KEY OPERATIONS UNVERIFIED.

## Unified finding / correction / verification status — 2026-12-26

This section is the required status separation for all findings recorded in this execution log. Status is assessed from source evidence and exact-SHA test evidence, not from the existence of code or test files.

### A. Discovered — correction not yet implemented (OPEN)
- Backend customer WhatsApp CONFIRM does not invoke reservation/confirmation; customer self-service issuance remains blocked.
- Backend Outbound dispatcher has no demonstrated Worker runtime wiring or automatic scheduled trigger.
- Backend card encryption helpers, card delivery composer, image/media resolution, and Cloud API client are not wired into the Worker production path; no reviewed card-ingestion path encrypts passwords before persistence.
- WhatsApp 24-hour service-window/template policy is not integrated into dispatcher selection.
- Quarantined webhook events have no demonstrated fenced operator recovery workflow; automatic replay remains disabled for duplicate safety.
- Payment-method claim is not settlement evidence; owner policy is unresolved.
- Admin notification composer includes card credentials, but recipient and data-minimization policy are not approved; no production notification path was demonstrated.
- Card-encryption key provisioning, backup/escrow, rotation, retirement, and recovery operations remain undocumented/unverified.
- Android Room/backup implementation remains unverified by Windows/Android execution; generated schema review and physical-device SAF/Drive roundtrip are outstanding. Room password-at-rest protection remains unresolved.
- Android→D1 synchronization and the Al-Bahr Al-Mabni feature implementation have not started; required backup/restore and inventory/issuance gates remain open.

### B. Code/source correction made — verification pending (NOT VERIFIED)
- Backend PR #7 test fixture for HTTP 429 was corrected to match the production error contract (retryable=true, outcomeUnknown=false) in commit 4a92c0f4b066a68b6a16e009a2f3691b853363bf. This is a test-only fixture correction, not a production-code fix. Test rerun is NOT RUN; RISK-0013 remains OPEN.
- Android helper evidence-path isolation was implemented in the owner-approved helper-only scope, ending at 7955e4f404614825311d8173f2d07cc827ab6bdf. Source review is recorded; PowerShell parsing and Windows execution are NOT RUN. Runtime behavior is not verified.
- Android Room v2 / backup v3 / import / DEC-0008 source changes and tests are present on the implementation PR branch, but Android build, Room schema generation, Robolectric/UI/device tests, and physical Drive roundtrip are NOT RUN. Do not classify these as verified fixes.

### C. Verified correction / test pass
- No newly reviewed application correction in this execution stage qualifies for this status.
- Do not promote any item in section B to VERIFIED until exact-SHA evidence is captured and reviewed. A prior local test output without an attributable SHA is not accepted as evidence.

### D. Owner decision / approval required
- Payment settlement policy before customer issuance.
- Admin notification recipient and whether any card credential may be included (default: do not include card password without explicit approval).
- Approval of any paid service, production deployment, real WhatsApp sends, PR merge, or protected-branch change.
- Any exception to the Android backup/restore gate before sync or feature implementation.

### Evidence and governance boundaries
- Current reviewed Backend source head: 4a92c0f4b066a68b6a16e009a2f3691b853363bf; Backend PR #7 remains Draft/open/unmerged.
- Android implementation/helper source head: 7955e4f404614825311d8173f2d07cc827ab6bdf; Android PR #3 remains Draft/open/unmerged.
- Governance PR #3 remains Draft/open/unmerged. No GitHub Actions, CircleCI, deployment, live D1/Worker execution, real WhatsApp send, or merge is claimed.
- The detailed evidence and risk IDs remain in the preceding entries and RISKS.md; this classification section is an index, not a replacement for those records.

## AUDIT-MASTER-001 — Deep engineering audit campaign (2026-12-26)
### adoption of layered deep engineering audit protocol — 2026-12-26

- Created canonical audit protocol: `PROJECTS/NetCards++/AUDIT/MASTER_DEEP_ENGINEERING_AUDIT.md`.
- The protocol defines eight specialist review roles and ten gated layers: Phase 0 repository/evidence inventory; architecture/data flows; Android; Backend; database/concurrency; WhatsApp; security/privacy; Offline-first sync; independent adversarial/failure review; unified tests; controlled remediation.
- Phase 0 is explicitly READ-ONLY and is the only phase authorized to begin under this protocol. It prohibits application/test/migration/workflow edits, PR/branch state changes, CI execution, deployment, and real WhatsApp sends.
- Existing findings and historical records are retained; the audit restarts evidence validation from current repository/branch/commit state, not project implementation from scratch.
- Governance document creation commit: `8434c9270827eb5907d3650baefe93c6ac83e753` on `governance/central-engineering-management-2026-12-26`.
- No Android or Backend application source, tests, migrations, CI configuration, branches, or PR state changed in this stage.
- No audit phase has been executed yet. Phase 0 status: NOT STARTED. No tests/builds/CI/deployment/real WhatsApp sends were run.
- Governance PR #3 remains Draft/open/unmerged; no merge approval is implied.



### Phase 0 fresh repository/evidence inventory — 2026-12-26

**Status: COMPLETE — READ-ONLY. Phase 1 NOT STARTED / OWNER DIRECTION REQUIRED.**

### Scope and method
- Read the current Governance Hub constitution, architecture, decisions, approvals, roadmap, risk register, execution log, project master, test register, test-pack manifest/README, and master audit protocol.
- Read GitHub repository metadata, all-state PR inventories, branch heads, exact commit SHAs, recursive Git trees, selected build/dependency/configuration files, and PR base/head comparisons for Android, Backend, and Governance Hub.
- Static source review only. No authorized local app checkout was available; local dirty/uncommitted state is UNKNOWN.
- No application source, test source, migrations, workflows, branches, PR metadata, or deployment state was modified. No tests/builds/CI/Actions/CircleCI, deployed D1/Worker inspection, deployment, or WhatsApp sends were run.

### Exact repository snapshots
**Android — `ashrafmageed-lab/NetCards`**
- Default branch `main`: `1a73065e1c480bf416fd1041f95e023f4c814473`.
- PR #1 `audit/phase-1-safety-and-data-integrity`: `9693945b02ab85388ac6feb5e5f5689145f71c2c`.
- PR #2 `security/encrypted-portable-backups`: `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- PR #3 `android/room-v2-backup-v3`: `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Unlinked branch candidate `audit-and-safety-fixes`: `3052a55618b46377250110e875469a73c63ab78f`.
- PR #1 is 6 commits ahead / 0 behind main. PR #2 compared with current PR #1 is diverged (16 ahead / 1 behind), because its recorded base is the older PR #1 SHA `14b20cfe5886673734fb709a867ea0d7b47d9a47`. PR #3 is 32 ahead / 0 behind current PR #2 and changes 19 files.
- PR #3 tree: 122 entries / 83 blobs; one Android app module; 12 Kotlin test source files / 49 `@Test` declarations counted statically; Room v1→v2 migration source and KSP schema export source present.
- The PR #3 manifest still has no INTERNET permission; Android→D1 sync is not implemented. Tree contains Gradle wrapper properties but no wrapper scripts/JAR. No build, test, or schema generation was run.
- `audit-and-safety-fixes` is 7 commits ahead of main, has no PR in the all-state PR inventory, and contains a `.circleci/config.yml`. It is an unlinked/orphan candidate only; no deletion or CircleCI execution is authorized.

**Backend — `ashrafmageed-lab/netcards-whatsapp-automation`**
- Default branch `master`: `2d0faa8c7a82b5f86ad0af72635d300bb37b7b3a`.
- PR #1: `0241f9f80dd8db3fe72140e7915f9346b8f5cf17`.
- PR #2: `06a85e7af466cac66f5ba05563555416c1b1460b`.
- PR #3: `d297f1017351e26f471a3eaf73c09cd463803d69`.
- PR #4: `a82413d04b951d23a8cfd1b5e0dbe37196f30b44`.
- PR #5: `185117efd212a9724ac0bb4c11bddfb15ba737fd`.
- PR #6: `51e29a9521d11f2718cbe4610a00d6f99da2d739`.
- Gravity integration branch: `7651def287e6d3d41fdab966d69f441c54a66dec`.
- PR #7: `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- PR #2 vs current PR #1 diverges (28 ahead / 4 behind); PR #3 vs current PR #2 diverges (16 ahead / 1 behind). PR #4 and #5 are parallel children of older PR #3 ancestor `a594b432879fb6fd29ed3e57eabfd5bb35e58473), not the current PR #3 head.
- Gravity integration remains 8 ahead / 0 behind master and 6 ahead / 43 behind PR #3. It remains a protected high-value source under APR-0006/DEC-0006 and must not be deleted, rewritten, or casually replaced.
- PR #6 is a separate branch from master (5 ahead / 0 behind), not part of the PR #1→#2→#3 chain.
- PR #7 is directly based on the Gravity integration SHA, 27 commits ahead / 0 behind, with 23 changed files. It remains Draft/open/unmerged.
- PR #7 tree: 58 entries / 52 blobs; migrations 0001–0006; 15 Node `*.test.js` files, four standalone Python regression scripts, and one SQLite harness helper. `backend/package.json` has check/test and four Python scripts, no declared dependencies; `package-lock.json` is absent. `wrangler.toml.example` exists.
- Worker entrypoint `backend/src/index.js` exports `fetch` only; no `scheduled()` or Queue consumer export is present in that entrypoint. This corroborates existing open outbound-trigger risks; no runtime behavior was executed or claimed.

**Governance Hub — `ashrafmageed-lab/Project-Governance-Hub`**
- Default `main`: `f3a05ed5d2fd4a9ec9e75baed1cd80fc852fdcdd`.
- Active governance branch `governance/central-engineering-management-2026-12-26`: `610cb1b9269cea424acfb8cf35ecfc5189a7829a` at inventory start.
- PR #3 is Draft/open/unmerged. The test deferral to 2026-12-27 is present in the branch manifest, README, register, and execution log.
- All-state PR inventories show the application and Governance PRs are open/unmerged; no application merge was performed.

### Source-of-truth matrix
- Governance decisions/policies: Governance Hub `CONSTITUTION.md`, `DECISIONS.md`, `APPROVALS.md`, and `ARCHITECTURE.md`.
- Android shipped baseline: Android `main`; proposed changes under review: Android PR #1→#2→#3 branches. None are merged.
- Backend shipped baseline: Backend `master`; candidate implementation under review: PR #7 based on the preserved Gravity integration branch. None are merged.
- Test inventory: Governance `TEST_REGISTER.md`; pack selectors and exact source pins: `TEST_PACKS/netcards-test-packs.json`; runner semantics: `TEST_PACKS/README.md` and `Invoke-NetCardsTestPack.ps1`.
- No live production D1, Worker, Meta configuration, or local app checkout was inspected; those states remain UNKNOWN / NOT VERIFIED.

### Prior finding disposition
- Still open and corroborated by current PR #7 source inventory: autonomous outbound trigger missing; WhatsApp customer CONFIRM→issuance path incomplete; production card ingestion/encryption wiring incomplete; webhook recovery/operator workflow absent; payment settlement policy unresolved; key lifecycle and image/admin delivery contracts incomplete; local SQLite harness is not proof of D1 concurrency.
- Android Room v1 destructive fallback remains on `main`; proposed PR #1/#2/#3 chain contains non-destructive migration/backup changes but is unmerged and unverified. Password-at-rest protection remains unresolved.
- Sync remains unimplemented; no Internet permission exists in PR #3 and no Backend ingestion path exists.
- Existing Gravity branch divergence/preservation risk remains open; no disposition changed.
- No prior risk was closed based only on code presence.

### Governance corrections made after inventory
- Refreshed the Backend pack pin to PR #7 live head `4a92c0f4b066a68b6a16e009a2f3691b853363bf` and confirmed Android pin `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Corrected stale Android/Backend pins and the stale `npm ci` summary in `TEST_REGISTER.md`; actual Backend package has no dependencies or lockfile.
- Corrected the stale PR #7 source-review SHA in `TEST_REGISTER.md`.
- These are Governance Hub documentation/manifest corrections only; no application repository or test source changed.

### Test and release status
- All test packs and manual gates remain NOT RUN / DEFERRED until 2026-12-27 under the owner's instruction.
- No PASS/FAIL result was produced by this audit. No build, PowerShell parse, Android schema generation, D1/Worker integration, CI, deployment, or real WhatsApp send was run.

### Phase 0 exit decision
- Repository/branch/commit map: COMPLETE.
- PR/branch dependency and divergence map: COMPLETE.
- App/test/migration/runtime-entrypoint inventory: COMPLETE at static inventory level.
- Governance/source discrepancies: RECORDED; stale test pins/command summary corrected.
- Local working-tree state and live production resources: UNKNOWN / NOT INSPECTED, explicitly retained as limitations.
- Phase 1 architecture/data-flow tracing: NOT STARTED. Stop here pending explicit owner direction.


### Governance write receipts — AUDIT-MASTER-001 Phase 0
- Test-pack manifest pin refresh: `5fbffe0af19e9939623d8801da54590d0413f139`.
- Test-register pin/command and Phase 0 inventory update: `55969ff052ce2f56a52642b1be4d5baa955969cb`.
- Audit protocol Phase 0 status/report update: `6148070b1397342638e54e4d72cebe14a5c60c0b`.
- Execution log Phase 0 report: `6d05c103c7e6c479a9ef98191a0e8b565bcda9c3`; final receipt append: `5b1bebc592e6a2306f5faeed469b76bcc73474b8`.
- Risk register findings: `fa8280e4df1c3de70f9c5041e52f5799ecff501e`.
- Roadmap Phase 0 gate: `ea610879f26352de89a5bcf35e10a5c647511f64`.
- Project Master live checkpoint: `c19d1eafa1e175f16d6fa604ec9e5658e2838ec5`.
- Governance PR #3 current head after these documentation updates: `c19d1eafa1e175f16d6fa604ec9e5658e2838ec5`; Draft/open/unmerged.
- All commits above are Governance Hub documentation only. No Android/Backend app or test source, branch, PR metadata, or production resource was changed.



### Phase 1 authorized and initial architecture trace — 2026-12-26

**Owner direction:** The owner explicitly authorized transition to Phase 1 after Phase 0 completion.  
**Status:** IN PROGRESS / READ-ONLY SOURCE REVIEW. Phase 2 has NOT started.

### Exact source pins
- Android PR #3: `ashrafmageed-lab/NetCards` @ `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Backend PR #7: `ashrafmageed-lab/netcards-whatsapp-automation` @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Governance branch at start of Phase 1: `governance/central-engineering-management-2026-12-26`; latest head will be recorded in the write receipt.

### Files and source areas inspected
**Android:** AndroidManifest.xml; Entities.kt; CardsDatabase.kt; CardsDao.kt; CardsRepository.kt; BackupManager.kt; BackupCrypto.kt; BackupDocumentIO.kt; HomeViewModel.kt; CategoriesViewModel.kt; HistoryViewModel.kt; HomeScreen.kt; CategoriesScreen.kt; HistoryScreen.kt; app/build.gradle.kts; recursive tree path inventory.
**Backend:** index.js; whatsapp.js; conversation.js; conversation_transaction.js; orders.js; outbound.js; outbound_dispatcher.js; card_cipher.js; card_delivery.js; security.js; runtime_config.js; whatsapp_delivery_policy.js; whatsapp_cloud_api.js; delivery_status.js; migrations 0001–0006; wrangler.toml.example; recursive tree path inventory.
**Governance:** constitution, architecture, decisions, approvals, risks, roadmap, test register, project master, master audit protocol.

### Data/control-flow trace
1. Android inventory: Compose screen → ViewModel → CardsRepository → CardsDao → Room. Imports write username/password/plan to local CardEntity; no sync/outbox/network implementation is present in PR #3 tree and AndroidManifest lacks INTERNET permission.
2. Android backup: Room snapshot → V3 JSON (including card password in plaintext in memory) → BackupCrypto PBKDF2-HMAC-SHA256/AES-256-GCM envelope → SAF document I/O. Restore decrypts/validates then performs transactional merge-only V3 import; legacy V2 import maps old numeric IDs to new local rows and generates new stable UUIDs.
3. Backend inbound: raw request body → HMAC verification unless ALLOW_UNSIGNED_WEBHOOKS is true → event normalization → unique event claim with token/lease → state-machine plan → D1 batch writes customer/session/event/reply outbox/audit.
4. Customer conversation: START → SELECT_CATEGORY → PAYMENT_METHOD → CONFIRM. The current confirmation message explicitly says no card was issued/payment was not confirmed; no reserveCard/confirmOrder call occurs.
5. Admin order: admin-protected reserve route → conditional AVAILABLE→RESERVED card claim with idempotency key → admin-protected confirm route → card/order ISSUED + audit/session update + CUSTOMER_TEXT/CUSTOMER_IMAGE queue rows.
6. Outbound: queue claim/result and safe retry helpers exist, but Worker imports neither dispatcher nor Cloud API client/card composer/cipher and has no scheduled/Queue trigger. No autonomous provider send is demonstrated.
7. Provider status: status webhook updates outbound_messages only; order/card delivery state and delivered_at/archive are not reconciled.
8. Cross-system: no Android→D1 API, auth/version contract, idempotent sync outbox, UUID mapping, server encryption-on-ingest, tombstone/conflict policy, or acceptance ACK exists.

### Findings
- AUD-SYNC-001: Android inventory has no implemented path to D1 (CRITICAL / OPEN; related RISK-0026).
- AUD-AND-001: Room card passwords remain plaintext at rest; portable backup encryption does not protect Room (HIGH / OPEN; RISK-0001).
- AUD-AND-002: History Undo can locally change ISSUED→AVAILABLE; central sync semantics require owner policy (MEDIUM / OWNER DECISION REQUIRED; RISK-0027).
- AUD-SEC-001: unsigned webhook bypass is not environment-enforced in actual Worker entrypoint (HIGH / OPEN; deployed setting UNKNOWN).
- AUD-BE-001: provider delivery status does not update order/card archive or delivered_at (HIGH / OPEN).
- Existing Backend blockers revalidated: customer CONFIRM does not order/issue; Dispatcher/provider path not wired; template policy disconnected; image/admin delivery incomplete; webhook recovery workflow absent; payment settlement policy unresolved; plan-specific random selection absent.

### Test/verification status
- No test, build, PowerShell parse, CI, D1 operation, Worker deployment, provider request, or real WhatsApp message was run.
- All seven test packs remain deferred to 2026-12-27. This owner deferral is unchanged.
- Source review is not runtime proof. Deployed Worker bindings/secrets, live D1 schema/data, Meta app settings, and local working-tree status remain UNKNOWN.

### Phase 1 remaining scope / next gate
- Complete field-level ownership/state-transition matrix and inspect all API/queue/status call sites for race, partial-commit, and replay behavior.
- Complete webhook and outbound failure/recovery path trace, including stale lease, UNKNOWN outcomes, and callback ordering.
- Complete backup/export/restore edge-case trace and status ownership rules.
- Independent specialist challenge review, then publish a consolidated Phase 1 exit report. Phase 2/implementation is not authorized by this in-progress report.


### Phase 1 — field ownership and callback edge-case trace
- Category/card identity: Android UUID stable IDs vs Backend TEXT IDs; no mapping/sync acceptance exists.
- Content ownership: Android owns local username/password/plan source data; Backend must encrypt password before D1 persistence. Current Room password remains plaintext.
- Status ownership: Android local AVAILABLE/ISSUED/TRASH must not overwrite Backend's central reservation/issuance/delivery lifecycle. Legacy V2 restore generates new UUIDs; V3 preserves UUIDs.
- Central-only entities: customer, session, order, payment claim, provider message ID, attempts, provider status.
- Delivery callback race: `applyDeliveryStatus` returns `not_found` when provider_message_id is unknown; Worker ignores that result and marks the webhook event PROCESSED. A callback arriving before provider ID persistence can be lost. Recorded as AUD-BE-002.
- Backend reservation remains FIFO/category-only; no plan filter or random selection. Approved plan-isolation/random-selection requirement remains unimplemented (RISK-0039).
- These are source-level observations only; no D1 runtime or concurrency test was run.


### Phase 1 — additional Android fulfillment-boundary finding
- Android `CategoriesScreen.kt:165-166` exports all category cards and invokes WhatsAppShareHelper.shareViaChooser; `305-306` shares available cards before purge.
- `WhatsAppShareHelper.kt:33-56` can explicitly target WhatsApp/WhatsApp Business or open ACTION_SEND chooser.
- This is a manual credential-sharing route outside D1 and can bypass DEC-0008 central delivery audit. It is not an automatic send, but it is reachable and export-all includes issued credentials.
- Recorded as AUD-AND-003 (HIGH / OPEN / OWNER POLICY CLARIFICATION REQUIRED). Preserve the legacy export/share capability until the owner defines the administrative-only boundary; no code changed.



### Phase 1 exit report — 2026-12-26

**Status: COMPLETE / READ-ONLY SOURCE TRACE. Phase 2 NOT STARTED.**

### Exit criteria
- Android local inventory/import/backup/restore flow: SOURCE-TRACED.
- Backend webhook/event/session/outbox flow: SOURCE-TRACED.
- Admin reservation/issuance flow: SOURCE-TRACED.
- Outbound queue/provider/status callback flow: SOURCE-TRACED; runtime dispatch and delivery reconciliation gaps confirmed.
- Android→D1 synchronization and field ownership: GAP CONFIRMED; no sync protocol/path implemented.
- Backup/export/restore path: SOURCE-TRACED; portable backup encryption is distinct from Room database-at-rest protection.
- Cross-boundary/ownership/API drift: RECORDED in ARCHITECTURE.md and RISKS.md.
- Independent source challenge: completed at source-review level; no runtime claim or PASS assertion.

### Consolidated Phase 1 findings
1. AUD-SYNC-001 — no Android inventory sync path to D1 (CRITICAL / OPEN).
2. AUD-AND-001 — Room card passwords plaintext at rest (HIGH / OPEN).
3. AUD-AND-002 — History Undo can change local ISSUED→AVAILABLE; sync semantics need owner policy (MEDIUM / OWNER DECISION REQUIRED).
4. AUD-AND-003 — Android category export can share credentials to WhatsApp outside D1 (HIGH / OPEN; owner policy clarification).
5. AUD-SEC-001 — Worker can bypass webhook HMAC when ALLOW_UNSIGNED_WEBHOOKS=true; production config guard is not wired (HIGH / OPEN; deployed setting UNKNOWN).
6. AUD-BE-001 — provider status updates only outbound_messages; no order/card delivered_at archive (HIGH / OPEN).
7. AUD-BE-002 — unmatched provider status callbacks are marked processed without reconciliation (HIGH / OPEN).

Existing Backend blockers remain open: customer CONFIRM does not create/confirm an order; outbound dispatcher/provider/client/card composer are disconnected from Worker; no scheduled/Queue trigger; 24-hour template policy disconnected; image/admin notification delivery incomplete; webhook quarantine recovery workflow absent; payment settlement policy unresolved; category+plan random selection not implemented.

### Exact source snapshots and repository state
- Android PR #3: `7955e4f404614825311d8173f2d07cc827ab6bdf`, Draft/open/unmerged.
- Backend PR #7: `4a92c0f4b066a68b6a16e009a2f3691b853363bf`, Draft/open/unmerged.
- Gravity integration base remains preserved and unchanged at `7651def287e6d3d41fdab966d69f441c54a66dec`.
- Governance PR #3 remains Draft/open/unmerged; final head after this report will be recorded in the receipt.
- No Android or Backend application source, tests, migrations, branches, PR metadata, or deployment settings were modified.

### Verification and limits
- No tests/builds/PowerShell parsing/schema generation/CI/Actions/CircleCI/D1 operation/Worker deployment/Meta request/WhatsApp send was run.
- All test packs remain NOT RUN / DEFERRED until 2026-12-27; no automatic execution is authorized.
- Deployed Worker env vars, live D1 schema/data, Meta settings, local working-tree state, and physical device/SAF behavior remain UNKNOWN / NOT VERIFIED.
- Phase 1 findings are source-level; no issue is marked VERIFIED FIX.

### Phase 1 exit decision
**Phase 1 COMPLETE at source-review level.** Phase 2 Android deep audit is NOT STARTED and requires explicit owner direction. No remediation or production activity is authorized by this phase report.


### Governance write receipts — Phase 1
- Architecture source trace: `4678ea667c53299612de76797af1de1def59e454`; field ownership matrix: `4e5ba611e10313af90818ed674188394a3c79d6c`; Android share boundary: `05e8d40f9f26b81fa30cc61e86d7e9c2e556613c`.
- Risk findings and callback reconciliation: `0ef00613e74e3b1f1901b8124f3383ec3186550f`, `60d6f8b70c29fde509e2cda4add917c657982c53`, `5e2d0b2099b1aeb966814fc28d8985ceb86d6456`.
- Execution trace and Phase 1 exit report: `203017f0acfd5989417724f678712f260db35e43`, `afadf4d33291ec1c6ac74843f9839ca0713a01df`, `8b64e79ce7b150034cb9970ce5800e942c1acd1e`, `4400b1bffb2ab6cb1c625fa3011a27d611cd5fef`.
- Audit protocol Phase 1 exit: `a7168dbc1227fb6cc5b27db61b718821b224ccdb`.
- Roadmap Phase 1 exit: `a7cd848283fdb69bf62871abd0ab412655260415`.
- Project Master Phase 1 checkpoint: `6c3ecb884652a2e044899a242b4516caabe46ff0`.
- Governance PR #3 final head after Phase 1 records: `6c3ecb884652a2e044899a242b4516caabe46ff0`; Draft/open/unmerged.
- All commits above modify Governance Hub documentation only. Android/Backend repositories and their PRs were not changed.



### Phase 2 Android deep audit — 2026-12-26
**Status: COMPLETE / READ-ONLY SOURCE REVIEW.** Owner selected option 2 and authorized Phase 2. No Android application source, tests, migrations, branches, or PR metadata were changed.

### Exact reviewed snapshot
- Repository: `ashrafmageed-lab/NetCards`.
- PR #3: `android/room-v2-backup-v3` @ `7955e4f404614825311d8173f2d07cc827ab6bdf`, Draft/open/unmerged.
- Governance branch: `governance/central-engineering-management-2026-12-26`; Governance PR #3 remains Draft/open/unmerged.
- Phase 2 scope: Room entities/DAO/database/migration, repository, import parser and file I/O, backup serialization/encryption/document I/O, Home/Categories/History/Trash/Settings UI and ViewModels, PIN gate, manifest/build configuration, and current PR changed-file list.

### Findings added / confirmed
1. AUD-AND-001 — card passwords are plaintext in Room at rest (HIGH / OPEN; already recorded).
2. AUD-AND-002 — History Undo can change local ISSUED to AVAILABLE (MEDIUM / OWNER POLICY REQUIRED; already recorded).
3. AUD-AND-003 — category export can manually share all credentials through Android share intents, including issued cards (HIGH / OWNER POLICY REQUIRED; already recorded).
4. AUD-AND-004 — trash restore unconditionally changes TRASH to AVAILABLE, including cards that were ISSUED before trash; prior state is not retained (HIGH / OPEN).
5. AUD-AND-005 — PIN gate has no observed background relock and uses rememberSaveable for unlocked state (MEDIUM / OPEN).
6. AUD-AND-006 — text-file import reads the entire input without a byte/row bound (MEDIUM / OPEN).
7. AUD-AND-007 — backup JSON/crypto work, including PBKDF2 600,000 iterations, executes on the caller's UI coroutine dispatcher (MEDIUM / OPEN).
8. AUD-AND-008 — clearAllData deletes cards and categories in separate DAO calls, not one transaction (LOW / OPEN).

### Positive source observations (not runtime verification)
- PR #3 migration is forward-only Room v1→v2, adds stable UUID columns/indexes and a legacy backup receipt table; it does not use destructive migration fallback in the inspected candidate.
- Backup v3 is encrypted with AES-256-GCM; PBKDF2-HMAC-SHA256 uses 600,000 iterations; restore validates and uses merge-only transactional DAO methods. Legacy v2 exact-payload receipts are inserted in the same transaction as imported rows.
- Replace-mode text import refuses empty or invalid source input before deleting AVAILABLE stock; delete+insert operations are within a DAO transaction.
- Android manifest has no INTERNET permission and keeps the local app offline in this candidate.
- Backup document reads/writes have a 14 MiB bound and use Dispatchers.IO for document stream I/O. This does not bound the separate text-import path or move backup CPU work off Main.
- PIN values are PBKDF2-hashed with random salt in SharedPreferences; this does not encrypt Room data and does not address the lifecycle relock finding.

### Verification limits
- No Gradle build, Room schema generation, Robolectric/unit/UI/instrumentation test, PowerShell parse/run, physical-device SAF/Drive roundtrip, or database migration execution was performed.
- All test packs remain NOT RUN / DEFERRED until 2026-12-27; no automatic run is authorized.
- No GitHub Actions, CircleCI, app deployment, live account access, or external messaging was used.
- Findings are source-level discoveries only; no remediation is classified VERIFIED.

### Phase 2 disposition
**Phase 2 COMPLETE at read-only source-review level.** Application remediation and test execution remain separate gated activities. Preserve all legacy functions; do not modify trash/undo/export/PIN/reset behavior without the required policy and owner review. Phase 3 is not started and requires explicit owner direction.


### Phase 3 detailed remediation planning — 2026-12-26
**Status: COMPLETE / PLAN ONLY.** Owner selected option 3. APR-0008 records that this authorization covers planning and Governance Hub documentation only.

### Reviewed governance and source pins
- Android PR #3: 7955e4f404614825311d8173f2d07cc827ab6bdf, Draft/open/unmerged.
- Backend PR #7: 4a92c0f4b066a68b6a16e009a2f3691b853363bf, Draft/open/unmerged.
- Governance PR #3 before this plan: b72417fa706c3fe6ce2f102b63edf5b33fd9ad41, Draft/open/unmerged.
- Reviewed current RISKS.md, ROADMAP.md, APPROVALS.md, DECISIONS.md, ARCHITECTURE.md, PROJECT_MASTER.md, TEST_REGISTER.md and the four project master/engineering/roadmap/testing reference files supplied in this conversation.

### Planning output
- Created a dependency-ordered remediation sequence: (0) preserve source lineage; (1) Android inventory-state integrity; (2) Android at-rest protection and backup/migration recovery; (3) Android bounded import, backup responsiveness and atomic reset; (4) Backend webhook security/idempotency/recovery; (5) encrypted card ingestion and key lifecycle; (6) customer order flow and explicit payment policy; (7) outbound dispatcher, templates, media and delivery reconciliation; (8) Android→D1 sync; (9) integrated verification and staged release readiness.
- Added P0/P1/P2 risk priority overlay without changing the underlying risk statuses.
- Recorded cross-wave hard gates and unresolved owner decisions, including payment semantics, PIN timeout, administrative export/share boundary, media source, admin notification policy, import bounds, encryption-key recovery and test execution authorization.
- Preserved DEC-0002/0007/0008 ownership boundaries and APR-0006/DEC-0006 Gravity branch protection.
- Test IDs proposed during Phase 2 remain PROPOSED; no test code or test pack commands were changed.

### Explicit non-actions
- No Android or Backend source, test, schema, migration, branch, PR description, runtime configuration or deployment resource changed.
- No build, unit/integration test, Room schema generation, PowerShell execution, CI, D1 operation, Worker deployment, Meta API call or WhatsApp message was performed.
- GitHub Actions remains prohibited; CircleCI was not used. No paid service was selected.
- No merge, branch deletion, force push, production activation or real customer fulfillment was authorized or performed.

### Phase 3 disposition
**Phase 3 COMPLETE as a detailed remediation plan only.** The plan does not mark any finding fixed or verified. Phase 4 implementation requires separate explicit owner authorization identifying the first permitted scope.



### Phase 4 first Android inventory-integrity wave — 2026-12-26
**Authorization:** APR-0009. Owner replied "٤" to authorize the first Android inventory-integrity wave only.

### Source baseline and branch
- Android repository: `ashrafmageed-lab/NetCards`.
- Existing implementation branch / PR: `android/room-v2-backup-v3`, PR #3 (Draft/open/unmerged).
- Source baseline used for initial review: `b25841766ae917a8840995db3d8c672df879ab6e`.
- New implementation head: `2f3a7e6de5009d0dfe77d4c0f3ae4f7f4ce52b30`.
- The branch already contained additional evidence-helper commits beyond the stated baseline before the first Phase 4 source commit; those changes were preserved. No branch reset or force update was used.

### Changes written
1. `CardsDao.kt` — trash restore now uses the retained `issuedAt` value to restore TRASH rows to ISSUED or AVAILABLE; restore operations are restricted to rows currently in TRASH. Local undo now updates only rows currently ISSUED and returns affected-row count.
2. `CardsRepository.kt` — propagates the affected-row count from the guarded undo operation.
3. `HomeViewModel.kt` — reports whether local undo actually changed an issued row.
4. `HistoryScreen.kt` — adds an explicit confirmation describing the local-only effect of undo; it does not claim to reverse WhatsApp delivery.
5. `CategoriesScreen.kt` — adds a warning confirmation before opening the OS share chooser for inventory credential exports, including pre-purge exports. Existing export/share capability remains available.
6. Added `CardsRepositoryTrashRobolectricTest.kt` with source cases for single issued restore, available restore, mixed restore-all, and guarded undo.

### Implementation commits
- `016fa61557537c855338708826c836b98b5e8fce` — DAO state-preserving restore and guarded undo.
- `d8501d6f88bdeff7cbf5191a57d76dd56de3581e` — repository affected-row propagation.
- `8a43aa210415f9a6145705a68e7fade8794260b0` — HomeViewModel feedback.
- `5697cc0bdc5a895f0b34a154aae6e49fd334e4f2` — History local-only confirmation.
- `16b650c42d8edb30c64bd822f23fcddcdadda0da` — export warning confirmation.
- `2f3a7e6de5009d0dfe77d4c0f3ae4f7f4ce52b30` — new trash/undo test source.

### Findings disposition
- AUD-AND-004: correction CODED; verification PENDING. No Room schema version change or migration was introduced. The implementation relies on the existing invariant that issuance sets `issuedAt` and undo clears it, while soft-delete leaves it untouched.
- AUD-AND-002: local undo is now explicitly confirmed and guarded to ISSUED rows; it affects only local Room. No central-sync behavior is implemented or implied.
- AUD-AND-003: warning barrier added before the existing share chooser. This is NOT role-based authorization; the app still lacks a verified admin-role enforcement boundary. Owner policy/authorization decision remains OPEN.
- No finding is classified VERIFIED.

### Tests and non-actions
- Test source added; all cases NOT RUN.
- No Gradle build, unit/Robolectric/UI test, schema generation, PowerShell validation, device test, backup/restore drill, CI, or test pack was run.
- No user inventory or production database was read or modified.
- No merge, PR readiness change, branch deletion, force push, deployment, D1/Worker/Meta operation, WhatsApp send, or paid service.


### PIN gate for Android credential export — 2026-12-26
**Authorization:** APR-0010. Owner explicitly approved requiring the administrator PIN before every card export.

### Source changes
- CategoriesViewModel.kt now exposes the existing local PIN presence and verification functions through the existing SettingsRepository.
- CategoriesScreen.kt retains the warning confirmation, then requires successful PIN verification before opening the Android share chooser for category exports and pre-purge exports.
- If no PIN exists, export is blocked and the UI directs the owner to Settings to enable PIN Lock/set the PIN.
- SettingsScreen.kt now requires the current PIN before allowing an existing PIN to be changed. Initial PIN setup remains available through the existing settings flow.
- Customer fulfillment remains exclusively Backend/WhatsApp under DEC-0008; this Android-only export gate does not participate in customer order processing or delivery.

### Commits / source pin
- f6635170d84cc5634e208bce37fe599614f3aea2 — expose existing PIN verification to CategoriesViewModel.
- b5d85b5d9dbc0c29f6ed706d5dc495e08a8bb397 — require PIN before export/share.
- eaec31b573f49a9cad1ed760e4912aa6e1080508 — require current PIN before changing an existing PIN.
- Android branch: android/room-v2-backup-v3; head eaec31b573f49a9cad1ed760e4912aa6e1080508; PR #3 remains Draft/open/unmerged.

### Verification and residual security notes
- Source-level checks confirmed the PIN gate is wired before shareViaChooser, no-PIN state blocks export, and changing an existing PIN invokes current-PIN verification.
- No Gradle build, unit/UI/Robolectric test, device test, CI, or test pack was run. These are NOT RUN, not PASS.
- Existing PIN is four digits and uses the existing PBKDF2-HMAC-SHA256 preference hash. No attempt throttling or Android Keystore wrapping was added in this scope; this remains a security-hardening risk and must not be represented as strong device-bound authentication.
- No Room schema/migration, inventory data, Backend, D1, Worker, Meta API, WhatsApp send, deployment, or paid service was changed.
- No merge, branch deletion, force push, or production action occurred.

## Owner instruction — defer all tests to 2026-12-27 — 2026-12-26

- Owner explicitly directed that all tests be postponed until tomorrow and handled through the existing Test Packs.
- Deferral date: 2026-12-27 (project date at time of instruction: 2026-12-26).
- Scope: PACK-QUICK, PACK-ANDROID, PACK-BACKEND, PACK-DATABASE, PACK-CONTRACT, PACK-CRITICAL, PACK-RELEASE, and all associated manual/device/schema/backup/restore verification gates.
- No tests were run as part of this action. All relevant test statuses remain NOT RUN / DEFERRED; no PASS/FAIL/VERIFIED status is inferred.
- Tomorrow's execution must be initiated by the owner/operator through the approved Test Packs runner after exact-SHA, branch, clean-tree, and evidence-root preflight. Reconcile any changed repository pins before execution.
- No automatic execution was scheduled. GitHub Actions remain prohibited; CircleCI remains unauthorized. No application source, test source, or runner logic changed in this deferral update.

## APR-0010 corrective source review — 2026-12-26
- A source-level control-flow review found a defect in the first PIN-gate implementation: the export payload was cleared when the warning dialog was confirmed, before PIN success, so the share callback had no payload to share.
- Corrected in Android commit 780d1823645910fe7121414f51c24b3157c2bf24: preserve the export in a separate short-lived UI state while PIN is pending; consume and clear it only after successful PIN verification; clear it on cancel or missing PIN.
- Re-fetched the committed source and checked the state handoff, success-only share call, missing-PIN path, and cancel cleanup. These are source-inspection checks only, not runtime tests.
- Correct PIN now reaches the share chooser by the reviewed control flow; wrong PIN/cancel/missing PIN do not call the share helper. Build, UI/Robolectric tests, device test remain NOT RUN.
- Correction to the earlier security note: SettingsRepository.kt currently uses PBKDF2-HMAC-SHA256 with 120,000 iterations for the four-digit PIN hash (not 600,000; that figure belongs to a different backup-key derivation context). The PIN hash is stored in SharedPreferences. No persistent failed-attempt throttling or Keystore-bound protection is present.
- Latest Android branch head: 780d1823645910fe7121414f51c24b3157c2bf24. PR #3 remains Draft/open/unmerged. No merge, CI, test run, deployment, or WhatsApp send.

## AUD-AND-001 / APR-0011 — Android Room card-password encryption implementation — 2026-12-26

**Authorization:** APR-0011. Owner approved implementing Room at-rest encryption and a data-preserving migration. Scope is Android only.

### Source changes
- Added CardPasswordCrypto.kt: AES-256-GCM through Android Keystore using a non-exportable per-install key alias; 12-byte randomized nonce; 128-bit authentication tag; versioned ciphertext envelope.
- Each encrypted password is authenticated with its immutable card stableId as AES-GCM AAD. The stable UUID is carried in the envelope and the CardEntity password accessor rejects ciphertext bound to another card identity. CardPasswordValue.toString redacts the plaintext.
- Entities.kt maps the existing Room password column to BLOB through a property-scoped Room converter while preserving the app-facing password String accessor and existing constructor call pattern.
- CardsDatabase.kt is now Room version 3. MIGRATION_2_3 rebuilds only the cards table, encrypts every existing password, and preserves card IDs, category IDs, stable UUIDs, usernames, plans, statuses, issuedAt/createdAt, foreign keys, and indexes. The path from Room v1 is MIGRATION_1_2 followed by MIGRATION_2_3.
- Migration checks row counts, validates every newly encrypted record against its stable UUID, and runs foreign_key_check. A failure remains inside the Room migration transaction and should roll back to the previous schema/data.
- Migration enables SQLite secure_delete before replacing the old table. The first-open security callback checkpoints/truncates the old WAL and VACUUMs the database once, including when the current card count is zero, to reduce normal SQLite free-page/WAL remnants.
- Existing portable backup format/version 3 and BackupCrypto passphrase encryption remain unchanged. BackupManager reads plaintext only through the Room converter in memory, then encrypts the portable backup; v3 and explicitly confirmed legacy v2 imports are written through the converter and stored encrypted locally.
- AndroidManifest already has allowBackup=false. Recovery from a different installation/device therefore relies on the existing user-mediated encrypted portable backup and its passphrase; the Android Keystore key itself is not exported or backed up.
- No new external dependency or paid service was added. Backend, D1, WhatsApp, and network permissions were not changed.

### Test source added/updated (NOT RUN)
- Added CardPasswordEncryptionRobolectricTest.kt for v2→v3 migration, plaintext/BLOB inspection, encrypted Room inserts, wrong-key rejection, AES-GCM tamper rejection, randomized ciphertext, stable-UUID ciphertext-substitution rejection, and injected migration-failure rollback.
- Updated CardsDatabaseMigrationRobolectricTest.kt to cover the full v1→v2→v3 path and preserve legacy data.
- Updated existing Room test fixtures to install an isolated test key provider. Existing BackupManager tests continue to cover encrypted portable backup export/restore and legacy v2 import through Room.
- No test result is PASS. All new and existing tests remain NOT RUN.

### Current source pin and status
- Android branch: android/room-v2-backup-v3.
- Latest Android source commit: 2a92f2b3c308d004fb870ae22780681fe532324a.
- Android PR #3 remains Draft/open/unmerged.
- Source-level review only. No Gradle build, KSP/Room schema generation, unit/Robolectric/UI test, PowerShell test pack, physical-device migration, backup restore drill, CI, or runtime operation was performed.
- No user inventory or production data was accessed or changed. No merge, deployment, real WhatsApp send, or paid service.

### Residual risks and release gates
- AUD-AND-001 / RISK-0001 remains CODED / VERIFICATION PENDING, not CLOSED.
- Before releasing an update to an existing installation, the owner must create an encrypted portable backup and verify a restore. A real-device v1/v2→v3 migration and backup restore are required before release approval.
- Android Keystore key availability and hardware backing vary by device. If the local key is lost while the database remains, local ciphertext cannot be decrypted; recovery requires the encrypted portable backup and passphrase. Key rotation/escrow policy is not implemented.
- secure_delete/checkpoint/VACUUM reduce ordinary SQLite remnants but cannot promise forensic erasure from flash storage or wear-levelled media.
- Plaintext necessarily exists briefly in application memory when a card is displayed/exported. The existing owner-PIN-gated manual export remains an intentional plaintext share boundary; portable backup files remain passphrase-encrypted.
- Performance at the maximum supported inventory, actual Keystore behavior, migration runtime, generated Room schema, and device restore remain unverified.

### Bounded migration refinement
- MIGRATION_2_3 now reads legacy cards in keyset batches of 256, closes each read cursor before inserting into the replacement table, and therefore avoids holding the full inventory or writing while a source cursor is active.
- The rollback fixture injects a key-provider failure after the first encrypted row has been copied, so the intended test asserts transactional rollback after partial work. Test remains NOT RUN.
- Latest Android source commit after this refinement: 2a92f2b3c308d004fb870ae22780681fe532324a.

### Portable backup cross-installation coverage
- Added a test source case that creates an encrypted portable backup under one test Keystore key, switches to a different destination key, restores the backup, and checks the destination Room record remains readable.
- This tests the intended separation between passphrase-encrypted portable backups and per-installation Room encryption. It remains NOT RUN.
- Latest Android source commit: 2a92f2b3c308d004fb870ae22780681fe532324a.

### APR-0011 independent source review — 2026-12-26
- Reviewed Android PR #3 head `2a92f2b3c308d004fb870ae22780681fe532324a` directly from the branch, including Entities.kt, CardPasswordCrypto.kt, CardsDatabase.kt, CardsDao.kt, CardsRepository.kt, BackupManager.kt, build.gradle.kts, migration tests and PR file inventory.
- Confirmed source-level design: AES-GCM/Keystore key provider, UUID AAD, BLOB TypeConverter, v1→v2→v3 migration chain, 256-row keyset batches, preservation of existing row identifiers/fields in migration SQL, transactional import path, and passphrase-encrypted portable backup compatibility. This is source inspection only, not runtime verification.
- Review finding REV-AND-001 (P2): CardsDatabaseCallback.onOpen runs WAL checkpoint and VACUUM once for every database name whose SharedPreferences marker is absent, including brand-new empty installations. This adds avoidable first-open work and makes database opening dependent on checkpoint success. Recommend distinguish a newly created DB from an upgraded legacy DB and exercise checkpoint-busy behavior. No code change made yet.
- Review finding REV-AND-002 (P1 release gate): PR enables KSP Room schema export to app/schemas, but the current branch tree and PR file list contain no generated schema JSON. A real Gradle/KSP build is required to generate and review the v3 schema; no schema was fabricated.
- Review finding REV-AND-003 (P2 coverage): current migration fixtures cover one- and two-card migrations but do not exercise more than one 256-row keyset batch. Add a 257+ row migration case and verify all rows/fields/UUID binding.
- Review finding REV-AND-004 (P2 verification): no independent Room/KSP compiler result, build result, Robolectric result, PowerShell validation or physical-device restore evidence exists. Source review cannot close the implementation.
- PR #3 has no submitted reviews or inline review threads at this checkpoint; remains Draft/open/unmerged. No source code or user data was changed during this review. No tests/build/CI/merge/deployment/WhatsApp sends occurred.
- Next action is to prepare an exact-SHA Windows verification batch and keep all tests NOT RUN until the owner separately authorizes execution.

### APR-0011 review remediation and exact-SHA test pack preparation
- Fixed REV-AND-001 in source: a newly created database now marks legacy cleanup complete in onCreate, so onOpen does not run unnecessary WAL checkpoint/VACUUM on a fresh installation. Existing databases upgraded from plaintext still run the one-time cleanup path. This is CODED / NOT RUN.
- Added NC-AND-CRYPT-009 source test: migrates 257 cards across the 256-row keyset boundary and checks every card's stable UUID, name, password, plan, status, issuedAt and createdAt. NOT RUN.
- Added fresh-database callback test and isolated per-test cleanup preference markers. NOT RUN.
- Updated Windows verification script `scripts/verify-room-v2-backup-v3.ps1`: mandatory external exact-SHA argument; checks branch, exact SHA and clean worktree; checks project Gradle version; runs KSP schema generation, all unit/Robolectric tests and debug assembly; captures logs, summary and generated Room schema outside the repository; does not use GitHub Actions or CircleCI.
- Exact Android test-batch SHA: `4d63aef786ef83c2ef2de03a64f867e3d2820cad`. Command from repository root: `.scripts/verify-room-v2-backup-v3.ps1 -ExpectedCommitSha 4d63aef786ef83c2ef2de03a64f867e3d2820cad`.
- Script was not executed or PowerShell-parsed. No Gradle/KSP/build/tests/CI/device run occurred. All test statuses remain NOT RUN.
- REV-AND-002 remains OPEN: no generated Room schema JSON exists until KSP runs. REV-AND-004 remains OPEN: no build/test/device evidence. Checkpoint-busy behavior remains fail-closed in code and needs a deliberate failure/recovery test.
- Android PR #3 remains Draft/open/unmerged. Latest source commit 4d63aef786ef83c2ef2de03a64f867e3d2820cad. No user data access/change, merge, deployment or WhatsApp send.

## 2026-12-27 — APR-0012 continuous source remediation checkpoint
- Owner authorized continuing remaining source/documentation remediation without pausing, with tests explicitly excluded. No tests, builds, CI, or runtime/device checks were run.
- Android branch android/room-v2-backup-v3 / PR #3 source changes:
  - CardsDao.clearAllDataAtomically() now wraps card deletion followed by category deletion in one Room @Transaction; CardsRepository.clearAllData() uses this transaction.
  - SettingsViewModel.clearAllData() reports success only after the transaction returns; failures receive a non-success message.
  - PIN lock state is no longer saveable across process recreation and a lifecycle observer relocks the app at ON_STOP while PIN lock is enabled.
  - Text-file import is bounded to 10 MiB, streamed in 8 KiB chunks, decoded as strict UTF-8, and read failures are reported through the existing import summary rather than crashing the coroutine.
  - Backup export/restore calls are moved to Dispatchers.Default for JSON/crypto work; Room suspend calls retain Room's own execution handling.
- Android commits in this checkpoint: c6027c32b30f7c35e33b2fbec9e47f3def0c494d, 01d89c869b6eb29118bbb777cd3ca65f5a53f8dc, 23c2c7a571777b4e11176cee7bd7bc32a45bd1ad, f078d23ee87a1f5a2ed4b96e9174b2ac16434aa8, f823646f6680f093c7935e86015f14e964f34fbb, 38c9d67a87981bfa2d1f489cfd408f8556a51bcc, d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd.
- Backend branch feat/backend-reconcile-gravity-2026-12-26 / PR #7 source corrections:
  - loadContext now selects conversation_sessions.last_event_id, which the existing non-mutating-session CAS and completion guard already consume; source inspection found the omitted projection could force legitimate unchanged-session events into retry_later.
  - APP_ENV now defaults to production; Worker fetch invokes loadRuntimeConfig and assertProductionSafeConfig before routing, connecting the existing unsigned-webhook prohibition to the actual entry point. Development must explicitly set APP_ENV=development; unsigned bypass remains development-only.
- Backend commits: d695621db2b6ede5925377188ce37f5c0634a5e6, 59653144fa743d1ec9dea78ca07d30467a718947, 4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c.
- Latest PR heads at this checkpoint: Android d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd; Backend 4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c.
- Source changes are CODED / VERIFICATION PENDING only. No tests/build/CI, no user data access/change, no D1 access, no real WhatsApp send, no deployment, no merge, and no paid service.
- Remaining high-risk Backend work is intentionally blocked where policy or prerequisites are unresolved: customer CONFIRM→issue/payment semantics; encrypted card ingestion and key lifecycle; autonomous dispatcher and WhatsApp service-window templates; image media resolution; unmatched delivery-status reconciliation; safe webhook recovery; admin notification recipient/data minimization; Android↔D1 sync. See RISKS.md.

- Follow-up after the initial APR-0012 log: moved TextFiles.readTextFromUri to Dispatchers.IO in CategoriesViewModel. Latest Android head is d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd. No tests/build were run.

## TASK-0015 — توحيد وتنظيف وثائق الحوكمة ودمج مهارات NetCards++ (2026-12-27)

- المالك: طلب صريح بتدقيق التوثيق، إزالة التكرار الوظيفي، اعتماد ملف واحد لكل وظيفة، تحديث مهارات المشروع وحفظها وربطها بسياق ChatGPT.
- النطاق: Governance Hub فقط؛ لم تتغير مستودعات Android أو Backend في هذه المهمة.
- دمج مراجع المالك الأربعة دون إنشاء نسخ موازية:
  - `00_NETCARDS_PROJECT_MASTER.md` → `PROJECT_MASTER.md` كفهرس + `CONSTITUTION.md` كدستور كامل.
  - `01_ENGINEERING_SKILLS_AND_TEAM.md` → `ENGINEERING_TEAM.md` كمرجع المهارات الوحيد.
  - `02_IMPLEMENTATION_ROADMAP.md` → `ROADMAP.md`.
  - `03_TESTING_AND_FREE_CI_STRATEGY.md` → `GOVERNANCE/PROTOCOL.md` + `TEST_REGISTER.md` + `TEST_PACKS/` حسب ملكية الوظيفة.
- توحيد الملفات:
  - اختصار `PROJECT_MASTER.md` إلى فهرس وحالة وروابط فقط.
  - استكمال `CONSTITUTION.md` من دستور المالك الكامل.
  - تحديث `ENGINEERING_TEAM.md` بمصفوفة المهارات التقنية للتخصصات الثمانية، إجراءات التفويض والمراجعة، وطريقة تحميل المرجع من ChatGPT.
  - اختصار `ROADMAP.md` إلى المراحل والأولويات والبوابات الحالية.
  - إبقاء `AUDIT/MASTER_DEEP_ENGINEERING_AUDIT.md` منهجية تدقيق فقط؛ تفاصيل التنفيذ في هذا السجل والمخاطر في RISKS.
  - تسوية معرفات المخاطر المكررة: نقل follow-ups إلى السجلات الأصلية، دمج المخاطر المتطابقة، وإصدار RISK-0042/0043/0044 للمخاطر المستقلة التي كانت تحمل أرقامًا مكررة. جدول aliases في RISKS.md يحفظ المراجع التاريخية.
  - تحديث TEST_REGISTER وREADME/manifest لحزم الاختبار، وتحديث SHAs المصدر إلى Android `d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd` وBackend `4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c`.
  - إضافة حاجز fail-closed في مشغّل الاختبارات: لا يسمح بالتنفيذ إلا عند `testsAuthorized=true` و`authorizationStatus=APPROVED` في manifest بعد موافقة جديدة. الوضع الحالي NOT_AUTHORIZED.
  - إضافة APR-0013 في سجل موافقات المالك وتحديث README وCHANGELOG.
- Commits لهذه المهمة:
  - PROJECT_MASTER: `68385d0d0942bfa92ca39627df3cf9cc2ceeff26`
  - ROADMAP: `21930571ce2493f8fe011fc54ea8e4a3cdbf12c7`
  - CONSTITUTION: `7b2609681730be83b924b454ef139256a8ceebb6`
  - AUDIT methodology: `1db520c48416a55c39a28b26d2698e3fcac49166`
  - ENGINEERING_TEAM skills: `a959f30ea6f4a4cca7452f6296ec7c69df061046`
  - RISKS canonical IDs: `bd3dbf4c789ceed956d74d12fd79c7b2cdc1dd15`; status freshness: `176b5ed37a00b4015c1d71f62781b74464f5d2d6`
  - TEST_REGISTER: `7543086b06327e14f8ec566764f8de990631af07`
  - Test manifest: `905f10971147d3ead66b42e93c075c08aba0a1d5`
  - Test runner fail-closed guard: `a464eaa89eeda60520e52108aea73f22e2d38129`
  - Test pack README: `dd708bfeb1c1c5cc18c8e452efb649adbd6ac689`
  - APPROVALS APR-0013: `3a0393cd383a010d4aee087c4d8ac69aa3c50d97`
  - Governance README: `9877bcc9f08e5560fe42685cd51ab2e772e9b499`
  - CHANGELOG: `19d3bd8db3eb18cf00bae65d82539eeeffa574a7`
- الحالة: توثيق مكتوب على فرع الحوكمة؛ لم يُدمج. لا يوجد حذف لملفات ذات محتوى فريد.
- التحقق: تمت مراجعة هيكل العناوين ومعرفات المخاطر بعد التوحيد؛ لم يتم تشغيل أي اختبار تطبيق أو بناء أو PowerShell أو CI.
- الاختبارات: NOT RUN / DEFERRED بموجب APR-0012. لا PASS جديد.
- لم يتم تغيير Android أو Backend، ولم يتم الوصول إلى بيانات مخزون أو D1، ولم تُرسل رسائل أو يُنشر إنتاج.


### TASK-0015 follow-up — final governance receipts
- Added APR-0013 documentation-only approval and reflected it in the Project Master index.
- Final follow-up commits: APPROVALS `3a0393cd383a010d4aee087c4d8ac69aa3c50d97`; Governance README `9877bcc9f08e5560fe42685cd51ab2e772e9b499`; CHANGELOG `19d3bd8db3eb18cf00bae65d82539eeeffa574a7`; PROJECT_MASTER APR-0013 status `08fdb8ac1fa92d541e482c15e187046b6dfc5b4d`.
- Governance PR #3 description replaced with a current-state summary and links to the canonical skills and execution records. PR remains Draft/open/unmerged; current head before this final log receipt was `08fdb8ac1fa92d541e482c15e187046b6dfc5b4d`.
- No tests/build/CI/PowerShell/runtime/device checks were run. No application repository was changed in TASK-0015.


## TASK-0016 — إعادة تدقيق Backend PR #7 على الرأس الحالي (2026-12-27)

- الهدف: إعادة التحقق من مخاطر دورة العميل والطابور والتشفير والوسائط واستعادة Webhooks بعد تحديث PR #7، بدل الاعتماد على ملاحظات SHAs تاريخية.
- المستودع: `ashrafmageed-lab/netcards-whatsapp-automation`.
- الفرع/PR: `feat/backend-reconcile-gravity-2026-12-26` / PR #7.
- SHA الدقيق الذي تمت مراجعته: `4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c`.
- الملفات المفحوصة: `index.js`, `conversation_transaction.js`, `conversation.js`, `orders.js`, `outbound.js`, `outbound_dispatcher.js`, `runtime_config.js`, `card_cipher.js`, `card_delivery.js`, `delivery_status.js`, `whatsapp.js`, `whatsapp_cloud_api.js`, migrations 0001 و0003–0006، و`wrangler.toml.example`.
- النتائج المؤكدة:
  - جلسة العميل تصل إلى CONFIRM، لكن لا يوجد handler لتأكيد العميل أو إنشاء الطلب/الحجز/الصرف؛ الرسالة التالية تسقط إلى رد START العام. confirmOrder متاح فقط عبر مسار إداري محمي.
  - لا يوجد scheduled() أو استدعاء runtime لـdispatchOutboundMessage؛ إعداد Wrangler المثال لا يحتوي Cron Trigger.
  - card_cipher وcard_delivery وحدتان غير موصولتين بمدخل Worker؛ لم يظهر مسار إدخال ومزامنة يشفر كلمة المرور قبل حفظها في D1.
  - CUSTOMER_IMAGE يُدرج في الطابور دون حل وسائط أو إرسال صورة موصول بالـWorker.
  - FAILED وRECEIVED في Webhooks يعزلان دون مسار إداري آمن للفحص والاستعادة.
  - أداة إشعار الإدارة تبني نصًا يحوي بيانات دخول صريحة؛ لا تُوصل قبل تحديد مستلم وصلاحيات وتقليل بيانات ومراجعة أمنية.
  - Migration 0003 تضع unique partial index على (order_id, kind)، وهو دليل إيجابي على منع تكرار صف outbound لنفس نوع الرسالة والطلب؛ لا يثبت الإرسال أو التسليم.
- الملفات الحوكمية المحدثة في نفس المرحلة: RISKS.md وEXECUTION_LOG.md فقط.
- الاختبارات: NOT RUN / DEFERRED وفق APR-0012. لم يتم تشغيل build أو CI أو PowerShell أو runtime أو device checks.
- لا تغييرات في Android أو Backend source، ولا D1 أو رسائل حقيقية أو نشر أو دمج أو تكلفة مدفوعة.
- القرار المطلوب من المالك قبل تنفيذ CONFIRM: هل يكفي إقرار العميل بوسيلة الدفع للسماح بالحجز والصرف التلقائي، أم يجب تعليق الطلب حتى اعتماد التحصيل من الإدارة؟ يظل RISK-0033 مفتوحًا حتى قرار صريح.


## TASK-0017 — اعتماد سياسة الصرف التلقائي بعد إقرار وسيلة الدفع (2026-12-27)

- سؤال المالك: هل يكفي اختيار العميل لوسيلة الدفع لبدء الصرف التلقائي، أم ينتظر اعتماد الإدارة؟
- رد المالك: «أ» — اعتماد الخيار الأول.
- القرار المعتمد: DEC-0009. الموافقة: APR-0014.
- المعنى: عند اختيار العميل CASH أو BANK_TRANSFER أو VODAFONE_CASH أو INSTAPAY، يسمح النظام بإنشاء الطلب وحجز الكارت وصرفه تلقائيًا دون انتظار الإدارة.
- قيد مالي صريح: هذا اختيار/إقرار من العميل وليس إثباتًا لوصول الأموال. لا تسجل قاعدة البيانات أن المبلغ تم تحصيله أو تسويته دون دليل مستقل. لا يوجد تكامل دفع مدفوع معتمد.
- تحديثات الحوكمة: DECISIONS.md، APPROVALS.md، ROADMAP.md، RISKS.md. تم تعديل aliases الخاصة بـRISK-0033 لتتفق مع القرار؛ الحالة الآن POLICY DECIDED / IMPLEMENTATION AND VERIFICATION PENDING.
- Commit تحديث القرار: `473ca8d407cc6b15fe4d5e006ada559a62ce7ac0`.
- Commit الموافقة: `027d03c8d1c9e3b49f9e8d8257af706c1fb0c082`.
- Commit خارطة الطريق: `5c56288fcb980fb649b2b334a33246a841b54628`.
- Commit سجل المخاطر: `be63e2cebadaba13824ae72c20471cdcd2251dcd` ثم تسوية العبارات التاريخية: `882da22562ad980e2e9b6187e5133498b670313a`.
- النطاق التنفيذي التالي: استكمال مسار Backend على فرع PR #7 الحالي بحيث يكون الحجز والصرف وربط Webhook وOutbox آمنًا من التكرار، دون تشغيل اختبارات أو تفعيل الإرسال الحقيقي.
- الاختبارات: NOT RUN / DEFERRED بموجب APR-0012. لا build أو CI أو Runtime/PowerShell.
- لا D1 حي، ولا رسائل حقيقية، ولا تفعيل Cron/الإرسال في بيئة منشورة، ولا نشر أو دمج أو خدمة مدفوعة.


## TASK-0018 — تنفيذ الصرف التلقائي الذري من محادثة WhatsApp (2026-12-27)

- التفويض: استمرار الإصلاحات المصدرية بموجب APR-0012؛ الاختبارات والبناء وCI وPowerShell وRuntime وD1 الحي وفحوص الأجهزة مستثناة. لا دمج أو نشر أو إرسال حقيقي.
- القرار الحاكم: DEC-0009 / APR-0014 — اختيار وسيلة الدفع المسموحة من العميل يكفي لبدء الحجز والصرف تلقائيًا دون موافقة إدارية. هذا الإقرار ليس إثبات تحصيل.
- المستودع: `ashrafmageed-lab/netcards-whatsapp-automation`.
- الفرع/PR: `feat/backend-reconcile-gravity-2026-12-26` / PR #7، ما زال Draft/Open/Unmerged.
- التغييرات المصدرية:
  - `backend/src/conversation_transaction.js`: اختيار وسيلة الدفع الجديد في حالة PAYMENT_METHOD يفعّل مسار autoIssue. ضمن D1 batch واحدة، تُحفظ ملكية webhook token وCAS للجلسة، ثم يُحجز كارت AVAILABLE من الفئة النشطة، وينشأ Order بمفتاح `wa-event:<providerEventId>`، ويُحوّل الكارت والطلب إلى ISSUED، وتُحدّث الجلسة إلى COMPLETED. تُسجل Audit بدون بيانات الكارت، وتُضاف صفوف CUSTOMER_TEXT/CUSTOMER_IMAGE للطلب، ورد العميل المرتبط بـsource_event_id، ثم يكتمل webhook.
  - تم تقوية session CAS بشرط `last_event_id` السابق بالإضافة إلى revision.
  - مسار نفاد المخزون لا ينشئ Order أو يصرف كارتًا، ويعيد الجلسة إلى PAYMENT_METHOD حتى يستطيع العميل المحاولة لاحقًا.
  - `backend/src/conversation.js`: تحديث صياغة رسالة التأكيد لتتفق مع الصرف التلقائي، مع التنبيه أن وسيلة الدفع إقرار وليست إثبات تحصيل.
- Backend commits:
  - `f4eb06ff29e64131155465569db9143db5a0d636` — atomic customer reserve/issue handoff.
  - `e2507fdcea80bfe16fd28cefa3107dc45d12f2e0` — bind idempotency key in reply outbox and correct batch count checks.
  - `7b2ce910c0200455c9694beb8b478efbddb3920b` — align customer confirmation copy.
- Backend PR #7 latest HEAD: `7b2ce910c0200455c9694beb8b478efbddb3920b`.
- Governance updates: RISK-0033 now records policy decided/source implemented/verification pending; RISK-BE-CUSTOMER-ORDER-FLOW-0001 is partially mitigated in source but remains a release blocker pending verification and delivery wiring.
- Important remaining blockers: no autonomous outbound Dispatcher trigger; no verified customer text/image provider dispatch; card ingestion/encrypt-before-persist and key lifecycle remain incomplete; WhatsApp service-window/template/media handling remains unwired; webhook quarantine recovery and Android↔D1 sync remain unresolved.
- Verification status: CODED / VERIFICATION PENDING. No test source was executed, no build/check, no CI, no PowerShell, no D1 operation, no Worker runtime, no device test.
- Safety boundaries preserved: no payment settlement status set; no real WhatsApp send; no production activation/deployment; no merge; no paid service; Android repository unchanged.


### TASK-0018 follow-up — source review correction and final SHA pin

- Source review found and corrected a batch-result count reference in `conversation_transaction.js`; the final required base statements are checked explicitly (customer upsert, session CAS, mark-ready, customer reply outbox, audit, event completion).
- Category lookup now rejects inactive categories before moving the session into auto-issuance.
- Final Backend commit: `7c042a3c33b773eb38f775083c84772236969dc9`; final PR #7 head checked from GitHub: `7c042a3c33b773eb38f775083c84772236969dc9`.
- Updated Governance current source pins in RISKS, ROADMAP, TEST_REGISTER, TEST_PACKS README and manifest. Manifest still explicitly has `testsAuthorized=false` / `NOT_AUTHORIZED`.
- No tests, build, static check, CI, PowerShell, runtime, D1, or device checks were run. These are source corrections only; all behavior remains VERIFICATION PENDING.


## TASK-0019 — ربط Scheduled Outbound Dispatcher بمسار Worker مع تعطيل التشغيل (2026-12-27)

- التفويض: إصلاحات مصدرية وتوثيق فقط بموجب APR-0012؛ لا تشغيل اختبارات أو بناء أو CI أو PowerShell أو Runtime/D1 أو إرسال حقيقي أو نشر.
- المستودع: `ashrafmageed-lab/netcards-whatsapp-automation`، الفرع `feat/backend-reconcile-gravity-2026-12-26`، PR #7.
- التغييرات:
  - `backend/src/outbound.js`: إضافة `listDueOutboundTextMessageIds` لاختيار دفعة محدودة بحد أقصى 50 (القيمة الافتراضية 10)، مع احترام status/retryability/next_attempt_at/max_attempts/lease expiry/delivery_uncertain.
  - يقتصر الاختيار على CUSTOMER_TEXT، ويشترط أن يكون العميل داخل نافذة 24 ساعة وفق `customers.last_seen_at`. لا تُرسل الرسائل خارج النافذة؛ لا يوجد template path بعد.
  - ترتيب الرسائل النهائي بعد follow-up: نص بيانات الكارت يُعالج أولًا؛ لا يصبح رد تأكيد الصرف المرتبط بالحدث مؤهلًا إلا بعد تسجيل نص الكارت بحالة SENT/DELIVERED/READ. إذا فشل الإرسال أو كانت النتيجة UNKNOWN يبقى الرد محجوبًا.
  - `backend/src/index.js`: إضافة scheduled() وrunScheduledOutbound؛ يستخدمان Cloud API الرسمي، claim/result leases، card AES-GCM decryptor وcustomer text composer. معالجة الدفعة تسلسلية ومحدودة.
  - لا تُدرج رسائل CUSTOMER_IMAGE ضمن الاختيار؛ تبقى في الطابور إلى أن يتوفر media resolver ومسار إرسال صورة معتمد.
  - `backend/wrangler.toml.example`: `WHATSAPP_SEND_ENABLED=false` و`OUTBOUND_DISPATCH_ENABLED=false`، وإعداد Cron مكتوب كتعليق فقط. لم يتم تفعيل Cron في أي بيئة.
- Backend commits ضمن TASK-0019:
  - `daa9245e9a296a833df9d4802560772d47717cd2` — due text candidate selection.
  - `7e1a68a250fe86e6941688c52db316b0b8075440` — Worker scheduled dispatcher wiring.
  - `a762b1275160a1eaba8a2d97154f81a8d65e478d` — exclude empty conversation replies.
  - `f912114e925d4f7f792f8a948bb5c1b4e7c3b43a` — fail-closed flags and commented Cron configuration.
  - `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca` — card-text-before-acknowledgement ordering guard.
- Backend PR #7 final/current HEAD: `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`.
- الحالة: CODED / VERIFICATION PENDING / NOT ACTIVATED. وجود scheduled() في المصدر لا يعني أن Cron يعمل؛ إعداد Cron ما زال معلقًا، والإرسال معطل بعلمين مستقلين.
- القيود المتبقية: لا image media resolver؛ لا template dispatch خارج 24 ساعة؛ card ingestion/encrypt-before-persist/key lineage غير مكتمل؛ لا إثبات D1 concurrency أو Worker runtime.
- Governance: تحديث RISKS وROADMAP وTEST_REGISTER وTEST_PACKS README والـmanifest. الاختبارات تظل NOT AUTHORIZED.
- لا تغيير في Android. لا D1 حي، لا WhatsApp sends، لا نشر أو دمج أو خدمة مدفوعة.


### TASK-0019 follow-up — order of customer issuance messages

- Adjusted due-message ordering so the card CUSTOMER_TEXT row is processed before the linked conversation acknowledgement.
- A linked issuance acknowledgement is now eligible only after the card text row has a durable SENT/DELIVERED/READ state. If card text is not sent or its outcome is UNKNOWN, the acknowledgement remains queued; this avoids telling the customer the card is ready before the credential text has been accepted.
- The card text row itself remains eligible only when an active encryption key is configured and the customer is inside the 24-hour service window.
- Final Backend commit after this guard: `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`.
- This is source inspection only. No tests/build/static checks/CI/PowerShell/runtime/D1/device checks were run; cron and both send/dispatch flags remain disabled.
- Governance exact-SHA pins updated; manifest remains NOT_AUTHORIZED.


## TASK-0020 — تدقيق مصدر صورة تذكرة الكارت في Android مقابل Backend (2026-12-27)

- الهدف: تحديد ما إذا كان يمكن إعادة استخدام صورة الكارت التي يعرضها/يشاركها التطبيق القديم في تسليم WhatsApp الآلي دون إنشاء قناة صرف Android موازية.
- Android source inspected: PR #3 HEAD `d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd`.
- الملف: `app/src/main/java/com/example/cardsmanager/share/VoucherTicketGenerator.kt` (blob `339d26b278d4136298823219e1355c6ec7324bfc`).
- النتيجة المؤكدة: `VoucherTicketGenerator.createVoucherBitmap` يرسم تذكرة 1000×620 تحتوي اسم الفئة والخطة واسم المستخدم وكلمة المرور. `saveVoucherToCache` يحفظ PNG في cache الخاص بالتطبيق، و`shareVoucherImage` يستخدم Android ACTION_SEND/Chooser لمشاركة الصورة والنص يدويًا.
- الملف `WhatsAppShareHelper.kt` يوفر مشاركة نصية محلية عبر ACTION_SEND فقط. هذه ليست واجهة Cloud API ولا ترفع صورة إلى Backend.
- Backend source inspected at final PR #7 HEAD `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`: `whatsapp_cloud_api.js` يدعم إرسال صورة باستخدام media ID أو link موجود، لكنه لا يرفع media ولا يولد صورة؛ scheduled dispatcher يستبعد CUSTOMER_IMAGE عمدًا.
- الاستنتاج: مولد Android الحالي قابل للاستفادة منه كمرجع تصميم فقط؛ لا يجوز اعتبار ملف cache المحلي مصدرًا دائمًا أو قناة تسليم آلية. إعادة استخدام ACTION_SEND ستخالف DEC-0008 (Backend وحده يسلم العملاء). يجب تصميم مسار Backend آمن لتوليد/رفع الصورة مع حماية بيانات الدخول ومدة صلاحية الوسائط قبل فك حظر CUSTOMER_IMAGE.
- لا تغييرات في Android أو Backend source ضمن هذه المهمة. لا اختبارات/build/CI/PowerShell/runtime/D1/device checks، ولا رسائل حقيقية أو نشر أو دمج أو تكلفة مدفوعة.
- المخاطر المالكة: RISK-0032 وRISK-BE-CARD-DELIVERY-WIRING-0001.


## TASK-0021 — فصل إحصائيات الواجهة عن تحميل مخزون الكروت بالكامل (2026-12-27)

- المستودع: `ashrafmageed-lab/NetCards`، PR #3، الفرع `android/room-v2-backup-v3`.
- مصدر قبل التعديل: `d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd`.
- تشخيص مؤكد: `CardsRepository.getCategoriesWithStats()` كان يجمع Flow للفئات مع `allCards`، فيحمّل جميع CardEntity إلى الذاكرة ثم ينفذ filter/count لكل فئة في Kotlin. HomeViewModel وCategoriesViewModel يشتركان في هذا التدفق. هذا تحميل زائد لمسار لا يحتاج إلا إلى أرقام، ويتضمن materialization لكائنات بيانات الكروت المشفرة.
- التغييرات المصدرية:
  1. `Entities.kt`: إضافة `CategoryStatsProjection` ببيانات الفئة وأعداد متاحة/مصروفة/إجمالي فقط.
  2. `CardsDao.kt`: إضافة Room Flow query يستخدم LEFT JOIN وGROUP BY وconditional SUM/COUNT لحساب الإحصائيات داخل SQLite.
  3. `CardsRepository.kt`: استبدال combine(allCategories, allCards) بقراءة projection خفيف وتحويله إلى نموذج الواجهة الحالي.
- الحفاظ على السلوك: totalCount يشمل جميع حالات الكارت بما فيها TRASH كما كان سابقًا؛ availableCount وissuedCount يحسبان AVAILABLE وISSUED فقط. الفئات التي لا تحتوي كروتًا تبقى ظاهرة بأعداد صفرية بفضل LEFT JOIN.
- لا تغيير في Room entities المخزنة أو إصدار قاعدة البيانات أو migrations أو وظائف الشاشات. التغيير لا يحتاج migration حسب التصميم لأنه Projection/Query فقط.
- Commits:
  - `c98ef01803e35ee80b05282f14ccf82dda5c55ec` — projection model.
  - `e844ed5249a07e894f90d37ce5258f20ee9200a6` — aggregate DAO query.
  - `7ed774641255392e538088b20db8de3b8725b483` — repository mapping and removal of in-memory full-card aggregation.
- Android PR #3 current HEAD: `7ed774641255392e538088b20db8de3b8725b483`.
- Expected benefit: يقلل نقل الصفوف والكائنات إلى الذاكرة ويجعل قاعدة البيانات تحسب الإحصائيات؛ لم يتم قياس زمن أو RAM.
- Required verification (NOT RUN): Room/KSP query compilation, empty category, mixed statuses including TRASH, multiple categories, reactive invalidation after card changes, parity with old counts, and UI responsiveness on large inventory.
- الحالة: CODED / VERIFICATION PENDING. لا اختبارات أو Build أو KSP أو CI أو PowerShell أو جهاز.
- Governance: تحديث RISK-AND-CATEGORY-STATS-001 وROADMAP وTEST_REGISTER وحزمة exact-SHA. لا تغيير في Backend، لا D1، لا WhatsApp sends، لا نشر أو دمج.


## TASK-0022 — تنفيذ فلتر سجل الصرف داخل Room (2026-12-27)

- المستودع: `ashrafmageed-lab/NetCards`، PR #3، الفرع `android/room-v2-backup-v3`.
- مصدر ما قبل التعديل: `7ed774641255392e538088b20db8de3b8725b483`.
- التشخيص: `HistoryViewModel` كان يجلب كل الكروت المصروفة المطابقة للبحث ثم ينفذ فلتر الفئة في Kotlin؛ وبالتالي تحميل سجلات فئات أخرى لا تحتاجها الشاشة.
- التغيير:
  1. `CardsDao.searchIssuedCards(query, categoryId)` ينفذ شرط البحث والفئة وحالة ISSUED في SQL.
  2. `CardsRepository` يمرر معاملي البحث والفئة إلى Room دون تصفية القائمة في الذاكرة.
  3. `HistoryViewModel` يجمع معاملي البحث والفئة ثم يستخدم `flatMapLatest` لاستبدال الاستعلام عند تغيير أي منهما.
  4. إضافة اختبار مصدر `searchIssuedCards_appliesSearchAndCategoryFilterInDatabase` لحالات البحث والفئة واستبعاد AVAILABLE.
- ترتيب النتائج أصبح `issuedAt DESC, id DESC` لضمان ترتيب حتمي عند تساوي التوقيت.
- لا تغيير في مخطط Room أو migrations أو الاعتماديات أو واجهة المستخدم.
- Commits:
  - `33558eda020d2c4086c20b82e08258202ff5165d` — DAO query.
  - `051a11be6506abd065b3af5de28f75d4afee18d7` — Repository contract.
  - `09c80f891bd1a5cffb1b8247c492ebc3c49e3307` — HistoryViewModel query flow.
  - `5ebc35c5d3680295511a6455f82dcc6f66c983b6` — DAO test source.
- Android PR #3 current HEAD: `5ebc35c5d3680295511a6455f82dcc6f66c983b6`.
- الحالة: CODED / VERIFICATION PENDING. الاختبار أضيف ولم يُشغّل. لا Build أو KSP أو CI أو PowerShell أو جهاز.
- النطاق المتبقي: القوائم الكاملة في شاشة الفئة وسلة المهملات وسجل الصرف عند عدم وجود فلتر ما زالت غير محدودة؛ التصدير الكامل يظل عملية مقصودة لكنه يحتاج تقييمًا لأحجام المخزون الكبيرة. لا يتم إدخال Paging 3 قبل تصميم سلوك تحميل تدريجي يحافظ على كل وظائف الإدارة.
- لا تغيير Backend، لا D1، لا WhatsApp sends، لا نشر أو دمج أو خدمات مدفوعة.


## TASK-0023 — تثبيت هوية عناصر القوائم في Compose (2026-12-27)

- المستودع: `ashrafmageed-lab/NetCards`، PR #3، الفرع `android/room-v2-backup-v3`.
- مصدر البداية: `5ebc35c5d3680295511a6455f82dcc6f66c983b6`.
- التغيير: إضافة مفاتيح ثابتة مبنية على Primary Key المحلي إلى عناصر LazyColumn/LazyRow في:
  - قائمة الفئات: `CategoryEntity.id`.
  - قائمة كروت الفئة: `CardEntity.id`.
  - فلاتر الفئات في سجل الصرف: `CategoryEntity.id`.
  - صفوف سجل الصرف: `CardEntity.id`.
  - صفوف سلة المهملات: `CardEntity.id`.
- الهدف: تثبيت هوية الصف عند الإضافة/الحذف/تغير القائمة، ومساعدة Compose على مطابقة العناصر وتقليل إعادة إنشاء/ربط الصفوف غير المتغيرة. لا يقلل هذا وحده عدد الصفوف التي يجلبها Room ولا استهلاك الذاكرة الخاص بالقائمة الكاملة.
- لا تغيير في DAO أو Room schema أو migrations أو ترتيب النتائج أو وظائف الحذف/الاستعادة/التصدير.
- Commits:
  - `bfe342f2093f3600fdeb628dd3d660b8886cf29d` — stable category keys.
  - `4043a6bf2093f64a8f6c9ade33b791ccd77a3095` — stable category-card keys.
  - `5a1d7023f5cc5064338413bfa7d26e751d897f38` — stable history category-filter keys.
  - `aa51d7162141757769b5059af41d0fa35146002f` — stable issued-history keys.
  - `4d6854fee2386cfb40279cee5f625a81a891e3cd` — stable Trash keys.
- Android PR #3 current HEAD: `4d6854fee2386cfb40279cee5f625a81a891e3cd`.
- الحالة: CODED / VERIFICATION PENDING. لا Compose UI tests أو build أو KSP أو قياس أداء أو جهاز.
- تبقى القوائم غير محدودة في الذاكرة؛ تصميم Paging/keyset incremental loading ما زال منفصلًا ويتطلب الحفاظ على إجراءات bulk restore/delete/export/undo.
- لا تغيير Backend، لا D1، لا WhatsApp sends، لا نشر أو دمج أو خدمات مدفوعة.


## TASK-0024 — تحميل تدريجي لقوائم الكروت مع الحفاظ على التحديث الحي والعمليات الكاملة (2026-12-27)

- المستودع: `ashrafmageed-lab/NetCards`، PR #3، الفرع `android/room-v2-backup-v3`.
- مصدر البداية: `4d6854fee2386cfb40279cee5f625a81a891e3cd`.
- المشكلة: Room كان يعيد كل عناصر قائمة الفئة وسلة المهملات وسجل الصرف إلى الذاكرة، رغم أن Compose LazyColumn لا يرسم إلا العناصر الظاهرة.
- التغيير:
  1. `CardsDao.getCardsByCategory` يضيف LIMIT.
  2. `CardsDao.getTrashCards` يضيف LIMIT، مع بقاء count query مستقلًا لإظهار العدد الحقيقي.
  3. `searchIssuedCards` يضيف LIMIT، وأضيف `countSearchIssuedCards` لعدد نتائج البحث/الفئة الكامل.
  4. Repository يمرر حد القائمة ويعرض تدفق العدد الكامل.
  5. CategoriesViewModel وHistoryViewModel يبدأان بـ100 عنصر، ويزيدان الحد بمقدار 100 عند طلب المستخدم. تغيّر الفئة أو البحث يعيد سجل الصرف إلى أول 100.
  6. CategoryDetailView وTrashScreen وHistoryScreen تعرض عدد المعروض من الإجمالي وزر تحميل المزيد.
  7. أزرار استعادة الكل وتفريغ Trash والتصدير تظل عمليات DAO كاملة مستقلة عن حد العرض؛ التصدير يستمر باستخدام استعلاماته الكاملة المقصودة.
  8. التدفقات ما زالت Room Flow؛ الإضافة والحذف والاستعادة وتغيّر الحالة تعيد تحديث القائمة المحدودة تلقائيًا.
- الحفاظ على السلوك:
  - ترتيب الفئة كما كان: `status ASC, id ASC`.
  - ترتيب Trash كما كان: `id DESC`.
  - ترتيب السجل كما كان: `issuedAt DESC, id DESC`.
  - لا offset؛ الحد يتوسع على بادئة مرتبة ثابتة لتجنب فجوات/تكرار الصفحات عند تغير البيانات بين الطلبات.
  - لا تغيير في Room schema أو migrations أو dependencies.
- Commits:
  - `f7377f44f46973332ab31bc036282606ce129c64` — bounded DAO queries and full result count query.
  - `764c09edcc4cb22b76ff9a3069264e92c6c7574b` — repository contracts.
  - `20acc515c422c908f2cafd1913d48bb4444f11b5` — category and Trash ViewModel limits.
  - `f7534b2e326087a9cb6e80f7828ec7229552eb7f` — history ViewModel limit and count.
  - `96a237e7f50e9ff723cc2b31c3310e7fb216e42d` — category and Trash screen integration.
  - `322dae94ff15d445ec871951ed45c19c21611c7c` — Trash load-more UI and full-count dialogs.
  - `2ca6db6f74f6907a2bff8aae56e59ab6c57a38c0` — history load-more UI.
  - `ed289acec9da28c52f5b054961cc5af64709ec43` — DAO query limit/count/order test source.
  - `65af80c6a53b70820b913189678d51015e95c35d` — use total Trash count for bulk controls.
  - `8384c4d9ecc6772301b58360117d20a03ff24ae4`, `6b2996863916ed72ae0e0928467d0c795247d488`, `eb556f231f1881143e04ad2d6cdb867f56b2f244` — hide load-more until initial rows arrive.
  - `dfe34481a2568026264f25c3f63255db8dde326c` — assert deterministic category/Trash order.
- Android PR #3 current HEAD: `dfe34481a2568026264f25c3f63255db8dde326c`.
- الحالة: CODED / VERIFICATION PENDING. اختبارات DAO أضيفت ولم تُشغّل. لا Build أو KSP أو Compose test أو قياس RAM/زمن أو جهاز.
- Trade-off: هذه آلية progressive LIMIT-prefix وليست keyset cursor pages؛ كل ضغط يوسع LIMIT ويعيد جلب البادئة من البداية. الحد الأولي 100 يقلل التحميل الافتراضي، لكن إذا طلب المستخدم كل الصفوف فستكبر القائمة في الذاكرة تدريجيًا. يمكن الانتقال لاحقًا إلى keyset paging بعد اختبار المحافظة على ترتيب/تحديثات Room والعمليات الإدارية.
- لا تغيير Backend، لا D1، لا WhatsApp sends، لا نشر أو دمج أو خدمات مدفوعة.


## TASK-0025 — Android import/export workload isolation and PIN-before-materialization (2026-12-27)

- Android repository: `ashrafmageed-lab/NetCards`, PR #3, branch `android/room-v2-backup-v3`.
- Source head after this task: `bd4a9567adaaaeb884c247edf4b4575f8fa7f8ed`.
- Source review found two UI-thread workload issues:
  1. `CategoriesViewModel.importBatch()` parsed the full imported text on the ViewModel's main coroutine.
  2. `getCardsExportText()` formatted the full selected export set into a plaintext credential string on the main coroutine after DAO retrieval.
- Source changes:
  1. Move `CardTextParser.parse()` to `Dispatchers.Default`.
  2. Move `CardTextParser.exportToText()` to `Dispatchers.Default`.
  3. Replace plaintext export payloads in Compose pending state with a small descriptor (category ID, available-only flag, title). Fetch/decrypt/format credentials only after the owner warning and successful local administrator PIN verification, immediately before opening the existing Android share chooser.
- Existing export scope is preserved: full category export and pre-purge AVAILABLE-only export still include the full intended set, not the currently visible 100-row list. Existing import append/replace semantics and parser behavior are unchanged.
- No Room schema/migration/dependency changes. No customer delivery path change; exports remain administrative only.
- Residual memory/resource findings:
  - Backup export currently calls `getBackupSnapshot()`, materializing all categories and all CardEntity rows (including decrypted password accessors) before the 100,000-card / 10 MiB payload checks. It then builds a JSONObject/JSONArray tree, plaintext JSON string, encrypted byte array/Base64 envelope and final String. The limits therefore do not form a pre-allocation memory ceiling.
  - Backup restore parses the full JSON tree and builds category/card import lists (up to 100,000 cards); document read also holds a bounded byte buffer copy and decoded String.
  - Text import is file-size bounded at 10 MiB and strict UTF-8, but `CardTextParser.parse()` still splits the whole String into a line list and accumulates parsed/invalid row objects. Moving it off Main protects UI responsiveness but does not cap row-object memory for newline-dense input.
  - Full-set category export remains intentionally unpaged to preserve complete export semantics; generation now occurs only after PIN and off Main.
- These residuals are recorded for a separate bounded/keyset or streaming design; no format change or reduced inventory cap was introduced in this task.
- Tests: source verification only. No tests, build, KSP, CI, PowerShell, runtime, performance, or device checks were run. Any existing or proposed tests remain NOT RUN.
- No merge, deployment, D1 access, real WhatsApp send, paid service, or user-data mutation.
- Status: CODED / VERIFICATION PENDING.


## TASK-0026 — bounded lazy text-import parser (2026-12-27)

- Android PR #3 source head: `7ce38914b863890b465471e28e0c982c0ad8c01c`.
- Further review found that the previous 10 MiB file-read bound did not bound parser object creation: `String.split(Regex)` materialized a list of every line, and a newline-dense file could create a very large number of temporary strings before parsing.
- Source changes:
  1. Replace whole-input line-list splitting with lazy `splitToSequence` iteration.
  2. Cap total imported lines at 100,000.
  3. Cap an individual line at 64 KiB before delimiter splitting.
  4. Apply a 10 MiB character-count guard in the parser itself, including pasted text (file imports separately retain the 10 MiB byte cap and strict UTF-8 decoding).
  5. Catch parser/import exceptions in CategoriesViewModel and surface a failure summary rather than allowing an uncaught coroutine exception.
  6. Preserve first-line header handling using the explicit 1-based line number.
- Replace-mode safety: parsing and all bounds checks complete before the repository transaction is invoked; an overflow exception therefore does not reach the replace/delete transaction. This is source-path reasoning, not runtime proof.
- Existing delimiter detection, first-three-field interpretation, duplicate handling, invalid-line reporting, append/replace semantics and database transaction remain otherwise unchanged.
- No Room schema/migration/dependency change.
- Tests/build/KSP/CI/PowerShell/runtime/performance/device checks NOT RUN. Parser boundary and replace-mode preservation cases are registered as NOT RUN.
- No merge, deployment, D1 access, real WhatsApp send, paid service, or user-data mutation.
- Status: CODED / VERIFICATION PENDING.

### TASK-0027 — Android pasted-backup classification guard (source only; NOT RUN)
- Source branch: `android/room-v2-backup-v3`.
- Source SHA after this task: `3c2f8750ac079676df18b53349787651ef9496ab`.
- Review finding: the restore confirmation callback called `BackupManager.isEncryptedBackup(restoreJsonText.trim())` synchronously from the Compose UI callback. Pasted text had no size gate before this classification; the classifier parses JSON. File-picker reads were already bounded to 14 MiB and performed on IO, but pasted content reached the classifier directly.
- Source changes:
  - Added `BackupManager.MAX_ENVELOPE_CHARS` (14 MiB) and an early size return in `isEncryptedBackup`.
  - Added a pasted-text size rejection before classification.
  - Moved trimming and encrypted-envelope classification to `Dispatchers.Default`.
  - Changed the button's empty check to a constant-time empty check; no large `isNotBlank()` scan is performed during recomposition.
  - Removed the second UI-thread trim from the explicit legacy-restore confirmation path.
- Scope: no backup format, cryptographic parameters, Room schema, migration, import semantics, or data deletion behavior changed.
- Residual: accepted inputs can still approach the existing 14 MiB envelope / 10 MiB plaintext limits and are still fully materialized by the current JSON/crypto implementation. This is a responsiveness guard, not streaming backup/restore.
- Tests/build/KSP/CI/PowerShell/runtime/device/performance checks: NOT RUN / NOT AUTHORIZED. No PASS claimed.

### TASK-0028 — Backend quarantined Webhook recovery audit (source review only; NOT RUN)
- Audited exact Backend PR #7 branch head recorded in Governance: `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`.
- Confirmed in `backend/src/conversation_transaction.js`: `claimWebhookEvent` returns `quarantined` for `FAILED` and legacy `RECEIVED` rows; expired `PROCESSING` rows with a fencing token may be reclaimed through a conditional update.
- Confirmed in `backend/src/index.js`: quarantined events are acknowledged without replay. Exceptions mark the currently owned event `FAILED`; no operator recovery route for Webhook events is exposed in the Worker routes.
- Conversation processing uses token-guarded D1 statements in the atomic conversation batch. Non-text delivery-status processing performs audit insert, `applyDeliveryStatus`, and event completion as separate DB operations; the failure path then marks the event `FAILED`.
- Result: duplicate replay is deliberately blocked, but a transient failure can strand a valid event without an operator recovery workflow. This is a HIGH operational reliability blocker; the audit does not establish duplicate card issuance on the current PR #7 path.
- No code changed in Backend. No automatic replay, no raw payload exposure, no D1 operations, no tests/build/CI/runtime checks. Tests remain NOT AUTHORIZED.
- Required design sequence: read-only event inspection with payload hashes and redacted metadata; side-effect/commit-state inventory; explicit replay eligibility by event type; token-fenced atomic recovery and immutable audit; never replay ambiguous outbound sends or an event whose side effects may already have committed.

### TASK-0029 — Redacted Webhook event inspection endpoint (source only; NOT RUN)
- Backend branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Backend source SHA after endpoint and test-source commits: `6efc96dd9dac71dce81d61e6a78aecbc9fb1d4f7`.
- Added authenticated read-only route: `GET /api/admin/webhooks/events`.
- Requires existing Bearer `ADMIN_API_SECRET`; supports allow-listed status filters (`RECEIVED`, `PROCESSING`, `PROCESSED`, `FAILED`) and a bounded limit (default 50, maximum 100).
- Returns event ID, payload hash, event type, status, timestamps, processing attempts/lease expiry and conversation commit flags. It deliberately never returns `payload_json`, raw customer text, card credentials or tokens.
- Added a Node test source case for authentication, status filtering, bounded limit and payload redaction. Test source was added but NOT RUN.
- This is inspection only: no replay/retry/recovery action, no D1 writes, no production activation, no real sends.

### TASK-0030 — Test source placement and pack attribution (source/documentation only; NOT RUN)
- Android branch `android/room-v2-backup-v3`, SHA `0bb14b6ca7b42daa32643c2ecb0dd243149c8eb8`: added `pastedBackupClassification_rejectsOversizedEnvelopeBeforeJsonParsing` to existing `BackupManagerRobolectricTest.kt`. It asserts that input above `MAX_ENVELOPE_CHARS` is rejected before JSON parsing and malformed encrypted-envelope markers remain classified as encrypted-format content rather than legacy plaintext.
- Backend branch `feat/backend-reconcile-gravity-2026-12-26`, SHA `6efc96dd9dac71dce81d61e6a78aecbc9fb1d4f7`: added `admin webhook event inspection is authenticated, bounded, and redacts raw payload` to existing `webhook_idempotency_integration.test.js`. It covers unauthenticated 401, allowed status, maximum limit clamp, event metadata/hash and raw payload/customer text omission.
- Canonical IDs registered: `NC-AND-BACKUP-UI-001` and `NC-BE-WEBHOOK-INSPECT-001` in `TEST_REGISTER.md`.
- Pack mapping: PACK-ANDROID and PACK-DATABASE already select Android backup IDs; PACK-BACKEND and PACK-CONTRACT already select Webhook IDs; explicitly added `NC-BE-WEBHOOK-INSPECT-001` to PACK-CRITICAL. Manifest audited SHAs updated to exact source heads.
- `TEST_PACKS/README.md` updated with file locations and status. No duplicated test definitions were added to the manifest; TEST_REGISTER remains the canonical source.
- No test, build, KSP, CI, PowerShell, runtime, device or performance command was executed. Both tests are ACTIVE / NOT RUN; `testsAuthorized=false` remains unchanged.

### TASK-0031 — Unmatched delivery-status callback safety (source only; NOT RUN)
- Revalidated the Backend PR #7 delivery-status path. `applyDeliveryStatus` returns `not_found` if the provider message ID has no outbound row; previously `processSingleWebhookEvent` continued and marked the event PROCESSED, permanently losing the callback.
- Changed `backend/src/index.js`: a `not_found` result now raises a bounded internal error and uses the existing FAILED transition with the current processing token. No raw provider payload is added to logs. No automatic replay or outbound resend.
- Added regression test `unmatched delivery status is quarantined instead of marked processed` in `backend/test/webhook_idempotency_integration.test.js`; it asserts FAILED state, retained audit row, and no repeated audit side effect on provider redelivery.
- Registered `NC-BE-STATUS-006`; added it to PACK-CRITICAL. PACK-BACKEND/PACK-CONTRACT already include status tests.
- Backend exact SHA: `21bff48cb6d245eb133817fcf285eea95a74a9b4`.
- Residual: this is quarantine, not reconciliation. An unmatched callback still requires a safe operator workflow to reconcile after the outbound provider ID becomes known. Current behavior returns HTTP 500 on first unmatched callback; provider retry will be quarantined with HTTP 200. This behavior must be reviewed against Meta retry policy before production.
- Test/build/CI/D1/Worker runtime checks: NOT RUN / NOT AUTHORIZED.

### TASK-0032 — Audited reconciliation of quarantined delivery-status events (source only; NOT RUN)
- Backend PR #7 now exposes authenticated POST /api/admin/webhooks/delivery-status/reconcile, requiring an exact providerEventId.
- The handler accepts only a FAILED event whose stored event type and normalized payload agree on the exact provider status event. It checks that the matching outbound row now exists before changing anything.
- Outbound status update, event transition to PROCESSED, and a deduplicated audit record are committed in one D1 batch with FAILED-state fencing. Status monotonicity is preserved (READ cannot regress); the endpoint does not claim payment settlement, alter card issuance, replay the webhook, or resend a WhatsApp message.
- Added source regression admin reconciles a quarantined delivery status only after its outbound target exists in backend/test/webhook_idempotency_integration.test.js; covers missing target, later target appearance, successful reconciliation, no resend, and repeated-call rejection.
- Backend branch head after code and test commits: 6c30b6de11100348c1d46c83edbfad15c89c7c57.
- Test ID: NC-BE-STATUS-007, ACTIVE / NOT RUN; PACK-CRITICAL explicitly includes it and PACK-BACKEND/PACK-CONTRACT select it through existing patterns.
- No tests, build, CI, D1 runtime, Worker runtime, deployment, or WhatsApp send executed. testsAuthorized=false remains unchanged.

### TASK-0033 — Out-of-range provider timestamp normalization (source only; NOT RUN)
- Fixed normalizeDeliveryStatus so finite but out-of-JavaScript-Date-range provider timestamps normalize to null rather than throwing RangeError and failing the whole Webhook request.
- Added regression in backend/test/delivery_status.test.js for an out-of-range numeric timestamp. Test ID NC-BE-STATUS-008.
- Backend PR #7 source head: e06554b6dd0bd33d7ea50bd0be897d4ddc1bad40. Test source added; NOT RUN. No runtime checks.

### TASK-0034 — Guarded recovery for FAILED conversation Webhooks (source only; NOT RUN)
- Added authenticated POST /api/admin/webhooks/events/recover-conversation. It accepts only an exact FAILED message.text event with conversation_required=1, conversation_committed=0, matching normalized event hash/identity, and fewer than five attempts.
- A single conditional claim refuses recovery if the event already has an order idempotency key, outbound source_event_id, WEBHOOK_RECEIVED audit row, or if the customer's current session points to an unknown/same/later event. This prevents stale conversation replay and any attempt to reissue an already-issued card.
- Recovery invokes the existing token-fenced commitConversationEvent transaction. It does not resend WhatsApp messages; it may atomically create the one normal reply outbox item if the original event had no committed side effects.
- Added source regressions for successful recovery, no duplicate outbox/audit on repeat, and refusal when a later session event exists: NC-BE-WEBHOOK-RECOVERY-001 and NC-BE-WEBHOOK-RECOVERY-002.
- Backend head: dbda77cf1e3ca0de0ca047ec7e51d3ff198da5d7. Both tests NOT RUN; no runtime/D1/Worker checks.

- TASK-0034 hardening follow-up: the recovery claim now also refuses if any later PROCESSED conversation event exists for the same customer, even when a non-mutating conversation event left the session last_event_id unchanged. Regression NC-BE-WEBHOOK-RECOVERY-003 added. Backend SHA: fc6b0078529ee13f07e7ab377212afa727d0d8f9. NOT RUN.
- TASK-0035 follow-up: moved the five BackupDocumentIO regression methods inside the existing BackupManagerRobolectricTest class after source review caught an insertion-boundary issue. Latest Android SHA: 72a20a5cb0cf0b4a9ffb3fff8079d1eddd59ae2c. Test sources remain NOT RUN.

- Android BackupDocumentIO final source cleanup removed an unused import; latest Android source SHA: 3a2bfef0b214b2c1d45ab8fffaeacc5f9c17c57e. No verification executed.

### TASK-0036 — Backup snapshot preflight and compact serialization (source only; NOT RUN)
- Added Room transactional getBackupSnapshotWithinLimits(maxCategories, maxCards): it checks category/card COUNT(*) values before materializing full category/card lists, then reads the snapshot within the same Room transaction.
- BackupManager.createBackupJson now uses the guarded snapshot method and serializes compact JSON instead of pretty-printed JSON, reducing avoidable whitespace and intermediate allocation. Existing payload version 3 and encryption envelope remain unchanged.
- Added NC-AND-BACKUP-IO-002 source regression for count-limit refusal. Android head: 875b8f949b9ab7f2c7faa1d29259059a0e7086bb. No Room/Gradle/Robolectric/KSP/device verification.

### TASK-0037 — Restore/export UTF-8 byte-limit preflight (source only; NOT RUN)
- BackupManager now counts UTF-8 bytes without allocating a duplicate full-size ByteArray before enforcing the encrypted envelope and decrypted payload caps. Export payload size validation uses the same bounded counter.
- The counter rejects malformed surrogate sequences and stops as soon as the configured byte cap is exceeded.
- Added NC-AND-BACKUP-IO-003 for oversized restore envelope rejection before JSON parsing. Android SHA: 1c56ba6145a77685df674b598fc6f16d19f6175d. No tests/build/KSP/device checks.

### TASK-0038 — Android ↔ Backend inventory sync compatibility audit (2026-12-27; source-only review)
- Inspected Android Entities.kt and CardsDatabase.kt on android/room-v2-backup-v3, plus Backend 0001_initial.sql, orders.js, card_delivery.js, and card_cipher.js on feat/backend-reconcile-gravity-2026-12-26.
- Confirmed Android stable UUIDs exist for categories/cards, while Room Long IDs remain local. Backend category/card IDs are TEXT, so UUID mapping is technically possible without exporting Room numeric IDs.
- Confirmed password envelopes are incompatible: Android uses a per-install Keystore BLOB bound to card stable UUID; Backend expects v1:keyId:iv:ciphertext AES-GCM bound to Backend card ID and server key ring. Direct ciphertext copying is rejected as an unsafe design.
- Confirmed state ownership mismatch: Android statuses are AVAILABLE/ISSUED/TRASH; Backend adds RESERVED and delivery lifecycle states. Android status must never overwrite Backend reservation/issuance/delivery state.
- No device enrollment or inventory-ingest route was established in the reviewed Backend source. Embedding ADMIN_API_SECRET in the APK is explicitly rejected.
- Recorded candidate contract and implementation blockers in ARCHITECTURE.md. No Android/Backend source was changed; no test, build, CI, PowerShell, device, D1 or live operation was run.
- Result: AUDIT COMPLETE / CONTRACT PROPOSAL ONLY / IMPLEMENTATION BLOCKED pending owner/security decisions on device enrollment, field ownership, credential transport, tombstones, and conflict policy.

- TASK-0038 verification refinement: Backend index.js contains authenticated GET /api/admin/inventory (aggregate counts only) and GET /api/admin/categories. These are read-only; no inventory/card ingest route was found in the inspected router. The earlier finding is specifically “no ingest/sync route,” not “no inventory route.”

### TASK-0039 — WhatsApp image and admin-notification delivery audit (2026-12-27; source-only review)
- Inspected Backend outbound.js, outbound_dispatcher.js, whatsapp_cloud_api.js, runtime_config.js and scheduled path in index.js.
- Confirmed CUSTOMER_IMAGE is enqueued on issuance and low-level sendImage/buildImagePayload primitives exist, but due-message selection filters strictly to CUSTOMER_TEXT. Scheduled composeContent only resolves card text; no image media ID/link resolver is supplied.
- Confirmed admin notification formatter exists, but order enqueue creates only CUSTOMER_TEXT and CUSTOMER_IMAGE; no ADMIN_NOTIFICATION queue row or recipient configuration was established.
- Blockers: owner-approved image asset and media lifecycle, safe text/image ordering and retry/UNKNOWN handling, plus approved admin recipient/configuration. No real send, media upload, Cron activation, D1, or tests.
- No source files changed. Status: AUDIT COMPLETE / DELIVERY INCOMPLETE.

### TASK-0040 — Al-Bahri plan selection source-gap audit (2026-12-27; source-only)
- Re-read the owner-approved FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md and compared it with Backend conversation.js, conversation_transaction.js, orders.js, D1 migration 0001, and Android CardEntity.
- Requirement confirmed: category المبنى البحري → canonical plan 5 GB/10 GB → payment method → automatic issuance per DEC-0009; choose an existing AVAILABLE card uniformly at random only within the exact category+plan. Password values must never be generated or modified.
- Current Backend is category → payment only; auto-issue and reserveCard select FIFO by created_at/id and do not filter plan. Orders do not persist plan lineage in the reviewed schema. No CSPRNG bounded sampling/rejection sampling or collision retry for this feature is implemented.
- Android already has CardEntity.plan, but feature spec blocks Android plan changes until the backup/restore exact-SHA, Room schema, and physical-device SAF/Drive gate closes. Existing default categories are preserved; do not turn 5/10GB into separate categories.
- DEC-0009 / APR-0014 resolves payment behavior: allowed payment-method declaration triggers automatic issue but is not proof of settlement.
- No implementation performed because the feature's documented gates remain open. No tests/build/CI/PowerShell/device/D1/send actions.

 
### TASK-0041 — Android verification helper integrity repair (2026-12-27; source-only)
- Inspected scripts/verify-room-v2-backup-v3.ps1 at Android PR #3 branch head before repair.
- Confirmed 364 lines with a complete duplicate second body starting after the first exit 0; duplicate body hard-coded stale SHA fefbd9ed6913ec48a5f3bffc7a660ffe1f173d13.
- Removed the duplicate; repaired EvidenceRoot containment detection to use normalized platform directory separators and a canonical root prefix. Default evidence directory now uses a normalized child path.
- New Android source head: 9831876a8ab04e560deb8bc9b2f7a635dc9f70a3.
- Source inspection confirms one parameter block, one ExpectedCommitSha assignment from the required parameter, no stale hard-coded SHA, one terminal exit 0, and the corrected path guard.
- No PowerShell execution, parser check, Gradle/KSP, Android tests, build, device check, CI, or runtime validation. All remain NOT RUN / NOT AUTHORIZED.

 
### TASK-0042 — Correct Room schema evidence classification (2026-12-27; source-only)
- Found a false-positive evidence label in scripts/verify-room-v2-backup-v3.ps1: existing app/schemas JSON files were labelled GENERATED even when kspDebugKotlin failed.
- Changed reporting so a successful KSP exit is required before reporting KSP SUCCEEDED; on KSP failure any copied schema files are labelled UNVERIFIED, and absent files/directories are reported as not verified.
- Android head: 34c7577c5f55f4940f9ef26159c34b1c6d15d2f4.
- No PowerShell/Gradle/KSP/tests/build/CI/device execution. NOT RUN / NOT AUTHORIZED.

### TASK-0043 — Android backup decrypt strict UTF-8 integrity (2026-12-27; source-only)
- Reviewed the full Android backup export/restore path: SettingsScreen SAF CreateDocument/OpenDocument callbacks, SettingsViewModel dispatchers, BackupDocumentIO bounded file I/O, BackupManager validation/Room transactions, BackupCrypto, and Room migrations.
- Confirmed restore v3 and legacy v2 writes are enclosed in Room @Transaction methods and merge-only; malformed/conflicting imports roll back rather than replacing current inventory. SAF file access is user-selected and immediate; no persisted URI permission or background Drive sync is claimed.
- Found one confirmed integrity weakness: BackupCrypto.decrypt used String(bytes, UTF_8), whose default decoder replaces malformed byte sequences. An authenticated but malformed UTF-8 plaintext could therefore be silently transformed before JSON validation/import.
- Fixed decrypt to use a strict UTF-8 decoder with REPORT behavior, reject malformed/unmappable bytes as SecurityException, and clear the decrypted plaintext byte buffer after decoding.
- Added source regression NC-AND-BACKUP-CRYPTO-001 using an authenticated AES-GCM envelope containing malformed UTF-8 bytes. Test is WRITTEN / NOT RUN.
- Android PR #3 head: 4542c4db8fa3a7681c1ae0ba3b48c0eade294036. No Android build, KSP, tests, PowerShell, CI, device, SAF/Drive runtime, or performance checks were run. testsAuthorized remains false.
- Residual: backup JSON and cryptographic representations remain fully materialized in memory; physical-device SAF/Drive save→restore remains a mandatory gate. No confirmed issue found in the inspected Room restore transaction boundaries, but they remain runtime-unverified.

### TASK-0044 — Owner clarification: indivisible card selection and auditable stock ledger (2026-12-27)
- Owner explicitly reconfirmed uniform random selection of a whole existing eligible card record; randomization applies only to choosing the record, never to individual fields.
- All delivered card data must remain the original coherent tuple belonging to one stable card identity. Field mixing, cross-card substitution, password generation, and password alteration are prohibited.
- Issuance must link the stable card ID to the customer/order/provider event and atomically transition inventory state with the issuance/audit record. Replays must not create a second issue or stock movement.
- Maintain an auditable movement/issuance record so issued cards and remaining eligible stock can be reconciled from card states and ledger history; do not rely on a drifting standalone counter. Never put plaintext card credentials in audit logs.
- Clarified the Al-Bahri feature spec and registered DEC-0010 / APR-0015 plus PLAN-016..019 acceptance criteria. No application code changed for this clarification; no tests/build/CI/D1/WhatsApp send/merge/deploy performed.

## TASK-0045 — Adopt execution governance v2.0 and pre/post step controls (2026-12-27)
- Component: Governance Hub / NC-GOVERNANCE.
- Owner authorization: APR-0016.
- Scope: integrate the locally drafted v2.0 roadmap, role distribution, execution prompt and testing discipline into the existing canonical governance files. No parallel copies were added.
- Repository: `ashrafmageed-lab/Project-Governance-Hub`.
- Branch: `governance/central-engineering-management-2026-12-26`.
- Governance PR: #3, Draft / Open / Unmerged.
- Starting branch HEAD observed before this update: `cce4c4e8e5b0360d11862b22198ac29b8b218e14`.
- Canonical files updated:
  - `PROJECTS/NetCards++/APPROVALS.md`: APR-0016 owner approval.
  - `PROJECTS/NetCards++/ENGINEERING_TEAM.md`: mandatory PRE-STEP and POST-EXECUTION governance gates.
  - `PROJECTS/NetCards++/ROADMAP.md`: ordered next execution slice and phase controls.
  - `PROJECTS/NetCards++/PROJECT_MASTER.md`: index entry for APR-0016.
  - `CHANGELOG.md`: Governance Hub v2.0 change record.
- Update commits:
  - APPROVALS: `5a263f762c379244071725544913029959a2fdff`
  - ENGINEERING_TEAM: `d8d99d95eb5489c80aae31c5917b855f4bfe922b`
  - ROADMAP: `b77c494d8e099c4d413b1a79afa18582dfcdcffb`
  - CHANGELOG: `5742beb30bf908d98830d9751f2c30a5cad87c67`
  - PROJECT_MASTER: see commit returned by this task's GitHub update and subsequent verification.
- Post-execution verification: all six canonical documents were re-fetched from the active branch after updates. APR-0016 was found in APPROVALS, ENGINEERING_TEAM, ROADMAP, PROJECT_MASTER and CHANGELOG; TASK-0045 was found in EXECUTION_LOG; PRE-STEP and POST-EXECUTION gates were found in ENGINEERING_TEAM.
- Verified document blob SHAs: APPROVALS `ede02a5ce776e82df359549c83883c133bade95b`; ENGINEERING_TEAM `91055c2bdaf56dc6d2386a04ab534a16d4244113`; ROADMAP `635486ed475c4f209e3e46b5b356a5a486eb0724`; PROJECT_MASTER `510d2afe37a7f51f3a4de743d448031c5cefbef4`; EXECUTION_LOG at initial TASK-0045 write `e9bbd7157b14fd8f4acec84064b43c92e72154db`; CHANGELOG `8f614e429bb2a6e54632f769c010759de730229e`.
- Status: GOVERNANCE DOCUMENTATION UPDATED / RE-FETCH VERIFIED. The final log amendment itself is recorded by its resulting GitHub commit.
- Tests/build/CI: NOT RUN. APR-0012 remains in force; this was a documentation-only change.
- Android/Backend source repositories: unchanged.
- No merge, PR state change, deployment, D1 operation, real WhatsApp send, paid service, branch deletion or force-push.
- Next: verify all six canonical documents and the Governance PR head, then resume the next roadmap task only after the PRE-STEP GATE.


## TASK-0046 — Android PR chain reconciliation (2026-12-27; read-only source-control audit)
- Repository: `ashrafmageed-lab/NetCards`; Governance record updated under APR-0012 documentation/source-work authorization and APR-0016 pre/post-step controls.
- Live PR snapshot: PR #1 `audit/phase-1-safety-and-data-integrity`, base `main` @ `1a73065e1c480bf416fd1041f95e023f4c814473`, head `9693945b02ab85388ac6feb5e5f5689145f71c2c`; PR #2 `security/encrypted-portable-backups`, recorded base @ `14b20cfe5886673734fb709a867ea0d7b47d9a47`, head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`; PR #3 `android/room-v2-backup-v3`, base @ `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`, head `5e1a4e9072c25cf20ad9109e086f71b0fd224b9b`. All three are OPEN / DRAFT / UNMERGED.
- Compare PR #1 head to PR #2 head: `diverged`, PR #2 is 16 commits ahead and PR #1 is 1 commit ahead; merge base is `14b20cfe5886673734fb709a867ea0d7b47d9a47`.
- The entire PR #1-only side is exactly one commit changing only `.github/workflows/android-ci.yml` to removed (1 commit, 29 deletions). PR #2's side also removes that same workflow path. The workflow deletion is duplicated as separate history, but the resulting path state is the same. No application source file is changed by the PR #1-only commit; therefore this comparison establishes historical divergence, not an application-code conflict between PR #1 and PR #2.
- Compare `14b20cfe...` to PR #2 head confirms PR #2 carries the app changes plus its own workflow removal. Compare PR #2 head to PR #3 head: `ahead`, 145 ahead / 0 behind, merge base exactly PR #2 head. PR #3 is therefore a direct linear descendant of PR #2.
- The PR #1 PR diff still includes its inherited application changes relative to `main`; these are already present at the shared merge-base. Do not mistake those inherited PR-diff paths for unique divergent application changes.
- Decision: preserve all branches and PR targets unchanged. No rebase, merge, force-push, branch deletion, or PR-state change. No application source files changed in this task.
- Tests/build/CI/PowerShell/device/runtime: NOT RUN and remain NOT AUTHORIZED under APR-0012. GitHub Actions remains PROHIBITED; no CircleCI run. No user data, D1, deployment, or WhatsApp operation.
- Result: ANDROID PR HISTORY RECONCILED / APPLICATION-CODE DIVERGENCE NOT FOUND IN THE PR #1-ONLY COMMIT / BACKEND BRANCH RECONCILIATION STILL OPEN under AUD-GOV-002.


### TASK-0047 — Clear temporary plaintext bytes after portable backup encryption (2026-12-27; Android source-only)
- PRE-STEP: re-read current Governance Hub constitution, master, roadmap, engineering team, approvals, execution log, risks and test register; confirmed APR-0012 permits source changes but excludes tests/build/CI/runtime verification. Android PR #3 was OPEN / DRAFT / UNMERGED at head `5e1a4e9072c25cf20ad9109e086f71b0fd224b9b`.
- Confirmed defect in `app/src/main/java/com/example/cardsmanager/data/BackupCrypto.kt`: `encrypt()` created a temporary UTF-8 plaintext byte array inline in `Cipher.doFinal` without explicitly clearing it.
- Changed only that file: store the byte array in `plaintextBytes`, execute encryption in `try`, and clear the buffer in `finally`.
- Android branch: `android/room-v2-backup-v3`. Commit / new PR #3 HEAD: `3ef0cf270095ce5071cf0683e25bb5c490f0c1da`. Updated file blob SHA: `f20aea4a7d55ce1b1a302243ce316ced00f2153b`.
- POST-EXECUTION: re-fetched the exact file from GitHub and confirmed the named buffer, finally cleanup and absence of the previous inline allocation. PR #3 remains OPEN / DRAFT / UNMERGED.
- Existing BackupCrypto round-trip, tamper and strict UTF-8 test sources were not run. No new zeroization-specific test was added. Build/KSP/Robolectric/PowerShell/CI/device/SAF/Drive/runtime/performance checks: NOT RUN / NOT AUTHORIZED.
- Residual: immutable `plainJson` String and complete JSON/crypto representations remain in memory; this is not streaming or forensic erasure. PIN failed-attempt throttling remains a separate open security-hardening item. Migration 257-row test source is present in CardPasswordEncryptionRobolectricTest but remains NOT RUN.
- No Backend change, user-data access, D1 operation, WhatsApp send, deployment, merge, paid service, PR state change or branch rewrite.
- Result: CODE CHANGED / SOURCE RE-FETCH VERIFIED / TESTS NOT RUN.

 
## TASK-0048 — Persistent progressive Android PIN failed-attempt throttling (2026-12-27)
- PRE-STEP: re-read current Governance Hub PROJECT_MASTER, ROADMAP, ENGINEERING_TEAM, APPROVALS, EXECUTION_LOG, RISKS, TEST_REGISTER and test-pack manifest. APR-0012 permits source/documentation changes but prohibits running tests, builds, CI, PowerShell and runtime/device checks. Confirmed Android PR #3 OPEN / DRAFT / UNMERGED on `android/room-v2-backup-v3`, starting HEAD `3ef0cf270095ce5071cf0683e25bb5c490f0c1da`, base `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- SOURCE FINDING: `SettingsRepository.verifyPin()` used a four-digit PBKDF2-HMAC-SHA256 PIN at 120,000 iterations but did not persist failed-attempt throttling. The current app has three PIN entry call sites: app unlock (`CardsApp`), category credential export (`CategoriesScreen`), and current-PIN verification before changing PIN (`SettingsScreen`). Category export called the synchronous PBKDF2 verifier from its ViewModel without moving it off Main.
- IMPLEMENTATION: `SettingsRepository` now persists failed count and monotonic deadline in SharedPreferences. Five consecutive failures start 30 seconds; after each expired cooldown the next failed attempt escalates to 60/120/240/480/600 seconds, capped at 600 seconds. Attempts during active cooldown are rejected without incrementing. A correct PIN or new PIN clears the counter. No permanent lock state is created.
- TIME / REBOOT: uses `SystemClock.elapsedRealtime()` and `Settings.Global.BOOT_COUNT`; a detected reboot re-arms the current tier instead of letting the monotonic clock reset erase an active cooldown. Persisted deadlines are clamped to the 600-second maximum. The keypad is disabled during cooldown and displays remaining seconds. All three PIN entry call sites supply the countdown callback. `CategoriesViewModel.verifyAdminPin` now runs PBKDF2 on `Dispatchers.Default`.
- SOURCE TESTS: added six test methods and canonical IDs `NC-AND-AUTH-007..012` in `SettingsRepositoryRobolectricTest.kt`: repository recreation/persistence and escalation; reboot re-arm; successful verification reset; 10-minute cap/no permanent lockout; corrupted deadline cap; new-PIN reset. Test source blob SHA `9f163932c7e489d382e4ad1b303e497d4d73f729`. All six are WRITTEN / NOT RUN.
- REVIEW CORRECTION: source review caught a malformed intermediate replacement of `verifyHashedPin` in commit `04ab6b83604e582bbccfd78666b485e0346acac9`. The complete method was restored from the preceding source snapshot, rewritten with a block body, and re-fetched at commit `f1bc48c693453c1b3b0f75cd017cb1b76695fdcc`; subsequent counter/deadline hardening is present in final HEAD. The intermediate commit remains in branch history; no history rewrite was performed. Final file was re-fetched and the verifier method, braces and file ending were inspected.
- FINAL ANDROID HEAD: `f1879b8a9c546558656cc0192185dd039d42e8ae`. PR #3 remains OPEN / DRAFT / UNMERGED. Compare from starting HEAD `3ef0cf270095ce5071cf0683e25bb5c490f0c1da` to final HEAD is `ahead 15 / behind 0`; the exact diff contains only the eight PIN-related files listed below, with no Room schema, migration, inventory, or Backend file change. Final source blob SHAs:
  - `SettingsRepository.kt`: `4ec8f37bf981fee7e7c6424b3cd0f0f5f669cd0b`
  - `PinLockScreen.kt`: `1e3dded641cb921db9a027421b85ef49ee560319`
  - `SettingsViewModel.kt`: `0447122b5843edaf7e57355ccba153307227e7b8`
  - `SettingsScreen.kt`: `e7d76f5e2899101d33a580ccffe4ac74fdd5f995`
  - `CardsApp.kt`: `8b6d9018b6aa0fabd875fef5dbfeea52cce58f04`
  - `CategoriesScreen.kt`: `a7613a37acb696309c895bf4bd91ee0dbd68783c`
  - `CategoriesViewModel.kt`: `81a3079e63e71c732405c5fe0832e231566ef2eb`
  - `SettingsRepositoryRobolectricTest.kt`: `9f163932c7e489d382e4ad1b303e497d4d73f729`
- LIMITATIONS / OPEN RISK: attempt state remains in SharedPreferences without Keystore/HMAC integrity; root/modified app data can reset it. The four-digit PBKDF2 hash remains vulnerable to offline enumeration if extracted. If BOOT_COUNT is unavailable, a stale elapsed deadline is conservatively capped at 600 seconds; powered-off time cannot be reconstructed exactly. If SharedPreferences commit fails, the fallback is process-local only. Repeated reboots during an active cooldown re-arm the current tier. See `RISK-AND-PIN-THROTTLE-001`.
- VERIFICATION: source files were re-fetched from GitHub after writes; no tests/build/KSP/Gradle/CI/PowerShell/emulator/device/backup-restore/performance checks were run. No PASS claimed. APR-0012 remains in force.
- NO OTHER ACTIONS: no Room schema or migration change; no Backend change; no D1, user data, WhatsApp send, deployment, paid service, merge, PR-state change, force-push or branch deletion.
- RESULT: CODE CHANGED / SOURCE RE-FETCH VERIFIED / SIX TESTS WRITTEN BUT NOT RUN / RISK REMAINS OPEN.


## TASK-0049 — Keystore-HMAC protection for PIN attempt state (2026-12-27)

### Scope and authorization
- Android-only source remediation under continuous source-work authorization APR-0012; APR-0016 pre/post execution documentation gate followed.
- Starting Android PR #3 HEAD: `f1879b8a9c546558656cc0192185dd039d42e8ae`.
- Branch: `android/room-v2-backup-v3`; base remains `security/encrypted-portable-backups` at `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- Android PR #3 remains OPEN / DRAFT / UNMERGED. No merge, close, deployment, CI, WhatsApp send, or user-data operation.

### Source findings
- TASK-0048 persisted failed-attempt count/deadline/boot count as separate unsigned SharedPreferences values.
- Android already had a dedicated Keystore AES-GCM key for card passwords; that key was not reused for PIN attempt integrity.
- Android Keystore does not provide a general hardware-backed monotonic counter that can be used here to prove that a correctly signed record is the newest record. Therefore HMAC can detect edits but cannot guarantee anti-rollback against replay of a prior valid record.

### Changes
- Added `app/src/main/java/com/example/cardsmanager/data/PinAttemptStateMac.kt`: a dedicated Android Keystore HMAC-SHA256 key under alias `netcards.pin-attempt-state.hmac.v1`, with SIGN/VERIFY purposes and no key export. Key creation is serialized.
- Updated `SettingsRepository.kt` to persist a versioned fixed-length authenticated state containing failure count, monotonic deadline, boot count and sequence. Record and MAC are committed atomically; the unsigned TASK-0048 keys are removed in that same commit.
- Missing/modified record or MAC, and a missing Keystore key while a signed record remains, now enter a bounded 600-second fail-closed recovery state instead of silently resetting attempts.
- Legacy unsigned state is migrated conservatively: a count at/above the lockout threshold or any non-zero legacy deadline results in a 600-second wait. Legacy keys are removed only with successful authenticated persistence.
- Persistence failure arms a 600-second process-local fallback even for pre-threshold failed attempts; this cannot guarantee persistence across process death while storage/Keystore is unavailable.
- Existing 4-digit PIN, PBKDF2 parameters, progressive tiers, app unlock/export/PIN-change call sites, and UI behavior remain. No Room/schema/migration/backup payload/Backend/UI/WhatsApp change.

### Files and source evidence
1. `app/src/main/java/com/example/cardsmanager/data/PinAttemptStateMac.kt` — final blob `b5a2e4863fa567e3d9a36bf6ed3e335375d0d613`.
2. `app/src/main/java/com/example/cardsmanager/data/SettingsRepository.kt` — final blob `bf8d0a7113bb19d8b31f3ab8f1b60cc48d282e31`.
3. `app/src/test/java/com/example/cardsmanager/data/SettingsRepositoryRobolectricTest.kt` — final blob `25198bef9274d207b3206d08698e14bf24d7f17a`.

### Commits and diff
- `6dd8b26b08ad8e2edfde06fc5e4a5d55c742dd06` — add Keystore HMAC protector.
- `211945f0b480a7f4df268a28f5a59adf31b2b310` — authenticate persisted attempt state.
- `1f723043143127a64d7cb00f3b04215780a6d391` — add tamper/key-loss/migration test source.
- `ae82a25761d2aa82bb05599d9edd955fbda53da8` — conservative legacy migration and fallback correction.
- `3c1db2a23ee0f57664182b7fc148d1985aee6eca` — serialize Keystore key initialization.
- `4dfba772d4f8e4d75ce18c25d24b22568217c286` — add Android instrumentation source for Keystore HMAC round-trip, tamper rejection and non-exportability.
- `0d01e6ea15bcc9ca171255bbaa1f39669592b028` — recover by replacing a permanently invalidated HMAC key only while persisting the fail-closed state.
- `d8c27d9581060e8cfe7e530ef6d02e196ba4db81` — extend Android instrumentation source to exercise missing-key re-creation.
- `4b84402ffafbd970bc1e694fe9c3d2c20e502897` — clarify invalidated-key recovery contract in the Keystore provider.
- `45aae913d87af3a04b95955c5bea9ef4b6713e91` — assert the recreated Keystore key remains non-exportable.
- `f384d7310b3f9ad43eb4f8cba21e1262532899a0` — reload Android Keystore before inspecting the recreated key in instrumentation source.
- Compare from starting SHA to final SHA: ahead 11 / behind 0; exactly four application/test files changed (protector added, repository modified, Robolectric test updated, Android instrumentation test added).

### Tests and verification
- Added four local test methods and canonical IDs NC-AND-AUTH-013..016, plus instrumentation ID NC-AND-AUTH-017 for the real Android Keystore provider. The existing corrupted-record case NC-AND-AUTH-011 now mutates the authenticated record rather than the old unsigned deadline field.
- Android local JUnit source count: 58 methods plus two instrumentation methods, according to the updated register.
- All new/updated tests are WRITTEN / NOT RUN. No Gradle, Robolectric, Android build, Keystore runtime, emulator/device, PowerShell, CI, backup/restore or performance test was run. The new instrumentation test source was not executed. APR-0012 remains in force; no PASS is claimed.
- Source was re-fetched after changes and compared to the starting SHA. This is source/diff inspection only, not compilation or runtime verification.

### Residual risks / limits
- HMAC prevents undetected direct edits to the authenticated record when the per-install key remains protected; it does not prevent replay of an older valid record. The authenticated sequence has no independent monotonic anchor.
- Root/process instrumentation can still invoke the app's Keystore key. Full app-data reset/reinstall may remove both preferences and installation key and cannot be distinguished from a fresh install.
- Keystore hardware backing varies by device. Key loss or temporary Keystore/storage failure can only be handled fail-closed in-process until persistence recovers.
- BOOT_COUNT fallback behavior remains conservative but cannot measure powered-off time when unavailable.
- The four-digit PBKDF2 verifier remains vulnerable to offline enumeration if extracted. The HMAC currently authenticates the attempt-state record only, not the separate `saved_pin` verifier value; replacement/removal of that verifier remains an open integrity/recovery gap. Binding it safely requires an owner-approved recovery path so tampering cannot create an unrecoverable lockout or a reset bypass.
- The task is SOURCE-CODED / SOURCE-RE-FETCHED / VERIFICATION PENDING, not security-verified or closed.

### Governance follow-through
- TEST_REGISTER.md updated with NC-AND-AUTH-013..016, existing test blob pins, and count 58.
- RISKS.md updated with the partial mitigation and explicit anti-rollback/root/key-loss limitations.
- ROADMAP.md, PROJECT_MASTER.md and test-pack manifest updated to the final Android SHA.
- This log entry is part of the post-execution record; all changed governance files must be re-fetched and SHA-verified before the task is considered documented.


## TASK-0049 — APR-0017 scoped test execution attempt (2026-12-27)
### Authorization and pinned source
- Owner response: `موافق` to the explicit request for PIN-specific tests and Android Keystore instrumentation.
- Recorded authorization: APR-0017 in APPROVALS.md.
- Android repository/PR: `ashrafmageed-lab/NetCards`, PR #3, branch `android/room-v2-backup-v3`.
- Exact authorized HEAD: `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- Compare from TASK-0048 baseline `f1879b8a9c546558656cc0192185dd039d42e8ae`: ahead 11 / behind 0; exactly four source/test files changed.

### Exact permitted test scope
- NC-AND-AUTH-013 — `tamperedAttemptStateMacFailsClosed`
- NC-AND-AUTH-014 — `missingAuthenticatedAttemptRecordWhileKeyExistsFailsClosed`
- NC-AND-AUTH-015 — `missingKeystoreKeyWithPersistedRecordFailsClosedAndRekeys`
- NC-AND-AUTH-016 — `legacyUnsignedAttemptStateMigratesWithConservativeCooldown`
- NC-AND-AUTH-017 — Android Keystore instrumentation `keystoreHmac_roundTripsAndRejectsModifiedPayloadAndSignature` on a device/emulator.
- No other tests, full test packs, CI, GitHub Actions, CircleCI, PowerShell, backup/restore, performance, merge or deployment were authorized or attempted.

### Environment preflight and result
- Container inspection: Java 21 and Git are present.
- No Gradle executable is installed.
- No `gradlew` wrapper script is present at repository root (GitHub contents lookup returned 404).
- No Android SDK / `android.jar`, `ANDROID_HOME`, `ANDROID_SDK_ROOT`, or `adb` executable/device is available.
- A read-only `git ls-remote` attempt failed because DNS could not resolve `github.com`; therefore a clean local checkout at the pinned SHA and toolchain acquisition are unavailable in this runtime.
- Result: NC-AND-AUTH-013..017 = **BLOCKED / NOT RUN**. No Gradle test command was launched, no build occurred, and no test assertion passed or failed. This is an environment block, not a code/test failure.
- Android Keystore instrumentation cannot be substituted with Robolectric or source inspection; it requires a real Android Keystore provider on an attached device/emulator.

### Governance state
- APPROVALS.md records APR-0017 as a narrow exception.
- Test-pack manifest records the scoped IDs and SHA; global `executionPolicy.testsAuthorized=false` remains unchanged, so no general test execution is enabled.
- TEST_REGISTER.md marks the five authorized IDs BLOCKED / NOT RUN and records the environmental evidence.
- No Android source, branch, PR state, user data, app installation or device was modified.
- Retry gate: provide an execution environment with a clean checkout at the exact SHA, compatible Gradle/Android SDK and network/dependency access for NC-AND-AUTH-013..016; provide an attached Android device/emulator for NC-AND-AUTH-017. Reconfirm SHA before any retry.


## TASK-0050 — PR baseline reconciliation and Android gate status (2026-12-27)
- Live-fetched Android PR #3 and Backend PR #7 metadata. Android PR #3 remains OPEN / DRAFT / UNMERGED at head `f384d7310b3f9ad43eb4f8cba21e1262532899a0`, base `security/encrypted-portable-backups` at `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- Backend PR #7 remains OPEN / DRAFT / UNMERGED on `feat/backend-reconcile-gravity-2026-12-26`, head `1348d80479b7d62ef1014f73d7bce9a58bff6e60`, base `integration/reconcile-pr1-pr2-pr3-2026-12-26` at `7651def287e6d3d41fdab966d69f441c54a66dec`. The previously recorded Backend head `fc6b0078529ee13f07e7ab377212afa727d0d8f9` was stale; this checkpoint reconciles the live pin without changing either PR or branch.
- Updated the current-source pins in PROJECT_MASTER.md and RISKS.md. Historical evidence below older SHAs remains historical and was not rewritten.
- The Al-Bahri feature gate remains OPEN: no exact-SHA Android backup/restore execution evidence, Room schema verification artifact, or physical Android SAF/Google Drive save→restore evidence was available. APR-0017 only authorizes NC-AND-AUTH-013..017; APR-0012 continues to prohibit general tests/build/CI/runtime verification. No authority was inferred to run backup/restore checks.
- Consequently, no Backend source change was made. No tests/build/CI/PowerShell/device/D1/WhatsApp operation was run. No PR state, base, branch, commit history, or production configuration was changed.
- Classification: baseline reconciliation DOCUMENTATION COMPLETE; Android gate BLOCKED / NOT VERIFIED; Backend Al-Bahri implementation NOT STARTED pending the existing gate and secure inventory-sync prerequisites.


## TASK-0051 — Current-head re-review: card selection and plan isolation (2026-12-27)
- Reviewed live Backend PR #7 HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60` (branch `feat/backend-reconcile-gravity-2026-12-26`); PR remains OPEN / DRAFT / UNMERGED.
- `backend/src/orders.js` blob `7a04e24913808c66c0f2a849a4a056a3685465ea`: `reserveCard` filters only category and AVAILABLE status, selects via `ORDER BY RANDOM()`, and neither validates nor stores plan in the idempotency comparison/order insert.
- `backend/src/conversation_transaction.js` blob `feee668aef8d5966ab1656731a271caf8a6fd1cb`: WhatsApp conversation flow moves from category selection to payment method without a plan-selection state; auto-issue independently chooses an AVAILABLE card by category only using `ORDER BY RANDOM()`.
- Confirmed current-head defect: neither path can guarantee requested category+plan isolation; both violate the approved CSPRNG selection specification. The SQL conditional AVAILABLE claim and D1 batch remain useful existing guards but do not repair missing plan eligibility or secure random sampling.
- No source files changed. No tests/build/CI/PowerShell/device/D1/WhatsApp operations were run. No runtime concurrency or transaction guarantee is claimed from source inspection alone.
- Implementation remains blocked by the explicit Android backup/restore/schema/physical-device gate in the approved feature specification and by secure inventory-sync prerequisites. APR-0012 still excludes general tests/build/CI/runtime verification; APR-0017 is limited to PIN tests only.
- Status: SOURCE DEFECT CONFIRMED AT CURRENT SHA / IMPLEMENTATION BLOCKED / VERIFICATION NOT RUN.


## APR-0018 — Android backup/restore scoped test preflight (2026-12-27)
- Owner approval: explicit «موافق على APR-0018» recorded in APPROVALS.md. Authorized Android PR #3 SHA only: `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- Live GitHub preflight: PR #3 is OPEN / DRAFT / UNMERGED; head branch `android/room-v2-backup-v3`, head SHA exactly matches authorization; base `security/encrypted-portable-backups` at `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`. Branch exists. No PR state or source changes.
- Read-only source check at exact SHA: `BackupManagerRobolectricTest.kt` blob `ae205a9c47e0656fc0b25467751d3ce7a7ed9b13` contains backup/restore, BackupDocumentIO, snapshot-limit and oversized-envelope cases; `BackupCryptoRobolectricTest.kt` blob `3e4fb9425a88637afc562c277ba1ffb486140f41` contains portable roundtrip and authenticated malformed-UTF8 rejection cases.
- Environment preflight: Java 21 present; no system Gradle executable; no repository-root `gradlew`; no Android SDK at checked standard locations; `ANDROID_HOME` and `ANDROID_SDK_ROOT` unset; no `adb`; no connected physical device/emulator; no local Android Git checkout mounted in the runtime.
- Result: NO Gradle/KSP/test/build/device command was launched. All APR-0018 test IDs remain BLOCKED / NOT RUN. The blocker is execution-environment absence, not an assertion failure. No tests are PASS or FAIL.
- Manual physical-device tests also remain BLOCKED / NOT RUN because no device session is available. Their canonical IDs are recorded in TEST_REGISTER.md before any future execution.
- Global test policy remains disabled; this is only the scoped APR-0018 exception. No GitHub Actions, CircleCI, PowerShell, full Test Pack, Backend, D1, WhatsApp, production, source modification, merge, or PR-state operation occurred.
- Next prerequisite: provide a clean checkout at the exact authorized SHA, compatible Gradle/Android SDK, and an isolated Android device with dummy inventory. Recheck branch/head/clean tree before any retry. Do not rerun PIN tests NC-AND-AUTH-013..017.


## TASK-0052 — Al-Bahri Backend repair task accepted; source-readiness review (2026-12-27)
### Approval and pinned baselines
- Owner accepted the task draft with «تعتمد المسودة ابدا»; approval is recorded as APR-0019 and is limited to starting the existing feature-spec Phase A source review. It does not override the explicit Android/synchronization gates.
- Backend PR #7 live metadata: OPEN / DRAFT / UNMERGED; branch `feat/backend-reconcile-gravity-2026-12-26`; HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60`; base `integration/reconcile-pr1-pr2-pr3-2026-12-26` @ `7651def287e6d3d41fdab966d69f441c54a66dec`.
- Android PR #3 source reviewed at exact HEAD `f384d7310b3f9ad43eb4f8cba21e1262532899a0`; PR remains OPEN / DRAFT / UNMERGED.
- Approved feature specification: `FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md`, blob `15720598c563d119a568ae5bc213eba85aaacd6c`.

### Source findings — Android plan readiness
- `Entities.kt` blob `56a7eeb977eed822a47a792be2dda2025c179dde`: `CardEntity.plan` exists as a plain String with default empty value; it is not an enum or constrained canonical value.
- `CategoriesScreen.kt` blob `a7613a37acb696309c895bf4bd91ee0dbd68783c`: Add Card dialog labels plan optional and accepts free text (example 5GB), rather than restricting input to canonical `5 GB` / `10 GB` values.
- `CardsRepository.kt` blob `c7d31f6add22a9471e77497ec2d80dec208ee77a`: add/import paths trim and persist the supplied plan without canonical allow-list validation.
- `CardTextParser.kt` blob `d5c9c74962782d1725aec3270e7f34007a8556e8`: import parser accepts a free-text third field or caller-supplied default plan.
- `BackupManager.kt` blob `c90a5cd53495cf21af7c926cd035ecb7063a2020`: backup v2/v3 paths serialize and restore the plan string. This is source evidence of field preservation logic, not proof of successful migration or physical backup/restore.
- `CardsDatabase.kt` blob `029420ca22ffca681ff409d7fd9fbbb317dc1945`: Room schema version 3; migration 2→3 copies the plan value while rebuilding encrypted cards. Generated Room schema and runtime migration remain unverified.
- No live inventory or card records were queried. Actual stored plan spellings, whitespace/case variants, empty values, and counts remain UNKNOWN; do not normalize or migrate data based on assumptions.

### Source findings — Backend plan representation
- At Backend HEAD, migration `0001_initial.sql` defines `cards.plan TEXT NOT NULL DEFAULT ''`, but `orders` has no plan column and `conversation_sessions` has no selected-plan field.
- Current migrations `0005_outbound_retry_backoff.sql` and `0006_atomic_conversation_outbox.sql` do not add plan persistence to orders or sessions.
- `orders.js` blob `7a04e24913808c66c0f2a849a4a056a3685465ea` does not validate plan, filter cards by plan, persist plan on order, or include plan in idempotency comparison.
- `conversation_transaction.js` blob `feee668aef8d5966ab1656731a271caf8a6fd1cb` has no plan-selection session state and auto-issue filters only category + AVAILABLE.
- The feature spec requires one category `المبنى البحري` with canonical plans `5 GB` and `10 GB`; do not reinterpret existing Android seeded floor categories as these plan values.

### Gate and outcome
- Feature specification Phase A is source/documentation only. Its Phase B Android backup/restore + Room schema + physical-device SAF/Drive gate remains OPEN; Phase C Android plan readiness and secure inventory-sync prerequisites remain unresolved. Phase D explicitly places Backend implementation after those gates.
- Therefore this task has started as source-readiness review only. No Android or Backend source was modified; no migration was authored; no tests/build/CI/PowerShell/runtime/device/D1/WhatsApp/Cron operation was run.
- No test IDs were created or executed in this review. Existing APR-0012 global execution restrictions remain; APR-0017/0018 are unrelated scoped Android exceptions only.
- Classification: TASK DRAFT ACCEPTED / PHASE A SOURCE REVIEW COMPLETE / ANDROID PLAN CANONICALIZATION OPEN / BACKEND IMPLEMENTATION BLOCKED / TESTS NOT RUN.
- Next allowed step: document the source-readiness findings and wait for the existing Android gate and sync prerequisites to close. Any proposal to bypass that sequence must be presented as a separate owner decision with its risks before source modification.


## TASK-0053 — Android plan and secure inventory-sync readiness review (2026-12-27; source-only)
### PRE-STEP gate and pinned source
- Read the current Governance Hub constitution, master index, architecture, decisions, roadmap, engineering protocol, approvals, risks, execution log, test register and test-pack manifest on the active review branch. APR-0020 authorizes this source-only review; APR-0012/APR-0016 remain in force.
- Governance PR #3: OPEN / DRAFT / UNMERGED; branch `governance/central-engineering-management-2026-12-26`; HEAD `b7747ab2fc0f4e62826a3321e2289f29c501eaeb`.
- Android PR #3: OPEN / DRAFT / UNMERGED; branch `android/room-v2-backup-v3`; HEAD `f384d7310b3f9ad43eb4f8cba21e1262532899a0`; base `security/encrypted-portable-backups` @ `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- Backend PR #7: OPEN / DRAFT / UNMERGED; branch `feat/backend-reconcile-gravity-2026-12-26`; HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60`; base `integration/reconcile-pr1-pr2-pr3-2026-12-26` @ `7651def287e6d3d41fdab966d69f441c54a66dec`.
- Approved Al-Bahri specification remains `BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md`, blob `15720598c563d119a568ae5bc213eba85aaacd6c`.

### Android source findings at exact HEAD
- `Entities.kt` blob `56a7eeb977eed822a47a792be2dda2025c179dde`: category and card have unique stable UUID fields; Room primary keys remain local Long IDs. `CardEntity.plan` is a free-text String defaulting to empty, not a canonical enum/allow-list.
- `CategoriesScreen.kt` blob `a7613a37acb696309c895bf4bd91ee0dbd68783c`: Add Card UI labels plan optional and accepts arbitrary text. `CategoriesViewModel.kt` blob `81a3079e63e71c732405c5fe0832e231566ef2eb` and `CardsRepository.kt` blob `c7d31f6add22a9471e77497ec2d80dec208ee77a` pass the supplied value through; repository trims but does not validate against `5 GB` / `10 GB`.
- `CardTextParser.kt` blob `d5c9c74962782d1725aec3270e7f34007a8556e8`: import accepts the third CSV/text field as arbitrary plan text, or a caller-provided default. No canonical plan validation was found in these Add/import paths.
- `BackupManager.kt` blob `c90a5cd53495cf21af7c926cd035ecb7063a2020`: backup v3 serializes `plan` and both v3 and legacy v2 restore parsers read it. `CardsDatabase.kt` blob `029420ca22ffca681ff409d7fd9fbbb317dc1945` is Room schema v3; migration 2→3 copies the plan while rebuilding the cards table and encrypting existing passwords. This is source evidence only; generated Room schema and actual migration/restore behavior remain unverified.
- `CardsDao.kt` blob `b59a19e8a498a931749c26936589733b6d1849c3` confirms stable-ID lookup and transaction-scoped merge/receipt import methods. It does not establish cross-device sync, conflict policy, or server acknowledgement.
- `CardPasswordCrypto.kt` blob `752b94c14906f519ea09b9e3f280a64c5d8684d4`: Room stores AES-GCM BLOB envelopes using an Android Keystore per-install key and AAD prefix `NetCards++:cards.password:v1:` plus the stable card UUID.
- `AndroidManifest.xml` blob `ae5fa88f332aa1457d8cb61bcd9e7f735b640404` explicitly documents a zero-Internet-permission / offline app and declares no `INTERNET` permission. A recursive source-tree inventory found no Android sync/uploader/API implementation. Retrofit/OkHttp dependencies exist in Gradle, but dependency presence is not a sync implementation or authorization to enable networking.

### Backend/D1 source findings at exact HEAD
- `0001_initial.sql` blob `1a590ac0cf15cccf0ceb4275d0d6d3892f8e00ec`: D1 card IDs are TEXT, card plan is TEXT with empty default, and password ciphertext is TEXT. Orders have category/card/payment fields but no plan; conversation_sessions have selected category/payment fields but no selected plan.
- `card_cipher.js` blob `c283e9efb7ba38f665bebe16649140d59a4bee76`: Backend credential format is versioned text `v1:keyId:iv:ciphertext`, uses the server key ring and AAD `netcards:card-password:{cardId}`. This is not the Android Room BLOB format/key: direct Room-BLOB copying into D1 is invalid; a reviewed authenticated transfer/re-encryption design is required. Plaintext must not be exposed in logs or persisted before server-side encryption.
- `index.js` blob `e751e5a929059c0b42b97c21df085a52922f90ea`: `GET /api/admin/inventory` returns aggregate counts by category only; `GET /api/admin/categories` lists categories. The reviewed router has no card inventory-ingest/sync write route and no device enrollment/revocation contract. Existing admin routes use admin authorization; the admin API secret must not be embedded in Android.
- `orders.js` blob `7a04e24913808c66c0f2a849a4a056a3685465ea` and `conversation_transaction.js` blob `feee668aef8d5966ab1656731a271caf8a6fd1cb` remain category-only for reservation/auto-issue and have no plan-aware state. Existing source defects are already recorded in TASK-0051/TASK-0052; this task did not modify or retest them.
- Android local status values `AVAILABLE/ISSUED/TRASH` are not interchangeable with Backend reservation and delivery lifecycle states. Blind state copying could release reserved stock or overwrite fulfillment history. No tombstone, server-side delete protection, same-UUID changed-content conflict rule, idempotent batch/acknowledgement protocol, or per-device authorization contract was found in the reviewed sync path because that path is not implemented.

### Readiness decision and boundaries
- Android plan readiness: NOT READY — free-text/optional values are accepted; actual local plan spellings and counts were not inspected.
- Android backup/restore gate: OPEN — source code preserves plan fields, but generated Room schema, authorized exact-SHA verification and physical SAF/Google Drive roundtrip remain unproven. APR-0018 test IDs remain BLOCKED / NOT RUN; no tests were rerun.
- Secure inventory sync: NOT READY — identity mapping is only a candidate; credential encryption is incompatible; device enrollment, field ownership, lifecycle-state ownership, tombstones, conflict policy, idempotent batches and acknowledgement remain unresolved.
- Backend Al-Bahri implementation: BLOCKED by the approved feature-spec sequence. No D1 inventory query was made; actual stored plan values (including blanks/aliases/whitespace/case variants) remain UNKNOWN. No normalization or mapping is authorized.
- No Android/Backend source, schema, migration, test, test manifest, branch, PR metadata, D1 data, device state or runtime configuration was changed. No tests/build/KSP/PowerShell/CI/runtime/device/D1/WhatsApp/Cron/deployment/merge operation was run.
- Classification: SOURCE-ONLY READINESS REVIEW COMPLETE / ANDROID BACKUP-RESTORE GATE OPEN / CANONICAL PLAN READINESS OPEN / SECURE SYNC BLOCKED / BACKEND FEATURE IMPLEMENTATION NOT AUTHORIZED BY THIS TASK.
- Next gate sequence: (1) execute only the APR-0018 exact-SHA test IDs and separately registered physical-device scenarios when the required clean checkout, compatible Gradle/Android SDK and isolated device are available; (2) review generated Room schema and backup/restore evidence; (3) define and approve canonical plan-data handling without guessing existing values; (4) approve a sync contract covering device credentials, field ownership, credential re-encryption, tombstones, conflicts, idempotent batches and acknowledgements; only then propose source implementation.

## TASK-0053 — documentation preservation checkpoint (2026-12-27)
- Owner requested explicit preservation of the Android plan/sync readiness analysis so findings are not lost.
- Re-read the current canonical records on the active Governance review branch and confirmed that APR-0020 is recorded in APPROVALS.md; the complete source findings and pinned source blob SHAs are recorded in this execution log; the open risks and required mitigations are recorded in RISKS.md; the phase sequence is recorded in ROADMAP.md; and PROJECT_MASTER.md contains only the concise index/status pointer, consistent with its ownership rule.
- Confirmed source findings remain: Android plan is optional/free text in Add/import; backup code carries plan but generated Room schema and physical restore are unverified; Android sync client/uploader is absent and INTERNET permission is absent; Backend inventory GET is aggregate-only with no card-ingest route or device enrollment/revocation contract; Android Keystore AES-GCM BLOB is incompatible with Backend server-key-ring text envelope; field ownership, tombstones, conflict handling, idempotent batches and acknowledgements remain unresolved; actual D1 plan values/counts remain UNKNOWN and must not be guessed or normalized.
- Baselines remain Android PR #3 HEAD `f384d7310b3f9ad43eb4f8cba21e1262532899a0` and Backend PR #7 HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60`. Governance branch checkpoint before this append: `9a9a218d7168e1a9708badafeba0e67b50410de3`.
- No application source, schema, test, test register status, or runtime state was changed. No tests/build/KSP/PowerShell/CI/device/D1/WhatsApp/Cron/deployment/merge action was performed. TASK-0053 remains SOURCE REVIEW COMPLETE; readiness gates remain OPEN / BLOCKED.


## TASK-0054 — Android Replace-mode transactional rollback verification (2026-12-31)

- Component: NC-ANDROID / Room / Import / QA.
- Worktree: `C:\Users\ashra\Documents\Codex\NetCardsPP\NetCards_PR2_Task4`; repository base SHA: `7032886170582bc0a4b9f748d14ce508054dd58e`.
- The tested worktree contained uncommitted local changes in exactly these reported paths: `CardsDao.kt`, `CardsRepository.kt`, and `CardsDaoRobolectricTest.kt` under `app/src/main` / `app/src/test`. No commit SHA exists for this local diff; do not describe the result as a committed branch/PR verification.
- Executed the single targeted test `com.example.cardsmanager.data.CardsDaoRobolectricTest.replaceAvailableCardsBatch_rollsBackWhenInsertFails` with Gradle 9.3.1 and JDK 21.0.11, Android SDK Platform 36.1 / Build Tools 36.0.0, one Gradle worker and `-Xmx1536m`.
- Gradle result: `BUILD SUCCESSFUL`, exit code 0; 38 actionable tasks (20 executed, 18 from cache); task run reported 13m 34s.
- JUnit XML independently read from `app/build/test-results/testDebugUnitTest/TEST-com.example.cardsmanager.data.CardsDaoRobolectricTest.xml`: tests=1, skipped=0, failures=0, errors=0; exact testcase `replaceAvailableCardsBatch_rollsBackWhenInsertFails`; testcase time 36.083 seconds. HTML report existence confirmed at `app/build/reports/tests/testDebugUnitTest/index.html`.
- Test responsibility and evidence are cataloged as `NC-AND-IMPORT-REPLACE-001` in TEST_REGISTER.md. Classification: PASS for this one targeted rollback regression on the local uncommitted worktree snapshot.
- Evidence supports the tested failure-injection rollback scenario only. The complete DAO test class, other Android tests, full build/APK, backup/restore, Room migration, physical-device behavior and final pre-install audit remain NOT RUN / NOT VERIFIED.
- No Android source commit/push, PR update, merge, deployment, production data access or WhatsApp send occurred. No broader completion or merge approval is inferred.
- Governance documentation update: TEST_REGISTER.md appended first; this execution entry is being recorded in the same governance branch. Post-write fetch verification completed: both TASK-0054 entries were re-fetched from this branch and their content/blob SHAs confirmed.


## TASK-0055 — Android CardsDaoRobolectricTest class execution (2026-12-31)

### Pre-step authorization and preflight
- Re-read APR-0022 from APPROVALS.md on the active Governance Hub branch. It authorizes only the complete `com.example.cardsmanager.data.CardsDaoRobolectricTest` class in the named Worktree, with the exact base SHA and three-file local diff.
- User-provided PowerShell output confirms preflight PASS: HEAD `7032886170582bc0a4b9f748d14ce508054dd58e`, Detached HEAD, and exactly the three authorized modified paths (`CardsDao.kt`, `CardsRepository.kt`, `CardsDaoRobolectricTest.kt`). The LF/CRLF warning was informational; it did not alter the reported file set.
- Worktree: `C:\\Users\\ashra\\Documents\\Codex\\NetCardsPP\\NetCards_PR2_Task4`.

### Execution evidence
- Authorized Gradle target only: `:app:testDebugUnitTest --tests com.example.cardsmanager.data.CardsDaoRobolectricTest`.
- Environment: Gradle 9.3.1; JDK 21.0.11; Android SDK Platform 36.1 / Build Tools 36.0.0 as reported in the prior preflight; one Gradle worker; `-Xmx1536m`.
- Gradle output: `BUILD SUCCESSFUL in 3m 28s`; 38 actionable tasks (1 executed, 37 up-to-date); `TEST_EXIT_CODE=0`.
- JUnit XML was independently inspected by the user from `app/build/test-results/testDebugUnitTest/TEST-com.example.cardsmanager.data.CardsDaoRobolectricTest.xml`; report last-write time 2026-12-31 09:15:23; suite tests=9, skipped=0, failures=0, errors=0, time=36.619 seconds. HTML report exists at `app/build/reports/tests/testDebugUnitTest/index.html`.
- All nine named testcases reported PASS: `softDelete_movesCardToTrashAndRestoresIt`; `cascadeDelete_deletesAllCardsInCategory`; `replaceAvailableCardsBatch_rollsBackWhenInsertFails`; `undoDispense_restoresCardToAvailable`; `restoreBackupData_rollsBackAllChangesWhenCategoryReferenceIsInvalid`; `emptyTrash_permanentlyDeletesOnlyTrashCards`; `uniqueConstraint_skipsDuplicateUsernameInSameCategoryCaseInsensitive`; `atomicDispense_marksCardAsIssuedAndSetsTimestamp`; `restoreBackupData_remapsCategoryIdsAndImportsCards`.
- The previously recorded `NC-AND-IMPORT-REPLACE-001` rollback regression is included in this nine-test class run and remains PASS; no new Test ID was necessary.

### Result, limits, and actions not taken
- Classification: PASS — 9/9 tests in `CardsDaoRobolectricTest`, zero skipped, zero failures, zero errors.
- This result applies to the authorized base commit plus exactly three local uncommitted source/test changes. It is not a test result for a committed SHA, pushed branch, or PR.
- No other test class or full test suite was run. Full app build/APK, Room migration, complete backup/restore workflows, physical-device behavior, integration, and final pre-install audit remain NOT RUN / NOT VERIFIED.
- No source or test edits were made during this execution; no Git state change, commit, push, PR update, merge, CI, device, D1, WhatsApp, or deployment operation occurred.
- Next permissible action: review the local source diff and its surrounding import/Replace-mode call path under a separately checked scope; do not infer broader completion from this class-level test pass.


## TASK-0064 — Bootstrap of independent B/L/R/W reconciliation path (Option C)
- Owner authorization: APR-0024, approved 2027-01-02.
- Status: IN PROGRESS / SOURCE-PRESERVATION GATE OPEN.
- Dedicated branch: `governance/blrw-reconciliation-c-2027-01-02`, created from R (`97bf2a20b4b4832bea2a4c397bdf020835a2dbcd`) solely as a review workspace. This branch point is not a decision that R is the canonical source; B/L/R/W retain separate identities and provenance.
- Source identities pinned: B `39cbb6d1ee88260dc96c35a773ea16e8f4ac05e7`; L `f167381a8ae769139cd3c71fe104f8fde3554cc3`; R `97bf2a20b4b4832bea2a4c397bdf020835a2dbcd`.
- W recovery reference: `NC-GOV-W-SNAPSHOT-RECOVERY-001-20270102T090248Z-cfb94d9bf2814629b15ec91fadd947d8`; reported SHA-256 values: APPROVALS.md `8D9C4032BD66C721EAD1FDCE9A440E5C684B991D279EE780C2380BA2B8ED21E1`; EXECUTION_LOG.md `201231378C59CF3B9D1B69102CB7ACD028511DA63E4227AD07B20FFD23EFEDC5`; TEST_REGISTER.md `5A31AD1668FA1835FAD19CE5E1828ED4E01FA1FA3BCE530BF23FAB28222BCF17`.
- Completed in this bootstrap step: live re-check of remote Governance repository, source branch R and Governance PR #3; created this isolated review branch; recorded owner approval and task boundary. PR #3 was observed Draft/Open/Unmerged at head R and was not changed.
- Blocking evidence: the W snapshot directory and its three file contents are not present in the connected execution workspace. Only its path, report, and SHA-256 values are available here. No W file was reconstructed from hashes or paraphrased report content. Therefore the actual B/L/R/W archival bundle and unified ledger are NOT YET BUILT.
- Next required step: recover the exact three W files from the named snapshot, verify their SHA-256 values, then import immutable B/L/R/W source snapshots and build the reversible mapping/ledger on this branch. If any W hash differs, stop and preserve both copies for owner review.
- No original source branch, source file, historical record, Android/Backend repository, test status, application PR, or PR #3 was changed. No merge, tests, build, CI, PowerShell, D1, WhatsApp send, deployment, or paid service was used.
- Verification required after this commit: re-fetch APPROVALS.md and EXECUTION_LOG.md from this branch and confirm the appended records and resulting blob SHAs.


## TASK-0065 — W snapshot recovery and source-preservation recheck (2027-01-02)
- Input recovered: owner-uploaded `NC-GOV-W-SNAPSHOT.zip` in the current conversation. Archive entries: `PROJECTS\\NetCards++\\APPROVALS.md`, `PROJECTS\\NetCards++\\EXECUTION_LOG.md`, `PROJECTS\\NetCards++\\TEST_REGISTER.md`, `COPY_VERIFICATION_LOG.txt`, and `MANIFEST.json`.
- Archive manifest and copy-verification log were inspected. Each W source file's SHA-256 matches the manifest's source, archive, and restored values; the copy log records exact restore-inventory equality and original Git state recheck.
- Verified W file evidence: APPROVALS.md — 33,638 bytes, SHA-256 `8D9C4032BD66C721EAD1FDCE9A440E5C684B991D279EE780C2380BA2B8ED21E1`; EXECUTION_LOG.md — 262,993 bytes, SHA-256 `201231378C59CF3B9D1B69102CB7ACD028511DA63E4227AD07B20FFD23EFEDC5`; TEST_REGISTER.md — 168,455 bytes, SHA-256 `5A31AD1668FA1835FAD19CE5E1828ED4E01FA1FA3BCE530BF23FAB28222BCF17`.
- W provenance remains the independent local working-tree snapshot on branch `governance/central-engineering-management-2026-12-26`, HEAD `f167381a8ae769139cd3c71fe104f8fde3554cc3`, with the three files modified locally; the archive did not alter that source state.
- Live read-only GitHub checks: B commit `39cbb6d1ee88260dc96c35a773ea16e8f4ac05e7` and R commit `97bf2a20b4b4832bea2a4c397bdf020835a2dbcd` are retrievable. L commit `f167381a8ae769139cd3c71fe104f8fde3554cc3` is not retrievable through the connected GitHub commit API (HTTP 422: no commit found); L is identified in W's TASK-0063 by pre-change file hashes but its exact three file contents have not been recovered in this workspace.
- Classification: W ARCHIVE INTEGRITY VERIFIED; B/R COMMIT REFERENCES ACCESSIBLE; L SOURCE CONTENT RECOVERY BLOCKED; COMPLETE B/L/R/W ARCHIVAL BUNDLE AND UNIFIED REVERSIBLE LEDGER NOT BUILT. Do not reconstruct L from W, hashes, or descriptions.
- No original B/L/R/W source, branch, file, historical record, Governance PR #3, Android/Backend repository, test status, or application PR was changed. No tests/build/CI, D1, WhatsApp, deployment, merge, or paid service was used.
- Next gate: recover L's exact three source files from the original local snapshot or another independently verifiable backup, verify their recorded hashes, then assemble and independently verify the complete B/L/R/W bundle and reversible mapping on this branch.


## TASK-0066 — L source recovery search (2027-01-02)
- Objective: continue read-only recovery of the exact L versions of `APPROVALS.md`, `EXECUTION_LOG.md`, and `TEST_REGISTER.md` without asking the owner to locate unknown files or substituting another source.
- GitHub branch inventory search for repository `ashrafmageed-lab/Project-Governance-Hub` returned four branches: `governance/blrw-reconciliation-c-2027-01-02`, `governance/central-engineering-management-2026-12-26`, `governance/layered-testing-protocol-2026-12-21`, and `governance/record-ci-failures-2026-12-21`. No separately published L snapshot branch was found.
- GitHub commit lookup for L SHA `f167381a8ae769139cd3c71fe104f8fde3554cc3` previously returned HTTP 422 (no commit found); commit search for `TASK-0056` returned no result. Code search for `TASK-0063` and `APR-0023` returned no result. These results do not prove the object never existed; they show it is not recoverable through the currently connected repository refs/search.
- Read-only inspection of the three files on `governance/central-engineering-management-2026-12-26` found content lengths different from the W snapshot and no TASK-0056/TASK-0063 entries. This branch therefore is not the exact W working-tree snapshot and is not accepted as L.
- Two older Library archives were identified (`NetCards_Governance_v2_2026-12-27.zip` and `Project_Governance_Hub_Starter_v0.1.0.zip`), but Files materialization returned: `This Project file does not have an authorized raw-byte materialization path`. They were not altered and their contents were not assumed.
- Existing Library reports describe L's differences and record its three expected SHA-256 hashes, but they are analysis artifacts, not the exact original file bytes. Hashes and excerpts cannot reconstruct the source files.
- Result: L EXACT SOURCE RECOVERY NOT ACHIEVED. Preserve L as an unresolved independent source. Do not synthesize files, reset refs, rewrite history, or mark the B/L/R/W archival bundle complete.
- No original source branch, source file, Governance PR #3, Android/Backend repository, test status, or application PR was changed. No tests/build/CI, D1, WhatsApp, deployment, merge, or paid service was used.
- Next safe route: recover the original local Git object/database or an independently verified L archive from the computer/worktree that held branch `governance/central-engineering-management-2026-12-26`; if unavailable, formally record L as unrecoverable and request owner approval for a preservation exception before deciding whether reconciliation can proceed with B/R/W plus an explicit L gap.
