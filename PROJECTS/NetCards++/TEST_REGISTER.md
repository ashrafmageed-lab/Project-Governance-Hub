# NetCards++ Test Register

لا توجد نتيجة ناجحة مثبتة حاليًا في السجل. وجود الاختبار أو الكود لا يعني تشغيله.

## حالة معمارية الاختبارات
- **Layered Testing Architecture:** APPROVED — اعتمد المالك الهيكل الطبقي وبروتوكول منع التداخل والتكرار والتتبع.
- **حالة التطبيق:** PROPOSED / NOT IMPLEMENTED — لا يعني اعتماد المعمارية أن جرد الاختبارات أو إعادة تنظيمها أو تنفيذ المشغّل قد اكتمل.
- **المرجع الحاكم:** `GOVERNANCE/PROTOCOL.md`، قسم «معيار حوكمة الاختبارات الطبقي».
- **الخطوة التالية الإلزامية:** جرد المستودعين وملفات الاختبار والأوامر والـCI ومصادر الحقيقة قبل إنشاء اختبارات أو ملفات جديدة.
- **قيود التنفيذ:** لا حذف أو تعطيل لاختبار قائم دون توثيق ومراجعة وموافقة المالك عند الحاجة؛ لا دمج في مستودعات التطبيقات؛ لا ادعاء نجاح دون دليل مربوط بـCommit SHA.

## الطبقات المرجعية المعتمدة
0. Test Governance & Source of Truth.
1. Static/Fast Checks.
2. Unit Tests.
3. Component Tests.
4. Contract Tests.
5. Database/Transaction Tests.
6. Integration Tests.
7. End-to-End Tests.
8. Failure/Security/Recovery Tests.

يُحدد نطاق كل طبقة بعد الجرد؛ ولا تُفرض طبقة غير ملائمة.

## حزم التشغيل المرجعية
- `PACK-QUICK`
- `PACK-ANDROID`
- `PACK-BACKEND`
- `PACK-DATABASE`
- `PACK-CONTRACT`
- `PACK-CRITICAL`
- `PACK-RELEASE`

هذه الحزم محددات تشغيل تشير إلى Test IDs الأصلية فقط، ولا تحتوي نسخًا من الاختبارات. لم يُثبت بعد أن هذه الحزم أو مشغّلها موجودان في المستودعات.

## بطاقة تعريف الاختبار
كل اختبار جديد أو قائم عند جرده يجب أن يُربط بالحقول التالية:
- Test ID ثابت وفريد.
- Layer.
- Component.
- Requirement / Risk / Bug / Decision.
- Source of Truth.
- Owner.
- Dependencies.
- Trigger.
- Command.
- Expected Result.
- Evidence.
- Lifecycle Status، ونتيجة التشغيل منفصلتين.

## حالات دورة الحياة ونتيجة التشغيل
- Lifecycle: `PROPOSED`, `ACTIVE`, `OBSOLETE`, `RETIRED`.
- Execution: `PASS`, `FAIL`, `BLOCKED`, `SKIPPED`.
- لا تعني `ACTIVE` أن الاختبار نجح، ولا تعني `PASS` صلاحية الاختبار إلى الأبد.
- كل نتيجة تشغيل يجب أن تسجل SHA كاملًا وتاريخًا وبيئة وأمرًا ومخرجات/دليلًا.

## الاختبارات المسجلة حاليًا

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


## جرد أولي موثق — VER-0002 (2026-12-21)

> هذه لقطة جرد للمصدر الحالي، وليست نتيجة تشغيل اختبارات. جميع الاختبارات أدناه موجودة في الشفرة، لكن لم يُثبت تشغيلها في هذه الجولة.

### خط الأساس
- Android repository: `ashrafmageed-lab/NetCards`
- Branch: `main`
- Commit SHA: `1a73065e1c480bf416fd1041f95e023f4c814473`
- Tree SHA: `0caf36b1f043d1482dbf53475d3689a0ec12856b`
- تم فحص شجرة المستودع كاملة: 112 مدخلًا، و6 ملفات اختبار فعلية (5 تحت `app/src/test` وواحد تحت `app/src/androidTest`).
- العدد: 18 حالة `@Test`؛ منها 15 حالة مرتبطة بسلوك التطبيق و3 حالات نموذجية/Smoke تحتاج قرارًا بشأن الاحتفاظ بها أو استبدالها، ولا تُحذف الآن.
- لا توجد مسارات `.github/workflows/` في شجرة هذا الـCommit.
- توجد `gradle/wrapper/gradle-wrapper.properties`، لكن لم تظهر ملفات `gradlew` أو `gradlew.bat` أو `gradle-wrapper.jar` في الشجرة. README يذكر استخدام Gradle المثبت لتنفيذ `gradle :app:testDebugUnitTest`.
- Dependencies الاختبار المعلنة تشمل JUnit وAndroidX Test وRobolectric وCoroutines Test. وجودها لا يثبت نجاح التشغيل.

### سجل الاختبارات المكتشفة
جميع السجلات التالية: Lifecycle = `PROPOSED` لحين اعتماد تصنيفها النهائي؛ Last execution = `NONE — NOT RUN IN VER-0002`. المالك المقترح: Android Engineer مع QA. المحفز: كل تغيير يمس السلوك أو مصدر الحقيقة المرتبط. أمر المجموعة: `gradle :app:testDebugUnitTest` وفق README الحالي، ويجب إعادة التحقق من بيئة Gradle قبل التشغيل.

#### Unit — CardTextParser
Source of Truth: `app/src/main/java/com/example/cardsmanager/domain/CardTextParser.kt`.
Dependency: JUnit. Expected result هو السلوك المحدد في اسم الحالة واختبار التأكيد.

| Test ID | Existing test function | Expected behavior | Evidence blob SHA |
|---|---|---|---|
| NC-AND-UNIT-001 | `parse_validCommaSeparated` | قبول صفوف CSV الصحيحة واستخراج الحقول | `15f66e8326053c9cbd3255726dff5009958c6d16` |
| NC-AND-UNIT-002 | `parse_detectsSemicolonAndTabDelimiters` | دعم الفاصلة المنقوطة وTab والقيمة الافتراضية للخطة | `15f66e8326053c9cbd3255726dff5009958c6d16` |
| NC-AND-UNIT-003 | `parse_stripsBomSuccessfully` | إزالة BOM من بداية الإدخال | `15f66e8326053c9cbd3255726dff5009958c6d16` |
| NC-AND-UNIT-004 | `parse_skipsHeaderAndComments` | تخطي العنوان والتعليقات | `15f66e8326053c9cbd3255726dff5009958c6d16` |
| NC-AND-UNIT-005 | `parse_skipsDuplicatesWithinSameFileCaseInsensitive` | كشف تكرار اسم المستخدم دون حساسية لحالة الأحرف داخل الملف | `15f66e8326053c9cbd3255726dff5009958c6d16` |
| NC-AND-UNIT-006 | `parse_recordsInvalidLinesWithReasons` | تسجيل الأسطر غير الصالحة وأرقامها وأسبابها | `15f66e8326053c9cbd3255726dff5009958c6d16` |
| NC-AND-UNIT-007 | `exportToText_formatsCorrectly` | إخراج الكروت بصيغة النص المتوقعة | `15f66e8326053c9cbd3255726dff5009958c6d16` |

#### Unit — MessageTemplate
Source of Truth: `app/src/main/java/com/example/cardsmanager/domain/MessageTemplate.kt`.
Dependency: JUnit. Expected result هو صحة تنسيق الرسالة واستبدال المتغيرات وترقيم الرسائل المجمعة.

| Test ID | Existing test function | Expected behavior | Evidence blob SHA |
|---|---|---|---|
| NC-AND-UNIT-008 | `formatSingleCard_replacesVariables` | استبدال متغيرات الرسالة الفردية بالقيم الصحيحة | `ab35ff4bebd84ce9749618917835576587a21e60` |
| NC-AND-UNIT-009 | `formatMultipleCards_numbersAndSeparatesCards` | تنسيق مجموعة الكروت وترقيمها وفصلها | `ab35ff4bebd84ce9749618917835576587a21e60` |

#### Component / Database — CardsDaoRobolectricTest
Source of Truth: `CardsDao.kt` و`Entities.kt` و`CardsDatabase.kt`.
Dependencies: Room in-memory database وRobolectric وAndroidX Test وCoroutines. Command: `gradle :app:testDebugUnitTest --tests '*CardsDaoRobolectricTest'` (صيغة الفلتر تحتاج تحققًا عند التشغيل).

| Test ID | Existing test function | Expected behavior | Evidence blob SHA |
|---|---|---|---|
| NC-AND-DB-001 | `uniqueConstraint_skipsDuplicateUsernameInSameCategoryCaseInsensitive` | رفض تكرار اسم المستخدم داخل الفئة مع السماح به في فئة أخرى | `bc9babfbe52bfea88949959fd7601447579ea6ac` |
| NC-AND-DB-002 | `atomicDispense_marksCardAsIssuedAndSetsTimestamp` | تحويل الكارت المتاح إلى ISSUED وتسجيل الوقت وتسلسل السحب حتى نفاد المخزون | `bc9babfbe52bfea88949959fd7601447579ea6ac` |
| NC-AND-DB-003 | `undoDispense_restoresCardToAvailable` | إعادة الكارت المسحوب إلى AVAILABLE | `bc9babfbe52bfea88949959fd7601447579ea6ac` |
| NC-AND-DB-004 | `cascadeDelete_deletesAllCardsInCategory` | حذف كروت الفئة عند حذفها وفق علاقة Cascade الحالية | `bc9babfbe52bfea88949959fd7601447579ea6ac` |
| NC-AND-DB-005 | `softDelete_movesCardToTrashAndRestoresIt` | نقل الكارت إلى Trash ثم استعادته | `bc9babfbe52bfea88949959fd7601447579ea6ac` |
| NC-AND-DB-006 | `emptyTrash_permanentlyDeletesOnlyTrashCards` | حذف عناصر Trash فقط مع بقاء الكروت الأخرى | `bc9babfbe52bfea88949959fd7601447579ea6ac` |

