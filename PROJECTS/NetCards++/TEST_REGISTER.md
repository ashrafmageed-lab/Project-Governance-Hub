# NetCards++ Test Register

لا توجد نتيجة ناجحة مثبتة حاليًا في السجل. وجود الاختبار أو الكود لا يعني تشغيله.

## TEST-0001 Android Build
- Component: NC-ANDROID
- Status: BLOCKED / NOT RUN حسب آخر تقرير متاح.
- SHA المطلوب: يُحدد عند تشغيل الجولة.

## TEST-0002 Android Robolectric
- Component: NC-ANDROID
- Commit reported: 14b20cfe5886673734fb709a867ea0d7b47d9a47
- Status: BLOCKED / NOT RUN.

## TEST-0003 Backend automated tests
- Component: NC-BACKEND
- Commit reported: 6c29994b233452366ae9940c855f3cd3c1f024e4
- Status: BLOCKED / NOT RUN.

## TEST-0004 Backup and restore
- Component: NC-ANDROID
- Status: BLOCKED / NOT RUN.
- المطلوب: استعادة نسخة مشفرة ونسخة قديمة والتحقق من عدم فقد البيانات.

## TEST-0005 Concurrent reservation and duplicate delivery
- Component: NC-BACKEND
- Status: BLOCKED / NOT RUN.
- المطلوب: تكرار Webhook والتزامن وانهيار العامل وغموض نتيجة الإرسال.

## قاعدة الجولة
كل اختبار يجب أن يرتبط بـCommit SHA كامل، وبيئة وأمر ومخرجات وتاريخ ونتيجة.