#### Existing smoke/example tests — review pending
هذه الاختبارات موجودة ويجب الحفاظ عليها حتى مراجعتها. لا تُعد بديلًا عن اختبارات منطق التطبيق.

| Test ID | Path / function | Expected behavior | Evidence blob SHA |
|---|---|---|---|
| NC-AND-SMOKE-001 | `app/src/test/java/com/example/ExampleUnitTest.kt::addition_isCorrect` | فحص حسابي نموذجي لا يغطي سلوك NetCards | `e8edd2c5ce97e52b2aec4264020ba783c24e451d` |
| NC-AND-SMOKE-002 | `app/src/test/java/com/example/ExampleRobolectricTest.kt::read string from context` | قراءة اسم التطبيق من موارد Android | `92055d3792115a90edd71f66baa0b223a9a9b9d1` |
| NC-AND-SMOKE-003 | `app/src/androidTest/java/com/example/ExampleInstrumentedTest.kt::useAppContext` | التحقق من package name على جهاز/محاكي | `5e4660ceb7b7bfb2039aa32b62265ec955b4d63c` |

### فجوات الاختبار المؤكدة من الجرد
1. لا يوجد اختبار ظاهر للتزامن الفعلي بين عمليتي صرف متزامنتين؛ الاختبار الحالي يثبت التتابع فقط داخل قاعدة بيانات in-memory.
2. لا توجد اختبارات ظاهرة لترحيلات Room أو ترقية قاعدة بيانات مستخدم قديمة.
3. لا توجد اختبارات ظاهرة لدورة Backup/Restore أو سلامة الاستعادة الجزئية أو تكرار الاستعادة.
4. لا توجد اختبارات ظاهرة لفشل الشبكة/العمل Offline أو لاستمرارية البيانات بعد إعادة تشغيل قاعدة البيانات.
5. لا توجد اختبارات ظاهرة لعقود Android ↔ Backend.
6. لا توجد اختبارات ظاهرة في شجرة Backend المتاحة لنا حتى الآن؛ راجع حدود الجرد أدناه.

### نتائج فحص المخاطر المرتبطة بالاختبار
- `CardsDatabase.kt`: Room database version = 1، و`exportSchema = false`، مع `fallbackToDestructiveMigration(dropAllTables = true)`. هذه نقطة خطر مؤكدة تستلزم مراجعة مستقلة واختبار ترحيل مانع لفقد البيانات قبل أي ترقية؛ لم يتم تغيير الكود.
- `BackupManager.kt`: `createBackupJson` يضع حقول كلمات المرور داخل JSON كنص. لم يثبت من هذا الملف وحده إن كانت طبقة الاستدعاء تشفر الملف قبل حفظه أو مشاركته؛ يلزم تتبع المسار كاملًا قبل إصدار حكم نهائي. لا تستخدم بيانات حقيقية في الاختبارات.
- `CardsDaoRobolectricTest` يستخدم قاعدة بيانات in-memory، لذلك لا يثبت سلوك الاستمرارية أو الترحيل أو الاستعادة على ملف قاعدة بيانات فعلي.

### حدود جرد Backend والبيئة
- Backend repository هو `ashrafmageed-lab/netcards-whatsapp-automation`، والفرع الافتراضي `master`، والمستودع Private.
- README الحالي يصف المشروع بأنه في مرحلة التخطيط والتأسيس، ويوجه إلى `MASTER_PROMPT_AR.md` و`PROJECT_PLAN_AR.md`.
- محاولات قراءة `package.json` و`wrangler.toml` و`vitest.config.ts` من جذر المستودع لم تُرجع ملفات؛ كما أن بحث الكود لم يعرض نتائج. لا يكفي ذلك للجزم بعدم وجودها داخل مجلد فرعي.
- أداة الاتصال المتاحة لا تعرض شجرة ملفات المستودع الخاص؛ لذلك Backend inventory = BLOCKED / INCOMPLETE حتى تتاح شجرة كاملة أو نسخة ZIP/مخرجات `git ls-files`. لا تنشأ أوامر أو اختبارات Backend على التخمين.
- بيئة التنفيذ الحالية تحتوي JDK 21 وGit، لكنها لا تحتوي Gradle، ولا تستطيع الوصول إلى GitHub عبر الشبكة. لذلك لم تُشغّل اختبارات Android في هذه الجولة. النتيجة: NOT RUN، وليست PASS أو FAIL.

### الخطوة التالية
1. استكمال شجرة Backend وجرد ملفاتها وأوامرها وCI.
2. مراجعة مسار النسخ الاحتياطي والاستعادة في Android كاملًا، وملفات إعداد Room.
3. تثبيت متطلبات الاختبارات الناقصة وربطها بالمتطلبات والمخاطر قبل إنشاء حالات جديدة.
4. إعداد حزم تشغيل لا تكرر الاختبارات، ثم توفير بيئة تشغيل مجانية موثوقة وتسجيل نتائجها على SHA محدد.
5. لا يُحذف أي اختبار من الاختبارات المكتشفة في VER-0002.


## VER-0003 — Backend production-path and Webhook integration tests (2026-12-21)