## TEST-0006 — Backend test-harness regression batch
- Component: NC-BACKEND (test harness only; no production files changed in this batch).
- Tested commit SHA: `924b3b1ae11187cb7792dc3c81b417edaa47995e`.
- Test branch: `backend/test-harness-fixes-2026-12-27` (local execution used detached HEAD at the exact SHA).
- Environment: Windows; Node.js/npm and Python/SQLite test environment as reported by the operator.
- Evidence directory: `NetCards-Test-Evidence/batch-924b3b1` (local path: `C:\Users\ashra\OneDrive\المستندات\opencode\NetCards-Test-Evidence\batch-924b3b1\`).
- Execution date: 2026-12-27 (+02:00).
- Results: T01 `npm run check` PASS (14 syntax checks); T02 `npm test` PASS (77/77); T03 `npm run test:concurrency` PASS; T04 `npm run test:queue` PASS; T05 `npm run test:retry` PASS; T06 `npm run test:operations` PASS.
- Summary: PASS 6 / FAIL 0 / BLOCKED 0 / NOT RUN 0.
- T03 previously failed on SHA `a192fcb564e507e46e553303e564390c3eb7dea6` because a SQLite connection remained open during TemporaryDirectory cleanup on Windows. Commit `924b3b1ae11187cb7792dc3c81b417edaa47995e` closes that query connection; T03 then passed on the new SHA.
- Repository state after the batch: same tested SHA; clean working tree; detached HEAD; no test-time source edits, package installation, CI, PR, merge, or deployment.
- Evidence status: operator-reported logs, stdout/stderr, metadata, pre/post snapshots, and summary are present in the stated local evidence directory; not independently downloaded or inspected in Governance Hub.
- Scope limitation: these results validate only the six listed Backend checks on the stated SHA/environment. They do not establish Android validation, production readiness, full WhatsApp end-to-end behavior, or closure of all Backend risks.


## TEST-0007 — PR #7 pre-repair candidate regression batch
- Component: NC-BACKEND.
- PR: [#7](https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7), Draft/open/unmerged.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Tested commit SHA: `fc6b0078529ee13f07e7ab377212afa727d0d8f9`.
- Environment: Windows 10, Node.js test runtime and Python 3.14.6/SQLite as reported by operator.
- Evidence directory: `C:\\Users\\ashra\\OneDrive\\المستندات\\opencode\\NetCards-Test-Evidence\\batch-fc6b007\\`.
- Results: T01 `npm run check` PASS (16 syntax checks); T02 `npm test` FAIL (71/98 passed, 27 failed); T03 `npm run test:concurrency` FAIL before assertions at SQLite temporary database open; T04 `npm run test:queue` FAIL before assertions at SQLite temporary database open; T05 `npm run test:retry` FAIL before assertions at SQLite temporary database open; T06 `npm run test:operations` FAIL before assertions at SQLite temporary database open.
- Summary: PASS 1 / FAIL 5 / BLOCKED 0 / NOT RUN 0.
- T02 failure groups: four Card Delivery lease-token fixture mismatches; one Node SQLite null-prototype deep comparison; one stale schema version expectation (5 vs 6); one runtime test assuming development default despite APP_ENV defaulting to production; three Worker tests lacking explicit development config/secrets; seventeen Webhook integration tests failing before assertions due the harness lacking APP_ENV=development.
- T03–T06: all stopped at `sqlite3.connect` because the Windows harness used an open `NamedTemporaryFile`; no concurrency/queue/retry/operations assertions ran. These are environment/harness failures, not evidence those behaviors passed or failed.
- Repository remained at exact SHA and clean after the batch; no source changes or external actions during execution.
- Classification: NOT PASS. This result applies only to this exact pre-repair SHA and environment.

## TEST-0008 — PR #7 post-repair candidate
- Component: NC-BACKEND.
- PR: [#7](https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7), Draft/open/unmerged.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Candidate SHA: `32269285d1c1b7351e33bec4f1a0ed1ef11c4831`.
- Status: NOT RUN / VERIFICATION PENDING.
- Source changes include random whole-card selection, updated Node test contracts, schema v6 assertions, and Windows SQLite temporary-directory repairs.
- No tests or static checks were executed after these changes. TEST-0006 and TEST-0007 do not validate this SHA.
- Next gate: separate owner authorization for an exact-SHA test batch, with independent evidence directory and no CI.


## TEST-0009 — PR #7 regression batch before follow-up fixes
- Component: NC-BACKEND.
- PR: [#7](https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7), branch `feat/backend-reconcile-gravity-2026-12-26`.
- Tested commit SHA: `32269285d1c1b7351e33bec4f1a0ed1ef11c4831`.
- Environment: Windows; Node.js and Python/SQLite as reported by operator.
- Evidence directory: `C:\\Users\\ashra\\OneDrive\\المستندات\\opencode\\NetCards-Test-Evidence\\batch-3226928\\`.
- Results: T01 `npm run check` PASS; T02 `npm test` FAIL (87/99 passed, 12 failed); T03 `npm run test:concurrency` PASS; T04 `npm run test:queue` PASS; T05 `npm run test:retry` PASS; T06 `npm run test:operations` FAIL before assertions due duplicate `(order_id, kind)` seed rows.
- Summary: PASS 4 / FAIL 2 / BLOCKED 0 / NOT RUN 0.
- T02 failure groups: eight failures due D1 harness lacking unbound `.all()`; two unhandled `delivery_status_target_not_found` promise rejections instead of HTTP 500; two recovery-route failures caused by the same missing unbound `.all()`.
- T06: duplicate `CUSTOMER_TEXT` row for the same order violated `idx_outbound_order_kind`; a secondary Windows connection cleanup error followed the seed exception.
- Exact SHA remained unchanged and the isolated clone was clean after execution. No source edits, install, CI, production operation, or external message send occurred during the test batch.
- Classification: FAIL; no test assertions for T06 were reached. This result applies only to the exact SHA and environment above.

## TEST-0010 — PR #7 follow-up fixes candidate
- Component: NC-BACKEND.
- PR: [#7](https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7), branch `feat/backend-reconcile-gravity-2026-12-26`.
- Candidate SHA: `a6903897ff1c7fc6806af4c818b565e2796e2701`.
- Status: NOT RUN / VERIFICATION PENDING.
- Follow-up source changes: D1 harness supports bound and unbound prepared-statement methods; Worker awaits the asynchronous webhook route within its error boundary; T06 uses a distinct order for its second CUSTOMER_TEXT fixture.
- No tests or syntax checks have been executed on this candidate. TEST-0009 does not validate this SHA.
- Next gate: separate owner authorization for an exact-SHA test batch, with independent evidence directory and no CI.

## TEST-0011 — PR #7 regression batch at SHA a690389
- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7 (Draft/open/unmerged).
- Tested SHA: a6903897ff1c7fc6806af4c818b565e2796e2701.
- Environment: Windows; Node.js v22.24.0, npm 10.9.9, Python 3.14.6, Python SQLite 3.50.4, Node SQLite 3.54.1 (operator-reported).
- Evidence directory: C:\Users\ashra\OneDrive\المستندات\opencode\NetCards-Test-Evidence\batch-a690389\.
- Results: T01 npm run check PASS (16 syntax checks); T02 npm test FAIL (97/99 passed, 2 failed); T03 npm run test:concurrency PASS; T04 npm run test:queue PASS; T05 npm run test:retry PASS; T06 npm run test:operations PASS.
- Summary: PASS 5 / FAIL 1 / BLOCKED 0 / NOT RUN 0.
- T02 test 78 expected 200 but received 401 because the authenticated admin event-inspection request omitted its Bearer authorization header; the separate unauthenticated request correctly expected 401.
- T02 test 83 expected 409 but received 200 because the recovery payload sender ID differed from the seeded customer's provider_user_id, so the later-event guard did not match that customer.
- T03-T06 passed their reported checks. Evidence files and logs were reported by the operator; not independently downloaded/inspected in Governance Hub.
- No source edits during the test batch; isolated clone remained at exact SHA and clean. No installs, CI, merge, deploy, D1, Cron, or real WhatsApp sends.
- Classification: FAIL; the two failing assertions are test-fixture defects confirmed by subsequent read-only source review. This batch does not validate later SHA.

## TEST-0012 — PR #7 exact-SHA regression batch after webhook fixture repairs
- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7 (Draft/open/unmerged).
- Branch: feat/backend-reconcile-gravity-2026-12-26.
- Tested SHA: f81573eff820e256d79063d2da4820838cf29a7e.
- Commit: test(webhook): fix admin auth and recovery fixtures.
- Independent worktree: C:\Users\ashra\OneDrive\المستندات\opencode\netcards-whatsapp-automation-batch-f81573e; Detached HEAD at exact SHA before and after.
- Environment: Windows 10 Pro 10.0.19045; Node.js v22.24.0; npm 10.9.9; Python 3.14.6; Python SQLite 3.50.4; Node SQLite 3.54.1 (operator-reported).
- Evidence directory: C:\Users\ashra\OneDrive\المستندات\opencode\NetCards-Test-Evidence\batch-f81573e\; summary, snapshots, T01-T06 logs, and raw stdout/stderr/meta JSON reported by operator. Evidence bytes were not independently inspected in Governance Hub.
- Results: T01 npm run check PASS (exit 0); T02 npm test FAIL (98/99 passed; exit 1); T03 npm run test:concurrency PASS (exit 0); T04 npm run test:queue PASS (exit 0); T05 npm run test:retry PASS (exit 0); T06 npm run test:operations PASS (exit 0).
- Summary: PASS 5 / FAIL 1 / BLOCKED 0 / NOT RUN 0.
- T02 remaining failure: test #78, admin webhook event inspection. The authenticated request with Bearer token succeeds, but the subsequent invalid-status request (status=UNKNOWN) omits Authorization and receives 401 while the test expects 400. The route authenticates before validating the status parameter. This is currently identified as a test-fixture defect; do not weaken production authentication.
- Prior test #83 sender/customer fixture mismatch no longer fails.
- Repository SHA and clean Detached HEAD state remained unchanged; no files edited during the test batch. No npm install/ci, GitHub Actions, CircleCI, commit, push, merge, deploy, production DB operation, Cron activation, or real WhatsApp send.
- Classification: FAIL. The five passing commands apply only to this exact SHA and reported environment; this batch does not establish production readiness, complete WhatsApp E2E safety, Android integrity, or closure of Backend risks.
- Next gate: owner approval for a narrowly scoped test-only correction to add the admin Bearer header to the invalid-status request while preserving the unauthenticated-request 401 assertion, followed by a separate exact-SHA test batch.


## TEST-0013 — PR #7 admin invalid-status fixture correction candidate
- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7 (Draft/open/unmerged).
- Branch: feat/backend-reconcile-gravity-2026-12-26.
- Candidate SHA: 2d66d329516f20a7df0492217629472955b7e865.
- Change: test-only Authorization header added to the status=UNKNOWN admin request; unauthenticated 401 assertion retained.
- Status: NOT RUN / VERIFICATION PENDING.
- No tests or syntax checks have been executed on this SHA. TEST-0012 does not validate this candidate.
- Next gate: separate owner authorization for an exact-SHA six-test batch; no CI or package installation.


## TEST-0013 — PR #7 exact-SHA six-test batch after admin fixture correction
- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7 (Draft/open/unmerged; no merge approval).
- Branch: feat/backend-reconcile-gravity-2026-12-26.
- Tested SHA: 2d66d329516f20a7df0492217629472955b7e865.
- Commit: test(webhook): authenticate invalid status fixture.
- Owner authorization: APR-0011 (exact-SHA T01-T06 test execution only).
- Independent worktree: C:\Users\ashra\OneDrive\المستندات\opencode\netcards-whatsapp-automation-worktree-2d66d32; Detached HEAD.
- Environment: Windows 10 Pro 10.0.19045; Node.js v22.24.0; npm 10.9.9; Python 3.14.6; Python SQLite 3.50.4; Node SQLite 3.54.1; Git 2.56.1.windows.2 (operator-reported).
- Evidence directory: C:\Users\ashra\OneDrive\المستندات\opencode\NetCards-Test-Evidence\batch-2d66d32\; pre/post snapshots, summary, six command logs, raw stdout/stderr, and per-test metadata reported by operator. Evidence bytes have not yet been independently inspected in Governance Hub.
- Results (operator-reported): T01 npm run check PASS (16 syntax checks, exit 0); T02 npm test PASS (99/99, exit 0); T03 npm run test:concurrency PASS (exit 0); T04 npm run test:queue PASS (exit 0); T05 npm run test:retry PASS (exit 0); T06 npm run test:operations PASS (exit 0).
- Summary: PASS 6 / FAIL 0 / BLOCKED 0 / NOT RUN 0 (operator-reported).
- State checks (operator-reported): SHA unchanged before/after; clean working tree before/after; detached HEAD; no diff/stash; original worktree untouched.
- Execution controls (operator-reported): no npm install/ci, GitHub Actions, CircleCI, source edits, commit, push, merge, deploy, D1, Cron, or real WhatsApp sends.
- T02 details: all 99 tests passed. SQLite experimental warnings and two expected successful-test logs request_failed delivery_status_target_not_found were reported; no failures, skips, or cancellations.
- Classification: PASS — REPORTED, bounded to this exact SHA, six commands, and stated Windows environment. Raw evidence files were listed but not attached to this conversation or independently inspected; do not label this independently audited.
- Scope limitation: does not establish Android validation, production readiness, full WhatsApp end-to-end behavior, safe real-message delivery, or closure of all Backend risks. No merge/deploy authorization is implied.


## TEST-0014 — Independent validation of TEST-0013 evidence archive
- Related execution: TEST-0013 / SHA `2d66d329516f20a7df0492217629472955b7e865`.
- Archive received in conversation: `NetCards-Backend-Test-Evidence-2d66d32.zip`.
- Archive size: 26,197 bytes.
- Archive SHA-256 independently calculated from the uploaded bytes: `c789f2d23e38c9db8455400388ce11ca3548637a21947f63132947678b02c640` (matches the operator-reported archive hash).
- Archive structure independently inspected: 28 entries total — 27 evidence files plus `SHA256SUMS.txt`; all six raw stdout/stderr/meta triplets are present; no duplicate archive paths.
- Internal checksum validation: all 27 evidence files are listed; zero missing/extra entries and zero SHA-256 mismatches against `SHA256SUMS.txt`.
- Independent content consistency checks: all six metadata JSON files parse; each records the same tested SHA before/after, clean status before/after, and exit code 0; each combined log contains its corresponding raw stdout and stderr; T02 TAP output reports 99 passed, 0 failed, 0 skipped, 0 cancelled; T03-T06 contain the expected success markers; pre/post snapshots report the same exact HEAD and clean detached worktree.
- Result: **EVIDENCE PACKAGE INTEGRITY — INDEPENDENTLY VERIFIED** for the uploaded archive and its internal consistency.
- Test execution classification remains **PASS — OPERATOR-REPORTED, EVIDENCE-CORROBORATED**. The archive is self-reported execution output; this review did not rerun the commands or independently observe the Windows machine/worktree. The archive checksums prove consistency of the supplied package, not the truth of the underlying execution environment or test invocation.
- Scope remains limited to the six Backend checks on the exact SHA above. No Android, production, real WhatsApp, live D1/Cron, deployment, or full end-to-end readiness conclusion is implied. No PR merge or production approval is granted.


## TEST-0015 — WhatsApp auto-issue random whole-card and prior-event CAS regression
- Component: NC-BACKEND.
- Stable Test ID: `NC-BE-AUTOISSUE-RANDOM-WHOLE-CARD-001`.
- Suite placement: Backend Integration → Webhook Conversation Transaction → WhatsApp Auto-Issue.
- Source: `backend/test/webhook_idempotency_integration.test.js`; production path: `backend/src/conversation_transaction.js::commitConversationEvent`.
- Test intent: one end-to-end transaction-level integration case covering random selection of one complete available card row, atomic order/card linkage, and successful session CAS when a previous non-NULL `last_event_id` exists.
- Assertions authored: `ORDER BY RANDOM()` is used and FIFO is absent; order.card_id maps to one stored row with matching username, password_ciphertext, and plan; exactly one card is ISSUED; remaining stock is preserved; one order and its two outbound queue rows are committed; the event is PROCESSED; session is COMPLETED, revision advances from 4 to 5, and last_event_id advances from the prior processed event to the current event.
- Fixture integrity: seeds the customer row, a prior PROCESSED conversation event, and a pre-existing PAYMENT_METHOD session with non-NULL last_event_id.
- Implementation branch: `feat/backend-reconcile-gravity-2026-12-26`; final candidate SHA: `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- Status: NOT RUN / VERIFICATION PENDING. No syntax check, test execution, build, package installation, CI, D1/Worker runtime, or concurrency execution was performed after the change.
- Batch organization: include this stable test ID in the future Backend Integration batch; run only as part of an owner-authorized exact-SHA test package with environment, command, raw output, exit code, and pre/post SHA/clean-state evidence.
- Scope limitation: passing this SQLite harness case alone will not establish production D1 concurrency safety, full WhatsApp delivery, or production readiness.


## TEST-0016 — Organized PR #7 Backend Integration batch definition
- Component: NC-BACKEND.
- Batch ID: NC-BE-BATCH-PR7-001.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7 (Draft/open/unmerged).
- Branch: feat/backend-reconcile-gravity-2026-12-26.
- Candidate SHA: 21112a5a42c141529b4cf44024f6c2f79195bdf3 (must re-check branch HEAD immediately before any authorized run; if HEAD differs, stop and request a new exact-SHA approval).
- Batch purpose: revalidate the six existing Backend checks after the auto-issue random whole-card change and the non-NULL previous-event CAS correction; include stable regression NC-BE-AUTOISSUE-RANDOM-WHOLE-CARD-001 (TEST-0015).
- Ordered commands:
  1. T01 — npm run check — Node syntax/static parse checks.
  2. T02 — npm test — all test/*.test.js Node tests; this automatically includes TEST-0015 in backend/test/webhook_idempotency_integration.test.js.
  3. T03 — npm run test:concurrency.
  4. T04 — npm run test:queue.
  5. T05 — npm run test:retry.
  6. T06 — npm run test:operations.
- Package source verified read-only: backend/package.json; no new npm script is needed and no duplicate one-test command is introduced.
- Execution protocol: isolated clean worktree at exact SHA; capture environment/tool versions; record pre/post HEAD and clean status; execute one command at a time without source edits; retain raw stdout/stderr, exit code, and per-command metadata; classify each PASS/FAIL/BLOCKED/NOT RUN. If a command fails, record the failure and continue only according to the previously approved batch protocol; do not repair during the run.
- Constraints: no npm install/ci; no GitHub Actions or CircleCI; no commit/push/merge/deploy; no D1/Worker runtime, Cron activation, or real WhatsApp sends.
- Status: PLAN DEFINED / NOT RUN / NOT AUTHORIZED. APR-0014 authorizes package organization only. Separate owner authorization is required for execution on the final exact SHA.
- Evidence boundary: prior TEST-0013 PASS evidence belongs only to SHA 2d66d329516f20a7df0492217629472955b7e865; it does not validate this newer candidate.

## TEST-0017 — NC-BE-BATCH-PR7-001 exact-SHA execution results
- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7 (Draft/open/unmerged).
- Branch: feat/backend-reconcile-gravity-2026-12-26; local execution used detached HEAD.
- Tested SHA: 21112a5a42c141529b4cf44024f6c2f79195bdf3.
- Commit: test(backend): seed customer for session CAS fixture.
- Owner authorization: APR-0015 (exact-SHA six-command test execution only).
- Execution location reported: isolated clone at C:\Users\ashra\OneDrive\المستندات\opencode\netcards-whatsapp-automation-batch-21112a5; original working folder reported untouched.
- Environment (operator-reported): Windows 10 Pro 10.0.19045; Git 2.56.1.windows.2; Node.js v22.24.0; npm 10.9.9; Python 3.14.6; Python SQLite 3.50.4; Node SQLite 3.54.1.
- Evidence directory reported: C:\Users\ashra\OneDrive\المستندات\opencode\NC-BE-BATCH-PR7-001. Listed contents include pre/post snapshots, summary, six combined logs, raw stdout/stderr, and six metadata JSON files. Evidence bytes have not yet been uploaded to this conversation or independently inspected.
- Results (operator-reported): T01 npm run check PASS (exit 0; 16 node --check checks); T02 npm test PASS (100/100, exit 0; 0 failed/skipped/cancelled); T03 npm run test:concurrency PASS (exit 0; reservation_and_confirmation_concurrency_ok); T04 npm run test:queue PASS (exit 0; outbound_queue_concurrency_ok one_claim_one_attempt_one_sent_result); T05 npm run test:retry PASS (exit 0; outbound_retry_failures_ok definite_rejection_retry_unknown_quarantine_expired_lease_quarantine); T06 npm run test:operations PASS (exit 0; operations_dashboard_metrics_ok queue_leases_attempts_failures).
- Summary: PASS 6 / FAIL 0 / BLOCKED 0 / NOT RUN 0 (operator-reported).
- State checks (operator-reported): exact SHA unchanged before/after; clean status before/after; detached HEAD; no diff/stash.
- Execution controls (operator-reported): no npm install/ci, GitHub Actions, CircleCI, source edits, commit, push, merge, deploy, D1/Worker production operation, Cron activation, or real WhatsApp sends.
- Classification: PASS — OPERATOR-REPORTED, exact-SHA bounded. Raw evidence is listed but not yet independently inspected; do not label independently audited or evidence-corroborated until archive/logs are supplied and checked.
- TEST-0015 / NC-BE-AUTOISSUE-RANDOM-WHOLE-CARD-001 is included in T02 and is reported as part of the 100/100 passing tests. This updates its execution status to PASS — OPERATOR-REPORTED on this SHA.
- Scope limitation: local test success does not establish production D1 concurrency behavior, Android sync, full WhatsApp image/template delivery, real provider delivery, or production readiness. No PR merge/deploy/production authorization is implied.



## TEST-0018 — NC-BE-BATCH-PR7-001 uploaded archive evidence inspection
- Component: NC-BACKEND / QA / Governance.
- Related execution: TEST-0017 / TASK-0021 / APR-0015.
- Tested SHA: `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- Uploaded archive: `NC-BE-BATCH-PR7-001.zip`; size 23,804 bytes; independently calculated archive SHA-256: `afdfaa1e386d36399fab3e3a4d7dcde59b08980efa72a57c2f398565a125d02f`.
- Archive inspection: ZIP CRC test passed; exactly 27 entries; expected summary, pre/post snapshots, six combined logs, and six raw stdout/stderr/meta triplets are present; no archive corruption detected.
- Metadata consistency: all six JSON metadata files parse; every command, test ID, SHA/SHA-after, exit code, and result matches the stated batch; all six report exit code 0 and PASS; stdout/stderr character counts match actual extracted files; all stderr files are empty.
- Git-state evidence: pre/post snapshots both record detached HEAD at the exact tested SHA and clean working tree; no diff or stash is recorded. This is archive-content corroboration, not direct observation of the operator's machine.
- Combined logs: each T01-T06 combined log contains its corresponding raw stdout and stderr and records exit code 0.
- T02: TAP output independently read from the uploaded raw stdout reports 100 tests, 100 pass, 0 fail, 0 skipped, 0 cancelled. Regression `WhatsApp automatic issuance randomly selects one whole available card record atomically` is test #84 and passed. It is included in `npm test`.
- T03-T06: raw outputs contain the expected completion markers for reservation/confirmation concurrency, one-claim/one-attempt outbound queue concurrency, retry/unknown-outcome quarantine cases, and operations dashboard metrics.
- Result: **ARCHIVE INTEGRITY AND INTERNAL EVIDENCE CONSISTENCY — INDEPENDENTLY VERIFIED**. Execution classification: **PASS — OPERATOR-EXECUTED, EVIDENCE-CORROBORATED**. This review did not rerun the commands or independently observe the Windows host/worktree; the evidence remains self-reported execution output.
- TEST-0015 execution status is superseded from NOT RUN to PASS — EVIDENCE-CORROBORATED for this exact SHA, because the whole-card/auto-issue regression appears as test #84 and passes in T02.
- Scope limitation: no proof of live Cloudflare D1 behavior, production concurrency, Android sync, real WhatsApp provider delivery, Cron operation, deployment, or production readiness. No merge/deploy/production authorization is granted.


### TEST-0018 source-level assertion scope clarification
- Read-only GitHub source readback was also completed for `backend/test/webhook_idempotency_integration.test.js` at exact commit `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- The passing test explicitly asserts that the executed prepared SQL includes `ORDER BY RANDOM()` and excludes the prior FIFO ordering; the issued order's `card_id` resolves to one stored row whose ID, username, ciphertext, and plan all match the same fixture record; exactly one card becomes ISSUED, two remain AVAILABLE, the order/card link and two outbound rows exist, and the webhook/session state advances including revision 4→5 and `last_event_id`.
- Precision limit: this regression verifies use of the random SQL ordering clause and whole-row integrity for the issued record. It does **not** statistically test distribution/uniformity across repeated draws, nor does it prove production D1 transaction semantics or simultaneous live requests.


## TEST-0019 — Monotonic delivery status under out-of-order SENT events
- Stable test ID: `NC-BE-DELIVERY-STATUS-MONOTONIC-001`.
- Component: NC-BACKEND / WhatsApp delivery status / admin reconciliation.
- Candidate PR #7 head: `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- Regression coverage added:
  1. Unit SQL guard verifies a stale SENT status cannot overwrite FAILED, DELIVERED, or READ.
  2. Webhook integration regression sends a SENT status event after the outbound row is already FAILED and asserts the row remains FAILED while the status event is safely processed.
  3. Admin reconciliation regression applies a quarantined stale SENT event and asserts the outbound row remains FAILED, the event is reconciled, and no resend occurs.
- Production source paths changed: `backend/src/delivery_status.js` and `backend/src/index.js`.
- Test paths changed: `backend/test/delivery_status.test.js` and `backend/test/webhook_idempotency_integration.test.js`.
- Status: CODE CHANGED / REGRESSION ADDED / **NOT RUN**. The previous approved batch applies only to SHA `21112a5a42c141529b4cf44024f6c2f79195bdf3` and does not authorize tests on this new SHA.
- Acceptance requires a separately authorized exact-SHA test batch. No GitHub Actions, CircleCI, D1/Worker runtime, Cron, WhatsApp send, merge, or deployment.
## TEST-0020 — Monotonic delivery-status guards against stale SENT events
- Stable test ID: `NC-BE-DELIVERY-STATUS-MONOTONIC-001`.
- Component: NC-BACKEND / WhatsApp delivery status and admin reconciliation.
- PR: Backend #7, OPEN / DRAFT / NOT MERGED.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Exact candidate/tested SHA: `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- Source files: `backend/src/delivery_status.js`, `backend/src/index.js`.
- Regression files: `backend/test/delivery_status.test.js`, `backend/test/webhook_idempotency_integration.test.js`.
- Coverage:
  1. Unit-level delivery status transition guard.
  2. Normal Webhook path: stale SENT must not downgrade an outbound row already FAILED.
  3. Admin reconciliation path: stale SENT must preserve FAILED and must not resend.
- Exact reported invocation from `backend`:
  `node --test --test-name-pattern="applies delivery status by provider message id and preserves monotonic guards|stale SENT webhook cannot downgrade a FAILED outbound message|admin reconciliation of a stale SENT event preserves FAILED outbound status" test/delivery_status.test.js test/webhook_idempotency_integration.test.js`
- Reported execution: once; 3 executed / 3 PASS / 0 FAIL; TAP `1..3`, `# pass 3`; exit code 0; duration 7.370s; stderr empty. Reported worktree was detached at the exact SHA and clean before/after.
- Evidence classification: **PASS — OPERATOR-REPORTED / RAW EVIDENCE NOT YET REVIEWED**. The raw logs/metadata/archive are not currently available for independent inspection. Do not label this EVIDENCE-CORROBORATED or independently audited.
- Authorization: no exact-SHA execution authorization was located in APPROVALS.md during this pass. Record this gap; do not infer approval from implementation approval or a previous SHA's test approval.
- Repeat policy: do not rerun these three cases on the same unchanged SHA solely to reproduce the reported result. If later source changes affect these paths, define a new exact-SHA test batch and obtain explicit authorization.
- Limitations: this local test result does not prove live Cloudflare D1 concurrency, production Worker behavior, provider delivery, full customer issuance, or production readiness. No GitHub Actions/CircleCI, D1/Worker runtime, Cron, real WhatsApp send, merge, or deployment is implied.