**Source branch:** \`fix/dispatcher-lease-lost-outcome-2026-12-21\`  
**PR:** https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/3  
**Commit SHA at registration:** \`5c9edb5a90a131acbfcee4702eee85fd6680bd25\`  
**Lifecycle:** PROPOSED — changes remain in Draft PRs.  
**Execution:** BLOCKED / PENDING — no full execution evidence on an approved alternate runner. A syntax-only \`node --check\` was performed for the new Webhook integration test file; it is not a behavioral test result.

### Registered test cases

| Test ID | Layer | Source test | Expected behavior | Lifecycle | Last execution |
|---|---|---|---|---|---|
| NC-BE-ORDER-001 | Database/Transaction + Component | \`orders_production_paths.test.js::production reserveCard preserves idempotency...\` | Repeated idempotency key returns the same order; conflicting payload is rejected; second request cannot reserve unavailable stock. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-ORDER-002 | Database/Transaction + Component | \`orders_production_paths.test.js::production confirmOrder issues...\` | Confirmation issues the reserved card and repeated confirmation does not create duplicate outbound messages. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-OUTBOUND-001 | Database/Transaction | \`outbound_production_paths.test.js::production enqueue, claim, and UNKNOWN...\` | Production queue functions persist UNKNOWN conservatively and prevent automatic re-claim. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-OUTBOUND-002 | Database/Transaction | \`outbound_production_paths.test.js::production result recording permits...\` | Only explicitly retryable definite failures can be claimed again. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-OUTBOUND-003 | Failure/Recovery | \`outbound_production_paths.test.js::production claim quarantines...\` | Expired in-flight lease is quarantined and is not automatically re-sent. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-DISPATCH-001 | Component | \`card_delivery.test.js::does not report SENT when...\` | Provider acceptance followed by lease_lost during persistence must not be reported as SENT. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-WEBHOOK-001 | Integration/Concurrency | \`webhook_idempotency_integration.test.js::processes only one...\` | Two concurrent deliveries of a new event produce one set of side effects. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-WEBHOOK-002 | Integration/Concurrency | \`webhook_idempotency_integration.test.js::compare-and-set permits...\` | Concurrent retries of FAILED event allow only one processor to claim it. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-WEBHOOK-003 | Integration/Idempotency | \`webhook_idempotency_integration.test.js::returns a processed duplicate...\` | A PROCESSED duplicate does not repeat conversation side effects. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-WEBHOOK-004 | Security/Integration | \`webhook_idempotency_integration.test.js::rejects an invalid Meta signature...\` | Invalid signature is rejected before event or audit persistence. | PROPOSED | BLOCKED / NOT RUN |
| NC-BE-WEBHOOK-005 | Security/Integration | \`webhook_idempotency_integration.test.js::accepts a valid Meta signature...\` | Valid Meta signature reaches the Worker processing path. | PROPOSED | BLOCKED / NOT RUN |

### Test environment and limitations
- The tests call production functions or \`worker.fetch()\`; the database adapter is a local SQLite D1-compatible harness built for tests.
- The harness is not Cloudflare D1 and does not prove multi-process concurrency or production Worker scheduling.
- Unsigned mode is enabled only in the two concurrency/replay tests to isolate idempotency; the signature tests exercise signed and invalid-signed HTTP requests.
- Suggested focused command: \`cd backend && node --test test/webhook_idempotency_integration.test.js\`.
- Suggested full Node suite: \`cd backend && npm test\`.
- Do not mark PASS until commands are run on the exact registered SHA in an approved environment and output is preserved.


## VER-0004 — مراجعة أدلة Backend PR #6 (2026-12-26)

- Component: NC-BACKEND.
- PR: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/6
- Head SHA: b9882904c3f20b99f4406e237c186186d880e720.
- PR body reports npm test 77/77, concurrency/queue/retry/backoff/operations/check and encrypted restore drill successful.
- Verification status: BLOCKED / NOT INDEPENDENTLY VERIFIED — this review inspected PR diff and metadata only; no test was executed in this review, and no complete test artifact tied to this exact SHA was verified.

### Supplied local execution output (SHA unattributed)
- Command: node --test test/*.test.js.
- Environment shown: Windows Node.js test runner.
- Reported totals: 77 tests, 76 pass, 1 fail, EXIT_CODE=1.
- Failure: outbound_dispatcher.test.js, META_4 / Rate limit reached; expected retryable=true, actual retryable=false.
- Commit SHA: NOT PRESENT IN THE OUTPUT.
- Classification: FAIL — UNATTRIBUTED RUN. Do not assign this failure to PR #6 head until SHA is established; equally, do not ignore it when reconciling the PR's 77/77 claim.

### Required rerun before PR #6 approval
- Pin exact head SHA b9882904c3f20b99f4406e237c186186d880e720 (or a later reviewed head).
- Run existing scripts only in an approved non-GitHub-Actions environment.
- Preserve environment versions, exact commands, full output, exit codes, and SHA.
- Add integration coverage for webhook conversation replies and autonomous dispatcher trigger; existing unit tests do not prove those runtime paths.
- GitHub Actions remains prohibited; do not inspect or use its checks/logs.



## VER-0007 — Owner-approved continuation checkpoint (2026-12-26)
- Scope: Backend PR #6 workflow removal and preservation/review of the Gravity-generated integration branch.
- Workflow deletion: CONFIRMED at commit `51e29a9521d11f2718cbe4610a00d6f99da2d739`; file fetch returned 404 and compare shows the workflow path removed.
- Test execution: NOT RUN in this task. No behavioral test PASS is claimed.
- GitHub Actions: PROHIBITED; no workflow was run, retried, or inspected.
- Gravity branch `integration/reconcile-pr1-pr2-pr3-2026-12-26`: branch comparison shows 8 commits ahead of master and 20 changed paths; its work includes production-path tests. This is branch inventory evidence only, not proof that tests pass.
- PR #6 branch after deletion: 5 commits ahead of master. Its branch remains open for review; no merge performed.
- Follow-up tests required: Atomic Webhook duplicate claim/concurrency and crash-reclaim; conversation reply enqueue/delivery; scheduled/Queue Dispatcher trigger; UNKNOWN/lost-response; META_4 retry classification; cipher/AAD/key rotation/plaintext-leak checks; backup/restore; Android Room migrations and real backup/restore.
- Each future test must be recorded against the exact tested commit SHA, environment, command, complete output, exit code, and result classification.


## AUD-GRV-001 — Gravity production-path review (2026-12-26)
- Component: NC-BACKEND.
- Branch: `integration/reconcile-pr1-pr2-pr3-2026-12-26`.
- Test status: NOT RUN in this audit.
- Inspected test assets: `orders_production_paths.test.js`, `outbound_production_paths.test.js`, `webhook_idempotency_integration.test.js`, and `helpers/d1_sqlite_harness.js`.
- Code-review observation: the test harness uses a single in-memory SQLite connection and `BEGIN IMMEDIATE` for batch; its Promise.all test is not proof of concurrent requests against Cloudflare D1.
- CI observation: `.circleci/config.yml` defines a manual pipeline parameter defaulting to false; no CircleCI workflow was run and no result is claimed.
- Required future evidence: exact branch SHA; command; runtime/toolchain; timestamp; exit code; full output; separate results for Node tests, Python concurrency, queue, retry, operations, and any D1 integration tests.
- Classification: test files present; execution NOT RUN; D1 production concurrency BLOCKED / NOT PROVEN.

## AUD-GRV-002 — Cross-branch schema-v4 reconciliation gate
- Component: NC-BACKEND / DB.
- Test status: BLOCKED — no test run; migration histories not reconciled.
- Evidence: Gravity and PR #6 use different migration files numbered 0004 and both claim schema version 4.
- Required test batch: apply the final forward-only migration sequence to a fresh database and to a copy of every supported prior schema; verify all columns/indexes, no inventory/card loss, idempotent rerun behavior where supported, and restore from backup.


## AUD-PR6-003 — Webhook and outbound consistency review (2026-12-26)
- Component: NC-BACKEND / DB / WhatsApp API.
- Test status: NOT RUN — static source review only.
- Findings requiring tests: concurrent duplicate Webhook event with existing RECEIVED/PROCESSING state must result in exactly one active processor; worker crash/recovery must not replay partial side effects; accepted-but-response-lost send must be quarantined and never automatically resent; message result update must not occur when matching CLAIMED attempt is missing/mismatched.
- Required exact-SHA test cases: event claim concurrency + crash checkpoints; provider 408/5xx/network ambiguous outcome; explicit 429 retry policy; attempt/message atomicity with deleted and mismatched attempt rows.
- Classification: P0 blockers confirmed by code review; execution NOT RUN; no PASS claimed.



## AUD-OUT-005 — Schema v5 and outbound retry policy regression tests
- Component: NC-BACKEND / Outbound / DB.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Head SHA: `11dfc70427c5990b143363a8c91d5aa4e5fcb41e`.
- Added coverage:
  1. schema metadata version 5, default max_attempts=5, null schedule/dead-letter fields, preservation of v4 uncertainty/retryable defaults, and retry index.
  2. explicit retryable META_4 rejection records 30-second first backoff and cannot be claimed before next_attempt_at.
  3. permanent HTTP_401 rejection is dead-lettered and cannot be claimed again.
  4. retryable failure at max_attempts is dead-lettered and not scheduled again.
  5. existing tests continue to cover UNKNOWN quarantine, expired lease quarantine, and matching-attempt guards.
- Execution status: NOT RUN. Test files exist; no PASS is claimed.
- Required command batch: from `backend/`, `npm test`, `npm run check`, `npm run test:retry`, `npm run test:concurrency`, `npm run test:queue`, `npm run test:operations`; record each exit code/output and exact SHA. The SQLite single-connection harness is regression evidence only, not proof of D1 production concurrency.



## AUD-WH-003 — Batched Webhook event normalization and idempotent replay
- Component: NC-BACKEND / WhatsApp API.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Head SHA: `b0c07e56d26d3fef95b063098c9e72c92bfd51d9`.
- Added tests:
  1. two independent messages in one Meta webhook batch each create one event/customer/session/audit record;
  2. same provider message ID redelivered in a differently composed batch is recognized as duplicate using the individual message hash, while a second new message is processed.
- Existing Webhook tests also cover concurrent duplicate delivery, payload conflict, FAILED/RECEIVED quarantine, processed duplicate, invalid signature and valid signature.
- Execution status: NOT RUN. No PASS is claimed.
- Required exact-SHA command: `cd backend && npm test`; additionally run `npm run check`. Test harness uses one SQLite connection and is not proof of production D1 concurrency.



## AUD-OPS-004 — Dead-letter and retry schedule operations visibility
- Component: NC-BACKEND / Operations / DB.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Head SHA: `84bfcd473ebf18152f7e1d29be8c14b2da90ae1a`.
- Added dashboard/API fields: dead-letter count, max attempts, next attempt time, dead-letter timestamp, and dead-letter-only filter.
- Updated Python operations regression harness to apply migrations 0001–0005 and assert dead-letter metrics.
- Execution status: NOT RUN. No PASS is claimed.
- Required exact-SHA command: `cd backend && npm run test:operations`; also run `npm test` and `npm run check`.



## AUD-SEC-006 — Card-bound AES-GCM and delivery composer tests
- Component: NC-BACKEND / Security.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Head SHA: `2c29cab78158408ed8a84b79e8de417a5bd54193`.
- Added tests: AES-GCM round trip with mandatory card ID AAD; wrong-card substitution rejection; missing card ID rejection; key rotation using key ring; malformed ciphertext and invalid key length; customer composer passes card ID; admin notification composer passes card ID; customer composer refuses missing card ID before calling decryptor.
- Execution status: NOT RUN. No PASS is claimed.
- Required exact-SHA commands: `cd backend && npm test` and `npm run check`. Before production, separately test a protected backup/restore and legacy ciphertext inventory/migration; do not use real card data in unapproved environments.
## AUD-WH-004 — Atomic conversation reply and fenced recovery regression set
- Component: NC-BACKEND / Webhook / DB / QA.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Latest checkpoint SHA: `91acf555586811e5f3e876147e3f28ee70bb8516`.
- Added/extended cases in `webhook_idempotency_integration.test.js`:
  - Conversation event commits one session transition and one CUSTOMER_TEXT outbox row with its reply body/source_event_id.
  - Duplicate delivery does not enqueue a second reply.
  - Expired PROCESSING event with a valid fencing token can be reclaimed and completed once.
  - Legacy PROCESSING event without lease/token remains quarantined and produces no side effects.
- Added/extended case in `orders_production_paths.test.js`: confirmOrder increments session revision and clears last_event_id while setting COMPLETED.
- Classification: TESTS WRITTEN; NOT RUN / BLOCKED.
- Required exact-SHA commands from `backend/`: `npm run check`, `node --test test/webhook_idempotency_integration.test.js`, `node --test test/orders_production_paths.test.js`, `npm test`, `npm run test:concurrency`, `npm run test:queue`, `npm run test:retry`, `npm run test:operations`.
- Preserve full output, exit code, runtime versions, and exact SHA. SQLite harness is regression-only and does not prove production D1 concurrency. No GitHub Actions.

## AUD-WH-005 — Database completion guard and migration v6 smoke check
- Component: NC-BACKEND / DB.
- Migration: `0006_atomic_conversation_outbox.sql`.
- Scope: new event lease/fence fields, session revision/last_event_id, outbound body/source_event_id uniqueness, and trigger requiring session + reply outbox before a conversation event becomes PROCESSED.
- Limited verification: isolated Python SQLite DDL smoke check confirmed the migration statements and trigger creation; an incomplete conversation completion was rejected with `conversation_commit_marker_missing`.
- Classification: LIMITED ISOLATED SQL CHECK ONLY; full migration chain, Node tests, D1 integration, and exact-SHA project suite NOT RUN. Do not mark the feature PASS.


## AUD-WH-006 — Stale worker fencing
- Component: NC-BACKEND / Webhook / DB.
- Test: `webhook_idempotency_integration.test.js::stale Webhook worker token cannot commit any conversation side effects`.
- Expected: a worker presenting an obsolete processing token creates no customer, session, reply, or audit side effects.
- Classification: TEST WRITTEN; NOT RUN.

## AUD-OUT-006 — Conversation reply body projection
- Component: NC-BACKEND / Outbound.
- Test: `outbound_dispatcher.test.js::builds provider input without storing card credentials` extended to assert that a queued message body can be used when no composed card content is supplied.
- Classification: TEST WRITTEN; NOT RUN.
## AUD-WH-007 — Customer issuance path source audit
- Component: NC-BACKEND / Orders / Inventory / WhatsApp.
- Reviewed: `conversation_transaction.js`, `conversation.js`, `orders.js`, `card_cipher.js`, `card_delivery.js`, `outbound_dispatcher.js`, migration v3 and v6, and recursive branch file tree.
- Findings: no customer WhatsApp call into reserve/confirm; no production card encryption-on-ingest path; no complete image-content configuration; no admin recipient contract.
- Classification: SOURCE REVIEW ONLY; no executable tests run.
- Required test batch after implementation: duplicate CONFIRM event; same customer concurrent confirmations; two customers competing for final card; idempotency-key collision/conflict; rollback after each transaction statement; selected-card ciphertext invalid/wrong-card AAD; duplicate order confirmation; text/image/admin queue uniqueness; delivery failure and unknown outcome without second issue.


## AUD-SYNC-001 — Android to D1 inventory synchronization readiness
- Components: NC-ANDROID / NC-BACKEND / DB / Security.
- Classification: SOURCE REVIEW ONLY; implementation and tests NOT STARTED.
- Confirmed source gaps: no immutable global card/category ID; Android Room destructive migration fallback; no INTERNET permission; backup restore remaps IDs; Backend has no production inventory ingestion/encryption endpoint.
- Required test pack (not yet implemented): (1) Room v1→new schema migration preserves all cards/categories/statuses; (2) backup/restore preserves UUID identity and remains backward compatible; (3) same sync batch replay inserts no duplicates; (4) interrupted upload resumes without loss; (5) stale revision conflict never overwrites newer server state; (6) category tombstone cannot orphan or erase stock; (7) ciphertext decrypts only with matching card UUID AAD; (8) invalid ciphertext/duplicate identity is rejected without partial batch acceptance; (9) Android local operations continue Offline; (10) Android local issue vs central WhatsApp reservation cannot allocate one card twice.
- Execution status: NOT RUN; no tests added or executed in this checkpoint. No PASS claimed. Required exact-SHA evidence and separate Android/Backend results.


## AUD-SYNC-002 — Offline local dispense vs central WhatsApp reservation
- Components: NC-ANDROID / NC-BACKEND / Inventory / Concurrency.
- Classification: DESIGN BLOCKER identified by source review; no executable test yet.
- Source evidence: Android DAO implements local `dispenseNextCard(s)`, undo and restore-to-AVAILABLE operations; Backend D1 independently reserves cards. While Android is disconnected, a local dispense is invisible to D1.
- Required after owner approves exclusive ownership/allocation: (1) CENTRAL_WHATSAPP card cannot be locally dispensed or restored to local AVAILABLE; (2) LOCAL_ANDROID card is rejected by central reservation; (3) offline local issue remains functional for LOCAL_ANDROID cards; (4) concurrent/replayed central reservations issue once; (5) stale sync cannot change CENTRAL_WHATSAPP card back to AVAILABLE; (6) migration/backup preserves ownership and UUID; (7) reconnect uploads local issue without overwriting central state.
- Execution: NOT RUN; contract and owner policy unresolved.


## AUD-PAY-001 — Customer delivery archive, payment ledger and 72-hour reminder (planned)
- Components: NC-ANDROID / NC-BACKEND / Payments / WhatsApp / Sync / QA.
- Requirement source: owner-approved feature specification `FEATURE_SPECS/CUSTOMER_DELIVERY_PAYMENT_ARCHIVE_AND_REMINDERS.md`; DEC-0008 establishes WhatsApp-only customer fulfillment.
- Planned acceptance coverage: unique delivery record per WhatsApp issuance; payment ledger with full/partial payments and audit; correct outstanding balance; weekly unpaid/overdue filters; 72-hour due calculation from confirmed delivery time; no reminder after paid/waived/disputed; reminder idempotency; DELIVERY_UNKNOWN quarantine; offline pending payment sync does not cause false reminder; stale payment state holds reminder for manual review.
- Lifecycle: PLANNED — test cases not implemented and NOT RUN. No PASS claimed.


## AUD-BACKUP-001 — Backup export snapshot consistency
- Component: NC-ANDROID / DB.
- Source: `CardsDao.getBackupSnapshot()` annotated with Room `@Transaction`.
- Expected: category/card export is one consistent database snapshot under concurrent local changes.
- Classification: SOURCE REVIEW ONLY; transactional annotation confirmed, concurrency behavior NOT RUN.

## AUD-BACKUP-002 — Encrypted backup round-trip and envelope integrity
- Component: NC-ANDROID / Security.
- Existing source tests: `BackupCryptoRobolectricTest` covers round-trip, wrong passphrase, ciphertext tampering, short passphrase, and legacy plaintext detection.
- Classification: TESTS WRITTEN; NOT RUN on current PR #2 SHA. No PASS.

## AUD-BACKUP-003 — Backup replay idempotency
- Component: NC-ANDROID / DB / Sync.
- Expected: restoring the same encrypted backup twice does not create duplicate categories/cards or change issued/trash states.
- Current source assessment: expected to fail because category IDs are regenerated and card uniqueness is scoped to the new category ID.
- Classification: DEFECT CONFIRMED BY SOURCE LOGIC; executable regression test NOT YET ADDED/RUN.

## AUD-BACKUP-004 — Re-export unchanged inventory and cross-device restore
- Component: NC-ANDROID / DB / Sync.
- Expected: exporting unchanged inventory more than once and restoring across a fresh install preserves immutable record identity and does not duplicate stock.
- Required after UUID migration and versioned backup format.
- Classification: NOT IMPLEMENTED; NOT RUN.

## AUD-BACKUP-005 — Malformed backup atomic rejection
- Component: NC-ANDROID / DB / QA.
- Cases: missing/empty card name or password; unknown status; invalid issuedAt/status combination; duplicate source category ID; missing category reference; wrong JSON types; truncated payload.
- Expected: reject the whole backup before commit with a clear error; database remains byte-for-byte/logically unchanged.
- Current source finding: missing/empty name or password rows are silently skipped; unknown status strings are accepted.
- Classification: DEFECT CONFIRMED BY SOURCE REVIEW; end-to-end tests NOT RUN.

## AUD-BACKUP-006 — Legacy v2 plaintext import compatibility
- Component: NC-ANDROID / Backup & Restore / Security.
- Expected: v2 plaintext import remains possible only after explicit warning acceptance; no silent fallback from malformed encrypted envelope to plaintext; all valid records and states preserved.
- Classification: CODE PATH REVIEWED; compatibility fixtures and runtime test NOT RUN.

## AUD-BACKUP-007 — Room migration and data preservation
- Component: NC-ANDROID / DB.
- Expected: upgrade the existing Room v1 database to UUID-enabled schema using a forward migration; preserve every category/card, status, issuedAt, and foreign-key relationship.
- Classification: REQUIRED; migration not implemented; NOT RUN.

## AUD-BACKUP-008 — Restore failure leaves database unchanged
- Component: NC-ANDROID / DB.
- Existing source test covers rollback when a card references a missing imported category at DAO level.
- Gap: no BackupManager end-to-end test proves malformed JSON, wrong passphrase, tampered ciphertext, and all validation errors leave the real database unchanged.
- Classification: PARTIAL TEST COVERAGE; NOT RUN.

## AUD-BACKUP-009 — Export/share and restore UI lifecycle
- Component: NC-ANDROID / UX / Security.
- Expected: export produces a portable encrypted document; restore input is cleared on cancel/success/failure; passphrase is not retained in UI state after cancellation.
- Current source finding: export is shared as text/plain; restore cancel button does not clear restore text/passphrase state.
- Classification: SOURCE REVIEW ONLY; no UI test executed.


## AUD-IMPORT-001 — Replace-mode inventory import atomicity and invalid-row handling
- Component: NC-ANDROID / DB / Inventory Import / QA.
- Source: `CardsRepository.importCardsBatch()`, `CardTextParser`, HomeScreen and CategoriesViewModel.
- Expected: when replace mode is selected, deletion of old AVAILABLE cards and insertion of all accepted replacement cards commit as one Room transaction; any failure rolls back to the original inventory.
- Expected: if the source contains invalid rows, the UI must show the count/details before destructive confirmation and must not silently replace the stock with only the valid subset.
- Current source finding: delete and per-card insert operations are not wrapped in one transaction; callers pass only valid parsed cards while retaining invalid-line diagnostics for a later report.
- Classification: SOURCE REVIEW ONLY; rollback/fault-injection tests NOT IMPLEMENTED and NOT RUN.


### Limited isolated SQLite reproduction — VER-0013 (2026-12-26)
- Scope: reproduced the SQL semantics of the current Room schema and DAO operations in an isolated in-memory SQLite database; this did not execute Android, Room, Kotlin, or the repository test suite.
- Backup replay scenario: two restore passes each inserted a category with a generated local ID and a card with the same username. Observed final counts: 2 categories / 2 cards. This demonstrates why the existing per-category unique index does not prevent replay duplicates when category IDs are regenerated.
- Replace-import failure scenario: deleted AVAILABLE cards, inserted one replacement row, then injected a failure before remaining rows. Because the modeled sequence had no encompassing transaction, the deletion and first insert remained committed. This demonstrates the partial-write risk in the DAO call sequence.
- Classification: LIMITED ISOLATED SQL SEMANTIC REPRODUCTION; NOT an Android/Room test, NOT a build, NOT a PASS for the application.
- Required next evidence: implement regression tests against the real Room in-memory database and run them on the exact implementation SHA.


## AUD-BACKUP-010 — Room v1→v2 UUID migration
- Expected: preserve all existing categories/cards, Long IDs, foreign keys, statuses, issuedAt, and timestamps; assign one unique valid UUID per row; migration rollback leaves v1 DB intact on injected failure.
- Status: SOURCE IMPLEMENTED; TESTS WRITTEN / NOT RUN; generated schema JSON pending.

## AUD-BACKUP-011 — Backup payload v3 UUID round-trip and replay
- Expected: export/import retains category/card stable UUIDs; importing the same v3 payload twice is idempotent; no local row is deleted or downgraded.
- Status: SOURCE IMPLEMENTED; TEST WRITTEN / NOT RUN.

## AUD-BACKUP-012 — Restore conflict rejection
- Cases: same UUID with altered fields; different UUID with existing (categoryId, name NOCASE) conflict; duplicate UUID inside payload.
- Expected: reject entire import and leave DB unchanged.
- Status: SOURCE IMPLEMENTED; CONFLICT TESTS WRITTEN / NOT RUN.

## AUD-BACKUP-013 — Strict whole-payload validation
- Cases: missing fields, wrong JSON types, malformed UUID, invalid status, blank credentials, duplicate source IDs, dangling category UUID, oversize payload/count.
- Expected: reject before DB writes; no silent row skipping.
- Status: SOURCE IMPLEMENTED; NEGATIVE TEST MATRIX PARTIAL / NOT RUN.

## AUD-BACKUP-014 — Legacy v2 import receipt and compatibility
- Expected: valid v2 imports after explicit plaintext warning; exact decrypted payload replay rejected by SHA-256 receipt in same transaction; malformed v2 rejected atomically.
- Limitation: distinct v2 exports cannot be safely correlated because no immutable identity exists.
- Status: SOURCE IMPLEMENTED; LEGACY RECEIPT TESTS WRITTEN / NOT RUN.

## AUD-IMPORT-002 — Replace-mode atomicity and invalid-row gate
- Expected: prevalidate full source; default reject-all when invalid rows exist; delete AVAILABLE + insert accepted rows in one transaction; injected failure restores prior AVAILABLE stock; ISSUED/TRASH unchanged.
- Status: SOURCE IMPLEMENTED; IMPORT TESTS WRITTEN / NOT RUN.


### AUD-BACKUP-010 — Room v1→v2 UUID migration — implementation checkpoint
- Source implementation added on Android branch android/room-v2-backup-v3, final recorded SHA 3119a1290a128d972207c4c2b8f109a7ed78dd17.
- Added a Robolectric migration fixture test preserving legacy row IDs/data and checking canonical UUID assignment; fresh entity UUID uniqueness is also covered.
- Limited Python/SQLite reproduction: migration SQL preserved sample rows and PRAGMA foreign_key_check returned no violations.
- Classification: TEST SOURCE WRITTEN / NOT RUN. The SQLite reproduction is NOT a Room/Android PASS. Android build, Robolectric, rollback/fault-injection, and generated schema artifact remain pending.
- Schema export is configured through KSP; schema JSON must be generated by a real build and reviewed/committed only after generation. Do not create schema JSON manually.


### Implementation status update — exact Android head 4873381f152e2f83cde728b93ab7458c2676d7b2
- AUD-BACKUP-010: migration source implemented; tests cover v1 row/ID preservation, UUID generation, and injected migration rollback. Status: WRITTEN / NOT RUN. Limited Python/SQLite SQL reproduction only; not Room PASS.
- AUD-BACKUP-011: v3 export omits local IDs; v3 restore replay/idempotency test source added. Status: WRITTEN / NOT RUN.
- AUD-BACKUP-012: test sources cover same UUID with altered card content and different UUID with existing category/name NOCASE conflict; status WRITTEN / NOT RUN. Duplicate UUID fixture and broader category-conflict matrix remain pending.
- AUD-BACKUP-013: strict validation implemented for required fields/types, canonical UUIDs, status, blank credentials, duplicate IDs/usernames, dangling category references, timestamps, and size/count bounds. Current test source directly covers invalid status; full negative-case matrix remains PARTIAL / NOT RUN.
- AUD-BACKUP-014: legacy v2 exact payload SHA-256 receipt test source added; status WRITTEN / NOT RUN. Different v2 exports cannot be correlated safely.
- AUD-IMPORT-002: atomic delete+insert DAO transaction, invalid-row reject-all gate for replace mode, rollback trigger test, and non-replace append behavior test source added; status WRITTEN / NOT RUN.
- DEC-0008 UI source review: local Home dispense/multi-dispense and History WhatsApp/copy actions removed/guarded; administrative history/undo/delete and stock export retained. No Compose UI test executed.
- Restore UI state cleanup source changed; no UI lifecycle test executed.
- Build, Robolectric, Android instrumentation, generated schema export: NOT RUN / PENDING.


### Additional test-source coverage — Android head 6e0e9e485b4e165d4d909ae97b8dae956a8bc8c3
- AUD-BACKUP-010: added category stableId unique-index test; migration fixture and injected rollback remain WRITTEN / NOT RUN.
- AUD-BACKUP-012: added dangling categoryStableId rejection and legacy v2 import failure rollback asserting category rows and receipt are both rolled back. Existing same-UUID changed-content and different-UUID NOCASE conflict tests remain NOT RUN.
- AUD-BACKUP-013: test source now directly covers invalid status and dangling category reference; duplicate source UUID, malformed UUID, wrong types, blank credentials, oversize/count boundaries remain not fully covered. PARTIAL / NOT RUN.
- AUD-BACKUP-014: legacy exact replay and injected import failure/receipt rollback test sources added. NOT RUN.
- AUD-IMPORT-002: added empty-source replace guard/test; fixed CategoriesScreen file picker to route through TextFiles and the same import parser/repository. Atomic trigger rollback, invalid-row rejection, empty-source guard, and non-replace append tests are all WRITTEN / NOT RUN.
- No Android build, Room schema generation, Robolectric or UI test was executed.


### Local verification runner — 2026-12-26
- Added scripts/verify-room-v2-backup-v3.ps1. It records branch/HEAD SHA, checks clean worktree, runs testDebugUnitTest and assembleDebug, captures logs and summary, and copies generated app/schemas JSON into the local evidence folder.
- Script itself NOT RUN / NOT PowerShell-validated here. No test/build result exists yet. Run only on the exact branch checkout and report the SHA printed in SUMMARY.txt.
- Local output directory test-results/ is gitignored; generated Room schema in app/schemas is not ignored and must be reviewed before committing.


### Google Drive / SAF file backup tests — latest Android head b25841766ae917a8840995db3d8c672df879ab6e
- AUD-BACKUP-015: BackupDocumentIO UTF-8 encrypted-document read/write exact roundtrip — WRITTEN / NOT RUN.
- AUD-BACKUP-016: reject file larger than 14 MiB before restore parser — WRITTEN / NOT RUN.
- AUD-BACKUP-017: reject empty document on save — WRITTEN / NOT RUN.
- AUD-BACKUP-018: Android SAF CreateDocument/OpenDocument integration and provider interaction — SOURCE IMPLEMENTED; instrumentation/real-device test NOT WRITTEN / NOT RUN. Must test with Google Drive account/provider on physical device.
- Existing tests/build remain NOT RUN. No claim of Drive operation success until real-device save then restore roundtrip is observed.


## PLAN-001..PLAN-015 — Al-Bahr Al-Mabni random plan selection
- Scope: validate canonical plans `5 GB` / `10 GB`, strict category+plan isolation, unbiased CSPRNG bounded sampling, no FIFO/Math.random, conditional atomic claim, bounded collision retry, idempotency plan mismatch, concurrent single-card claim, out-of-stock isolation, duplicate Webhook/CONFIRM safety, ambiguous outbound quarantine, order/audit plan lineage, Android offline non-dispensing, and backup/restore plan retention.
- Expected: a card is eligible only when category, canonical plan, and AVAILABLE status all match; exactly one concurrent claimant can reserve a card; retries never silently fall back to the other plan.
- Test IDs and full matrix: `FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md`.
- Status: SPECIFICATION ONLY / NOT IMPLEMENTED / NOT RUN. No PASS claims.
- Execution gate: Android backup/restore exact-SHA build/tests/schema/Drive device roundtrip must close before feature source implementation; backend also remains blocked by inventory sync and issuance prerequisites.
- Evidence protocol: record exact commit SHA, command, environment, logs/artifacts, and classify PASS/FAIL/BLOCKED. GitHub Actions prohibited; CircleCI not authorized by default.


## TEST-GOV-0001 — Unified test-system implementation status audit (2026-12-26)
- Scope: verify the owner-approved no-overlap layered testing governance against the live canonical register and feature acceptance matrix.
- Source of truth: `GOVERNANCE/PROTOCOL.md` sections “معيار حوكمة الاختبارات الطبقي” and “حزم التشغيل”; this file remains the single canonical NetCards++ test register.
- Confirmed: layered architecture and anti-duplication rules are APPROVED. Each test must have one stable unique Test ID, one clear responsibility, a source of truth, component/layer, requirement/risk link, owner, dependencies, trigger, command, expected result, lifecycle state, and separately recorded execution evidence.
- Confirmed: execution packs (QUICK/ANDROID/BACKEND/DATABASE/CONTRACT/CRITICAL/RELEASE) are selectors only. They must reference canonical Test IDs and must never copy test definitions or create parallel results.
- Important distinction: PLAN-001..PLAN-015 in the Al-Bahr feature specification are acceptance requirement IDs, NOT test IDs. They must be covered by mapping to existing canonical test IDs where possible; create a new Test ID only for a proven uncovered responsibility after source inventory. Do not create one test per PLAN item automatically.
- Current implementation gap: the governance rules are approved, but the test-system implementation is still PROPOSED / NOT IMPLEMENTED. A complete current inventory, duplicate/overlap classification, orphan test classification, pack manifests, and runner wiring have not yet been demonstrated. Do not describe the unified system as fully implemented.
- No tests were executed in this audit. No source code changed. No GitHub Actions, CircleCI, deployment, merge, or real WhatsApp send.
- Next action on the computer: execute the existing Android exact-SHA verification script only after confirming clean worktree and branch/head; collect the generated summary/logs/schema. Do not run backend or broad project tests as part of the Android batch. Backend inventory and its own pack remain separate and blocked until the Android gate and roadmap prerequisites are addressed.
- Lifecycle/execution: governance audit recorded; execution result for all application tests remains NOT RUN / BLOCKED until exact-SHA evidence is attached.


## VER-TEST-GOV-0002 — Live source inventory and overlap classification (2026-12-26)

### Audit scope and immutable source checkpoints
- Android repository: `ashrafmageed-lab/NetCards`, PR #3 head `b25841766ae917a8840995db3d8c672df879ab6e`, branch `android/room-v2-backup-v3`.
- Backend repository: `ashrafmageed-lab/netcards-whatsapp-automation`, PR #7 head `91acf555586811e5f3e876147e3f28ee70bb8516`, branch `feat/backend-reconcile-gravity-2026-12-26`.
- Governance repository: `ashrafmageed-lab/Project-Governance-Hub`, PR #3 head before this audit update `83947c4e7040d7ee5bb1ec75ee78c6b437a9910b`, branch `governance/central-engineering-management-2026-12-26`.
- Method: recursive Git tree inspection at the exact application PR heads, then reading every discovered Android test file, every Backend JS/Python test file, the Backend package scripts, the Android Gradle test configuration and the local PowerShell verification script. This is source inventory, not execution evidence.

### Android source inventory — NC-ANDROID
- Found 11 files under `app/src/test`, containing 48 JUnit test methods, plus one `app/src/androidTest` file containing one instrumentation smoke test. Total: 12 files / 49 test methods.
- File inventory:
  - `ExampleRobolectricTest.kt`: 1.
  - `ExampleUnitTest.kt`: 1.
  - `BackupCryptoRobolectricTest.kt`: 5.
  - `BackupDocumentIOTest.kt`: 4.
  - `BackupManagerRobolectricTest.kt`: 9.
  - `CardsDaoRobolectricTest.kt`: 8.
  - `CardsDatabaseMigrationRobolectricTest.kt`: 3.
  - `CardsRepositoryImportRobolectricTest.kt`: 4.
  - `SettingsRepositoryRobolectricTest.kt`: 4.
  - `CardTextParserTest.kt`: 7.
  - `MessageTemplateTest.kt`: 2.
  - `app/src/androidTest/.../ExampleInstrumentedTest.kt`: 1.
- Existing granular registry mapping is present for `NC-AND-UNIT-001..009` (parser/template) and `NC-AND-SMOKE-001..003` (example smoke tests). `NC-AND-DB-001..006` map to the earlier DAO behaviors. New migration, backup v3, import, PIN and document-I/O methods are partly represented by `AUD-BACKUP-010..018` and `AUD-IMPORT-002`, but a complete method-to-canonical-Test-ID map has not yet been produced.
- Scope conflict requiring review: `CardsDaoRobolectricTest.atomicDispense_marksCardAsIssuedAndSetsTimestamp` and `undoDispense_restoresCardToAvailable` still test local dispense/undo at DAO level, while owner decision DEC-0008 assigns customer fulfillment exclusively to WhatsApp and Android to inventory administration. Do not delete these tests; first establish whether the DAO behavior is still an allowed internal/admin operation or an obsolete customer-dispense path.
- Current tree has no root `gradlew` or `gradlew.bat`. The existing `scripts/verify-room-v2-backup-v3.ps1` explicitly requires `.\gradlew.bat` and exits before invoking Gradle if it is absent. Therefore the script is not runnable on a clean checkout of this exact tree as written. The repository has Gradle configuration/wrapper metadata, but not the wrapper launcher scripts in the tree. A runner correction or approved wrapper addition is required before tomorrow's scripted batch. No correction was made in this audit.
- Instrumentation coverage is only the example package-name check. No Android SAF/Google Drive device test exists; `AUD-BACKUP-018` remains not written/not run for physical-device provider interaction.

### Backend source inventory — NC-BACKEND
- Found 15 Node `*.test.js` files containing 92 `node:test` test declarations:
  - `card_cipher.test.js`: 4.
  - `card_delivery.test.js`: 8.
  - `conversation.test.js`: 4.
  - `delivery_status.test.js`: 5.
  - `operations.test.js`: 3.
  - `orders.test.js`: 4.
  - `orders_production_paths.test.js`: 2.
  - `outbound.test.js`: 3.
  - `outbound_dispatcher.test.js`: 8.
  - `outbound_production_paths.test.js`: 9.
  - `runtime_config.test.js`: 7.
  - `webhook.test.js`: 7.
  - `webhook_idempotency_integration.test.js`: 12.
  - `whatsapp_cloud_api.test.js`: 10.
  - `whatsapp_delivery_policy.test.js`: 6.
- Also found four standalone Python SQLite/assertion scripts: `reservation_concurrency.py`, `outbound_queue.py`, `outbound_retry_failures.py`, and `operations_dashboard.py`. They are not pytest/unittest test cases; each runs top-level database scenarios and assertions. `helpers/d1_sqlite_harness.js` is a shared test harness, not a test file.
- Actual package commands at this SHA:
  - `npm test` runs `node --test test/*.test.js` (the 15 JS files); it does NOT run the Python scripts.
  - `npm run check` performs `node --check` on the listed production source modules.
  - `npm run test:concurrency`, `npm run test:queue`, `npm run test:retry`, and `npm run test:operations` run the four Python scripts separately.
- Existing canonical Backend IDs include `NC-BE-ORDER-001..002`, `NC-BE-OUTBOUND-001..003`, `NC-BE-DISPATCH-001`, and `NC-BE-WEBHOOK-001..005`. Other audit entries (`AUD-OUT-005`, `AUD-WH-003..007`, `AUD-OPS-004`, `AUD-SEC-006`) describe groups of source tests/requirements. A complete one-method/one-responsibility map is not yet established.
- Confirmed registry mismatch: `NC-BE-WEBHOOK-002` currently describes a concurrent FAILED-event retry claim test, but no matching test declaration exists in the 12 methods of the current `webhook_idempotency_integration.test.js` at the audited SHA. Treat as MAPPING_MISMATCH / needs source-history review; do not silently create a replacement test or retire the ID.
- SQLite harness limitation: production-path JS tests call application functions through a local SQLite D1-compatible harness, not Cloudflare D1 itself. Existing records already state this does not prove production D1 multi-process concurrency or Worker scheduling.

### Overlap, staleness and layer classification
- OVERLAP_CANDIDATE: `outbound_retry_failures.py` covers retryable explicit failure, permanent failure, UNKNOWN quarantine and expired-lease quarantine, which overlap with cases in `outbound_production_paths.test.js`. The Python script applies migrations 0001–0005 and reproduces SQL directly; the JS tests call production functions through the current D1-compatible harness and include migration v6. Do not delete the Python script yet; first map any unique assertions and decide whether it is a historical SQL reproduction or should be retired in favor of production-path coverage.
- COMPLEMENTARY / NOT EQUIVALENT: `outbound_queue.py` exercises an eight-thread direct-SQL claim race; the JS production-path tests cover application functions and lease/result invariants but do not replace that exact concurrent-thread scenario. Keep it distinct until a concurrency test exercises the production functions under an appropriate harness.
- COMPLEMENTARY BUT NOT PRODUCTION-PATH: `reservation_concurrency.py` exercises eight-thread reserve/confirm SQL races, but writes SQL directly rather than calling `reserveCard`/`confirmOrder`; it applies only migrations 0001–0002. It is useful as a DB-level reproduction, not proof that current production functions are concurrency-safe.
- `operations_dashboard.py` checks aggregate SQL metrics; `operations.test.js` checks API input bounds/filters/dashboard shell. These are different responsibilities, not a confirmed duplicate.
- Python schema freshness differs: `reservation_concurrency.py` applies migrations 0001–0002; `outbound_retry_failures.py` and `operations_dashboard.py` apply 0001–0005; `outbound_queue.py` applies 0001–0006. These scripts do not all test the same schema head. Their intended historical/current scope must be recorded before putting them in a common pack.
- Historical Android records `AUD-BACKUP-003`, `AUD-BACKUP-007`, and `AUD-IMPORT-001` describe defects that later implementation records address. Preserve the history, but reconcile their current lifecycle/status against `AUD-BACKUP-010..014` and `AUD-IMPORT-002`; do not leave historical defect statements looking like current source status.
- The broad `TEST-0001..0005` entries are suite/acceptance umbrellas, while `NC-AND-*`, `NC-BE-*`, and `AUD-*` identifiers coexist. The register has not yet explicitly defined which are canonical Test IDs versus requirement/risk/audit IDs versus pack selectors. Resolve this namespace and mapping before wiring packs.
- The Python retry script is the only confirmed overlap candidate in this pass. Other apparent overlap is either different test layers or not yet proven equivalent. No test was deleted, disabled, renamed or run.

### Implementation status and next gate
- Source-tree inventory at the three exact SHAs: COMPLETE for discovered test files and declared package commands.
- Mapping every source test to one canonical Test ID and one responsibility: IN PROGRESS.
- Duplicate/overlap adjudication and historical lifecycle reconciliation: IN PROGRESS; only candidates above are recorded, not retired.
- PACK-QUICK / ANDROID / BACKEND / DATABASE / CONTRACT / CRITICAL / RELEASE manifests and runner wiring: NOT IMPLEMENTED / NOT VERIFIED.
- Execution: NOT RUN. No build, test, CI, CircleCI, GitHub Actions, merge, deployment or WhatsApp send occurred in this audit.
- No application source or test source was changed. Continue by resolving the Windows Android runner precondition, then complete the canonical ID map and pack selectors without adding duplicate test definitions.


### Android verification runner correction — 2026-12-26
- Updated `scripts/verify-room-v2-backup-v3.ps1` on Android PR #3 branch. The runner now prefers the project Wrapper only when both `gradlew.bat` and `gradle-wrapper.jar` exist; otherwise it discovers an installed system Gradle.
- The project declares Gradle `9.3.1` in `gradle/wrapper/gradle-wrapper.properties`. The runner reads that requirement and refuses to run unless the selected Gradle version matches exactly. It records Gradle source/version and Java version in the evidence summary.
- The runner no longer fails solely because the Wrapper launcher is absent. It still fails safely with actionable instructions if neither a complete Wrapper nor a compatible system Gradle is available.
- Android source branch commit: `8182df783634e049c171349ffa327204997896ff`; updated script blob: `38798c92a1611bdb03914c0e01d8d3a0ab91cbca`.
- Status: SOURCE UPDATED / NOT EXECUTED / NOT POWERSHELL-VALIDATED. No Android tests, build, schema generation, or CI ran. This repairs the known launcher precondition only; it does not close the Android verification gate.


## VER-TEST-AND-0001 — Android source-test to canonical Test ID mapping (2026-12-26)

### Immutable source checkpoint
- Repository: \`ashrafmageed-lab/NetCards\`
- PR: #3, Draft/open/unmerged.
- Branch: \`android/room-v2-backup-v3\`
- Exact source commit: \`8182df783634e049c171349ffa327204997896ff\`
- Method: fetched and inspected all 11 \`app/src/test\` Kotlin files and the one \`app/src/androidTest\` file at this exact commit; extracted each \`@Test\` declaration and inspected the assertions/fixtures for responsibility mapping.
- Inventory reconciled: 48 JUnit test methods across 11 local test files, plus 1 instrumentation method = 49 methods total. This agrees with VER-TEST-GOV-0002.
- This is a source mapping exercise only. No test, build, Gradle task, emulator, or device run occurred.

### Canonical ID rules for this mapping
- Existing \`NC-AND-UNIT-001..009\`, \`NC-AND-DB-001..006\`, and \`NC-AND-SMOKE-001..003\` are retained and mapped to their existing source methods; no IDs were renamed.
- New canonical IDs below are assigned one per already-existing method. \`AUD-*\` values remain audit/requirement references, not canonical Test IDs. \`PLAN-001..015\` remain feature acceptance requirements, not Test IDs.
- Common card defaults for every row unless stated otherwise: Owner = Android Engineer + QA; Trigger = change to the named source behavior, Room schema, backup format, import flow, or security control; Lifecycle = ACTIVE (source exists and is mapped, not execution success); Execution = NOT RUN / BLOCKED pending the exact-SHA Windows batch; Evidence = source file and blob SHA listed below. Full batch command: \`powershell -ExecutionPolicy Bypass -File .\scripts\verify-room-v2-backup-v3.ps1\` from a clean checkout of the exact branch. No CI is authorized or used.

### Canonical method map — all 48 local JUnit methods + 1 instrumentation method

| Test ID | Layer | Existing test method | One responsibility / expected result | Requirement, risk or scope link | Source file (blob SHA) |
|---|---|---|---|---|---|
| NC-AND-UNIT-001 | Unit | \`CardTextParserTest.parse_validCommaSeparated\` | Parses comma-separated card rows and retains name/password/plan fields. | Card text import parser behavior | \`CardTextParserTest.kt\` — \`15f66e8326053c9cbd3255726dff5009958c6d16\` |
| NC-AND-UNIT-002 | Unit | \`CardTextParserTest.parse_detectsSemicolonAndTabDelimiters\` | Recognizes semicolon and tab delimiters and applies default plan when omitted. | Card text import parser behavior | same blob as above |
| NC-AND-UNIT-003 | Unit | \`CardTextParserTest.parse_stripsBomSuccessfully\` | Removes UTF-8 BOM prefix before parsing. | Card text import parser behavior | same blob as above |
| NC-AND-UNIT-004 | Unit | \`CardTextParserTest.parse_skipsHeaderAndComments\` | Skips header and comment lines without counting them as invalid cards. | Card text import parser behavior | same blob as above |
| NC-AND-UNIT-005 | Unit | \`CardTextParserTest.parse_skipsDuplicatesWithinSameFileCaseInsensitive\` | Detects case-insensitive duplicate usernames within one input file. | Import duplicate validation; AUD-IMPORT-002 related, not a complete substitute | same blob as above |
| NC-AND-UNIT-006 | Unit | \`CardTextParserTest.parse_recordsInvalidLinesWithReasons\` | Records malformed source rows with line number and reason. | AUD-IMPORT-002 related | same blob as above |
| NC-AND-UNIT-007 | Unit | \`CardTextParserTest.exportToText_formatsCorrectly\` | Serializes card records into the expected text export representation. | Administrative card export behavior | same blob as above |
| NC-AND-UNIT-008 | Unit | \`MessageTemplateTest.formatSingleCard_replacesVariables\` | Replaces category/name/password/plan placeholders in a single-card message. | Legacy message formatting; review scope against DEC-0008 before any future product use | \`MessageTemplateTest.kt\` — \`ab35ff4bebd84ce9749618917835576587a21e60\` |
| NC-AND-UNIT-009 | Unit | \`MessageTemplateTest.formatMultipleCards_numbersAndSeparatesCards\` | Formats a multi-card text with count, numbering, and separators. | Legacy message formatting; review scope against DEC-0008 before any future product use | same blob as above |
| NC-AND-DB-001 | Database/Component | \`CardsDaoRobolectricTest.uniqueConstraint_skipsDuplicateUsernameInSameCategoryCaseInsensitive\` | Enforces case-insensitive unique username per category while allowing another category. | Room unique index / inventory integrity | \`CardsDaoRobolectricTest.kt\` — \`fcf60497b1620555a24115d24f4f30eaccd17e19\` |
| NC-AND-DB-002 | Database/Component — scope review | \`CardsDaoRobolectricTest.atomicDispense_marksCardAsIssuedAndSetsTimestamp\` | DAO atomic status transition to ISSUED with timestamp. | DEC-0008 conflict review: do not interpret as authorization for Android customer fulfillment | same blob as above |
| NC-AND-DB-003 | Database/Component — scope review | \`CardsDaoRobolectricTest.undoDispense_restoresCardToAvailable\` | DAO undo transition from issued to available. | DEC-0008 conflict review: determine whether administrative correction remains allowed; preserve test meanwhile | same blob as above |
| NC-AND-DB-004 | Database/Component | \`CardsDaoRobolectricTest.cascadeDelete_deletesAllCardsInCategory\` | Confirms category deletion cascades to its child card rows. | Room FK/cascade integrity | same blob as above |
| NC-AND-DB-005 | Database/Component | \`CardsDaoRobolectricTest.softDelete_movesCardToTrashAndRestoresIt\` | Moves a card to trash and restores it without permanent deletion. | Android legacy inventory/trash preservation | same blob as above |
| NC-AND-DB-006 | Database/Component | \`CardsDaoRobolectricTest.emptyTrash_permanentlyDeletesOnlyTrashCards\` | Permanently deletes trash rows while retaining non-trash cards. | Android legacy inventory/trash preservation | same blob as above |
| NC-AND-DB-007 | Database/Transaction — legacy-path review | \`CardsDaoRobolectricTest.restoreBackupData_remapsCategoryIdsAndImportsCards\` | Exercises legacy DAO backup import with category-ID remapping. | Compare with current BackupManager v3 UUID restore; possible legacy-path overlap, not adjudicated | same blob as above |
| NC-AND-DB-008 | Database/Transaction — legacy-path review | \`CardsDaoRobolectricTest.restoreBackupData_rollsBackAllChangesWhenCategoryReferenceIsInvalid\` | Ensures legacy DAO restore rolls back when a card references a missing category. | Legacy DAO restore atomicity; compare with v3 BackupManager restore tests | same blob as above |
| NC-AND-SEC-001 | Security/Crypto | \`BackupCryptoRobolectricTest.encryptAndDecrypt_roundTripsPortableBackup\` | Encrypts and decrypts a portable backup; ciphertext does not expose the known plaintext password. | AUD-BACKUP backup confidentiality; RISK-0037 verification gate | \`BackupCryptoRobolectricTest.kt\` — \`0afc85db30920a4a77b27cb8557976f2cba8f4b1\` |
| NC-AND-SEC-002 | Security/Crypto | \`BackupCryptoRobolectricTest.decrypt_rejectsIncorrectPassphrase\` | Rejects decryption with an incorrect passphrase. | Backup confidentiality/integrity | same blob as above |
| NC-AND-SEC-003 | Security/Crypto | \`BackupCryptoRobolectricTest.decrypt_rejectsModifiedCiphertext\` | Rejects modified ciphertext through authenticated decryption. | Backup tamper detection | same blob as above |
| NC-AND-SEC-004 | Security/Crypto | \`BackupCryptoRobolectricTest.encrypt_rejectsShortPassphrase\` | Rejects a passphrase below the configured minimum length. | Backup crypto input validation | same blob as above |
| NC-AND-SEC-005 | Security/Crypto | \`BackupCryptoRobolectricTest.plaintextLegacyBackupIsNotDetectedAsEncrypted\` | Distinguishes a plaintext legacy backup from the encrypted envelope format. | Legacy plaintext warning/compatibility | same blob as above |
| NC-AND-BACKUP-001 | Component/Database/Recovery | \`BackupManagerRobolectricTest.exportV3_omitsLocalIds_andRestoreIsIdempotent\` | Exports stable UUID references without local Room IDs and proves exact v3 restore replay does not duplicate rows. | AUD-BACKUP-010..012; RISK-0034 | \`BackupManagerRobolectricTest.kt\` — \`c78f1d15785a295b5ae8edf5e4790f811aa9fde5\` |
| NC-AND-BACKUP-002 | Database/Recovery | \`BackupManagerRobolectricTest.restoreV3_rejectsSameUuidWithChangedContentWithoutPartialWrites\` | Rejects changed content under an existing stable card UUID and leaves existing rows unchanged. | AUD-BACKUP-012; RISK-0034 | same blob as above |
| NC-AND-BACKUP-003 | Database/Recovery | \`BackupManagerRobolectricTest.restoreV3_rejectsDifferentUuidWithExistingNoCaseUsernameConflict\` | Rejects a different UUID that conflicts with an existing category/username NOCASE key, without partial writes. | AUD-BACKUP-012; inventory uniqueness | same blob as above |
| NC-AND-BACKUP-004 | Validation/Recovery | \`BackupManagerRobolectricTest.restoreV3_rejectsMalformedStatusBeforeWritingAnything\` | Rejects an unknown card status before database writes. | AUD-BACKUP-013 | same blob as above |
| NC-AND-BACKUP-005 | Database/Recovery | \`BackupManagerRobolectricTest.legacyV2_exactPayloadReplayIsRejectedByReceipt\` | Rejects byte-identical legacy v2 payload replay using its SHA-256 receipt. | AUD-BACKUP-014; limitation: different exports of same logical stock are not correlated | same blob as above |
| NC-AND-BACKUP-006 | Database/Integrity | \`BackupManagerRobolectricTest.categoryStableId_isProtectedByUniqueIndex\` | Enforces uniqueness of category stable UUID. | AUD-BACKUP-010; Room v2 schema | same blob as above |
| NC-AND-BACKUP-007 | Database/Recovery | \`BackupManagerRobolectricTest.legacyV2_importFailureRollsBackCategoriesAndReceiptTogether\` | Rolls back both inserted categories and receipt when legacy card import fails. | AUD-BACKUP-014; transaction atomicity | same blob as above |
| NC-AND-BACKUP-008 | Validation/Recovery | \`BackupManagerRobolectricTest.restoreV3_rejectsDanglingCategoryStableIdBeforeWritingAnything\` | Rejects a card whose category stable UUID is absent from the backup category set. | AUD-BACKUP-013 | same blob as above |
| NC-AND-BACKUP-009 | Validation/Security | \`BackupManagerRobolectricTest.malformedEncryptedEnvelope_isNotTreatedAsLegacyPlaintext\` | Rejects malformed encrypted envelope instead of falling back to legacy plaintext import. | AUD-BACKUP-013; downgrade/fallback safety | same blob as above |
| NC-AND-DOC-001 | Unit/Boundary | \`BackupDocumentIOTest.readEncryptedBackup_preservesUtf8JsonExactly\` | Reads UTF-8 encrypted backup document without changing bytes/text. | SAF document I/O boundary; RISK-0038 | \`BackupDocumentIOTest.kt\` — \`25da0c8ede617a4f9dc0757dc61a396c26afb44b\` |
| NC-AND-DOC-002 | Unit/Boundary | \`BackupDocumentIOTest.readEncryptedBackup_rejectsOversizedDocument\` | Rejects document exceeding the 14 MiB read bound. | RISK-0038 resource bound | same blob as above |
| NC-AND-DOC-003 | Unit/Boundary | \`BackupDocumentIOTest.writeEncryptedBackup_writesExactEncryptedDocument\` | Writes the encrypted document content exactly to the selected output stream. | SAF document I/O boundary; RISK-0038 | same blob as above |
| NC-AND-DOC-004 | Unit/Boundary | \`BackupDocumentIOTest.writeEncryptedBackup_rejectsEmptyDocument\` | Rejects empty backup document on write. | SAF document I/O validation | same blob as above |
| NC-AND-DB-009 | Database/Migration | \`CardsDatabaseMigrationRobolectricTest.migration_1_to_2_preservesRowsAndAssignsUniqueStableIds\` | Migrates Room v1→v2 preserving primary keys, foreign keys, data/status/timestamps and assigning canonical stable UUIDs. | AUD-BACKUP-010; RISK-0036/0037 | \`CardsDatabaseMigrationRobolectricTest.kt\` — \`02d3b722c4d4295a857379f8b924c6589246f349\` |
| NC-AND-DB-010 | Database/Migration/Recovery | \`CardsDatabaseMigrationRobolectricTest.migrationFailure_rollsBackSchemaAndKeepsLegacyRows\` | Injects migration failure and proves legacy schema/rows remain after rollback. | AUD-BACKUP-010; RISK-0036/0037 | same blob as above |
| NC-AND-DB-011 | Unit/Integrity | \`CardsDatabaseMigrationRobolectricTest.newEntities_receiveDistinctCanonicalStableIds\` | New category/card entities receive distinct canonical UUID strings. | AUD-BACKUP-010; stable identity | same blob as above |
| NC-AND-IMPORT-001 | Database/Transaction | \`CardsRepositoryImportRobolectricTest.replaceImport_rollsBackDeleteAndEarlierInsertsWhenLaterInsertFails\` | Injected later insert failure rolls back replacement delete and earlier inserts, preserving old stock. | AUD-IMPORT-002; RISK-0035 | \`CardsRepositoryImportRobolectricTest.kt\` — \`86d33661843971b3aed289a90e72842cec2e7421\` |
| NC-AND-IMPORT-002 | Component/Validation | \`CardsRepositoryImportRobolectricTest.replaceImport_withInvalidSourceRowsRejectsWholeBatchAndPreservesStock\` | Invalid source rows reject replace mode and preserve existing stock. | AUD-IMPORT-002; RISK-0035 | same blob as above |
| NC-AND-IMPORT-003 | Component/Validation | \`CardsRepositoryImportRobolectricTest.replaceImport_withEmptySourceDoesNotDeleteAvailableStock\` | Empty replace source does not delete AVAILABLE inventory. | AUD-IMPORT-002; RISK-0035 | same blob as above |
| NC-AND-IMPORT-004 | Component/Import | \`CardsRepositoryImportRobolectricTest.nonReplaceImport_canAddValidRowsWhenSourceContainsInvalidRows\` | Append mode imports valid rows while tolerating invalid rows in the same source. | AUD-IMPORT-002; RISK-0035 | same blob as above |
| NC-AND-AUTH-001 | Security/Component | \`SettingsRepositoryRobolectricTest.setPin_storesDerivedValueAndVerifiesCorrectPin\` | Stores a derived PBKDF2 PIN representation rather than plaintext and verifies the correct PIN. | PIN storage protection; security review | \`SettingsRepositoryRobolectricTest.kt\` — \`dc8b3404d77d4f8221d0df1ff77077b7e1654ec6\` |
| NC-AND-AUTH-002 | Security/Recovery | \`SettingsRepositoryRobolectricTest.verifyPin_upgradesLegacyPlaintextPinAfterSuccessfulVerification\` | Upgrades legacy plaintext PIN only after successful verification. | Legacy PIN migration | same blob as above |
| NC-AND-AUTH-003 | Security/Validation | \`SettingsRepositoryRobolectricTest.verifyPin_doesNotUpgradeLegacyPinWhenInputIsWrong\` | Wrong PIN does not trigger plaintext legacy PIN upgrade. | Legacy PIN migration safety | same blob as above |
| NC-AND-AUTH-004 | Security/Validation | \`SettingsRepositoryRobolectricTest.setPin_rejectsInvalidLengthAndNonDigitValuesWithoutReplacingExistingPin\` | Rejects invalid PIN length/non-digits without replacing the valid stored PIN. | PIN input validation | same blob as above |
| NC-AND-SMOKE-001 | Smoke/Resource | \`ExampleUnitTest.addition_isCorrect\` | Template arithmetic smoke assertion (not product behavior). | Example test; retention review | \`ExampleUnitTest.kt\` — \`e8edd2c5ce97e52b2aec4264020ba783c24e451d\` |
| NC-AND-SMOKE-002 | Smoke/Resource | \`ExampleRobolectricTest.read string from context\` | Android resources return the expected localized app name under Robolectric. | Resource smoke; retention review | \`ExampleRobolectricTest.kt\` — \`92055d3792115a90edd71f66baa0b223a9a9b9d1\` |
| NC-AND-SMOKE-003 | Instrumentation Smoke | \`ExampleInstrumentedTest.useAppContext\` | Device/emulator target package matches BuildConfig application ID. | Instrumentation smoke; not a SAF/Drive test | \`ExampleInstrumentedTest.kt\` — \`5e4660ceb7b7bfb2039aa32b62265ec955b4d63c\` |

### Android mapping findings and unresolved adjudications
1. **Mapped:** all 48 local JUnit methods and the one instrumentation method have exactly one canonical Test ID. No test source was added, removed, renamed, or modified.
2. **DEC-0008 scope review remains OPEN:** \`NC-AND-DB-002\` and \`NC-AND-DB-003\` exercise DAO-level issue/undo state transitions. The owner decision prohibits Android customer fulfillment, but does not by itself establish whether these DAO primitives remain necessary for internal/admin correction. Preserve both tests; trace all production call sites and obtain owner decision before changing/removing the behavior or test.
3. **Legacy restore overlap candidate:** \`NC-AND-DB-007/008\` cover \`CardsDao.restoreBackupData\`, while \`NC-AND-BACKUP-001..009\` cover the current \`BackupManager\` v3 path. They are not declared duplicates: one is a legacy DAO path and the other is the current encrypted JSON restore path. Trace whether the old method remains reachable and classify its lifecycle before retiring anything.
4. **Message-template scope:** \`NC-AND-UNIT-008/009\` test legacy card message formatting. Preserve them; confirm whether they are used only for administrative previews/exports or have any remaining customer-delivery call site inconsistent with DEC-0008.
5. **Coverage boundary:** \`NC-AND-DOC-001..004\` test the document I/O helper only. They do not test Android SAF picker lifecycle, Google Drive provider availability, real cloud upload completion, or save→restore on a physical device. \`AUD-BACKUP-018\` remains DEVICE TEST NOT WRITTEN / NOT RUN.
6. **Coverage boundary:** the in-memory Room tests do not establish multi-process D1/Android sync or real-device persistence. No Android↔Backend contract test is present.
7. **No execution evidence:** every mapped test remains NOT RUN for this source checkpoint. The mapping is not a PASS claim and does not close RISK-0037/0038 or the Android verification gate.

### Android execution selector (manifest is still pending)
- Proposed selector only: \`PACK-ANDROID\` = all canonical IDs in this Android table, including instrumentation only when an emulator/device is explicitly available.
- Proposed local unit/Robolectric command: full exact-SHA runner above; targeted Gradle filters may be used only after the runner/toolchain is verified.
- No pack manifest or runner wiring has been implemented yet. Do not claim PACK-ANDROID is executable until the selector is materialized and command behavior is verified.
