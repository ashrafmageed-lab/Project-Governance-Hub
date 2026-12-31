# NetCards++ — سجل الاختبارات المركزي

**الملف المسؤول الوحيد** عن معرفات الاختبارات، طبقاتها، ربطها بالمصدر والمتطلب، دورة حياتها، ونتائج تشغيلها وأدلتها.  
**آخر تحديث:** 2026-12-27.

## الحالة الحالية والتفويض
- APR-0012: المالك فوّض مواصلة أعمال المصدر والتوثيق، واستثنى صراحة الاختبارات والبناء وCI والفحوص التنفيذية.
- الحالة الحالية: **كل الاختبارات NOT RUN / DEFERRED**. لا يوجد تصريح تشغيل حالي.
- لا تشغّل أي حزمة أو اختبار يدوي أو static/build check قبل تفويض منفصل صريح من المالك.
- مشغّل TEST_PACKS يرفض التشغيل افتراضيًا ما لم يُحدّث تصريح التنفيذ في manifest بعد موافقة جديدة.
- GitHub Actions: PROHIBITED. CircleCI: NOT AUTHORIZED. لا يُستخدم أي Runner آخر دون تحقق من الإتاحة والأمن والتكلفة والموافقة المطلوبة.
- لا رسائل WhatsApp حقيقية، ولا D1 إنتاجي، ولا بيانات عملاء/كروت حقيقية في الاختبارات.

## مصدر الحقيقة
- قواعد الاختبارات الطبقية وبطاقات الاختبار والأدلة: `GOVERNANCE/PROTOCOL.md`.
- سجل معرفات الاختبارات ومصدر كل اختبار: هذا الملف فقط.
- محددات حزم التشغيل: `TEST_PACKS/netcards-test-packs.json`.
- تعليمات المشغّل المحلي: `TEST_PACKS/README.md`.
- التنفيذ الزمني ونتائج الجولات التاريخية: `EXECUTION_LOG.md`.
- المخاطر التي تتطلب تغطية: `RISKS.md`.

## طبقات الاختبار المرجعية
0. Test Governance & Source of Truth.
1. Static/Fast Checks.
2. Unit.
3. Component.
4. Contract.
5. Database/Transaction.
6. Integration.
7. End-to-End.
8. Failure/Security/Recovery.

يُثبت كل سلوك في أدنى طبقة مناسبة، ولا يُكرر نفس الإثبات عبر طبقات متعددة بلا مبرر. لا تُفرض طبقة غير ملائمة على المشروع.

## بطاقة تعريف الاختبار
كل Test ID يجب أن يحدد:
- ID ثابت وفريد، Layer، Component.
- Requirement/Risk/Bug/Decision المرجعي.
- Source of Truth وOwner وDependencies.
- Trigger وCommand وExpected Result.
- Lifecycle Status.
- نتيجة كل تشغيل منفصلة: PASS / FAIL / BLOCKED / SKIPPED / NOT RUN.
- SHA كامل، تاريخ، بيئة، مخرجات ودليل قابل للمراجعة.

## حالات دورة الحياة ونتيجة التشغيل
- Lifecycle: `PROPOSED`, `ACTIVE`, `OBSOLETE`, `RETIRED`.
- Execution: `PASS`, `FAIL`, `BLOCKED`, `SKIPPED`, `NOT RUN`.
- لا تعني ACTIVE أن الاختبار نجح، ولا تعني كتابة الاختبار أنه نُفذ.
- لا تُنقل نتيجة من SHA إلى آخر، ولا يُعمم نجاح Android على Backend أو العكس.

## حزم التشغيل
الحزم التالية selectors لمعرفات هذا السجل، وليست تعريفات اختبار بديلة:
- `PACK-QUICK`
- `PACK-ANDROID`
- `PACK-BACKEND`
- `PACK-DATABASE`
- `PACK-CONTRACT`
- `PACK-CRITICAL`
- `PACK-RELEASE`

الحزم والمشغّل مكتوبة مصدرًا، لكنها **غير مصرح بالتشغيل حاليًا**. بعض الحزم تنفذ مجموعة أوسع من Test IDs بسبب عدم وجود تصفية فردية؛ لا يجوز اعتبار نتيجة حزمة إثباتًا لكل ID إلا إذا توفر mapping فردي ودليل.

## معرفات التجميع التاريخية
المعرفات `TEST-0001` إلى `TEST-0005` أدناه كانت تصنيفات تجميع أولية (Android build، Android Robolectric، Backend suite، backup/restore، concurrency). لا تحل محل معرفات `NC-AND-*` و`NC-BE-*` التفصيلية، ولا تحمل PASS بذاتها.

## سجل الحالة عند APR-0012
- Android PR #3 head: `7ed774641255392e538088b20db8de3b8725b483`.
- Backend PR #7 head: `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`.
- تغيّر مصدر Backend في TASK-0018 وTASK-0019 لمسار auto-issue الذري وScheduled Outbound Dispatcher المعطّل افتراضيًا؛ اختبارات التزامن وno-stock وduplicate webhook والجدولة والنافذة والـleases تظل NOT RUN / DEFERRED حتى تفويض منفصل.
- تغيّر مصدر Android في TASK-0021 لمسار إحصائيات الفئات: يلزم التحقق من Room/KSP projection query، فئات بلا كروت، أعداد AVAILABLE/ISSUED/TRASH، تعدد الفئات، reactive invalidation بعد insert/status/soft-delete/restore، ومطابقة النتائج مع السلوك السابق. جميعها NOT RUN / DEFERRED.
- لا Build ولا KSP/Room schema generation ولا PowerShell parse/run ولا device validation ولا CI.
- فشل أو غياب البيئة لا يُسجل فشلًا للكود؛ يسجل BLOCKED فقط عند وجود محاولة فعلية وسبب موثق.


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

### Canonical method map — all 58 local JUnit methods + 2 instrumentation methods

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
| NC-AND-AUTH-007 | Security/RateLimit/Recovery | `SettingsRepositoryRobolectricTest.failedAttemptsPersistAndApplyProgressiveCooldown` | Persists failed-attempt count across repository recreation and applies the next progressive cooldown tier after expiry. | RISK-AND-PIN-THROTTLE-001 / TASK-0048 | `SettingsRepositoryRobolectricTest.kt` — `25198bef9274d207b3206d08698e14bf24d7f17a` | ACTIVE / NOT RUN |
| NC-AND-AUTH-008 | Security/Recovery | `SettingsRepositoryRobolectricTest.activeCooldownIsRearmedAfterDeviceReboot` | Re-arms an active monotonic cooldown after boot-count change instead of clearing it. | RISK-AND-PIN-THROTTLE-001 / TASK-0048 | same blob as above | ACTIVE / NOT RUN |
| NC-AND-AUTH-009 | Security/Recovery | `SettingsRepositoryRobolectricTest.successfulVerificationClearsFailureCounterAndCooldown` | Successful PIN verification clears prior failure history so later attempts start at the first tier. | RISK-AND-PIN-THROTTLE-001 / TASK-0048 | same blob as above | ACTIVE / NOT RUN |
| NC-AND-AUTH-010 | Security/RateLimit | `SettingsRepositoryRobolectricTest.cooldownCapsAtTenMinutesAndNeverCreatesPermanentLockout` | Escalates delays to a 10-minute cap and accepts the correct PIN after the cap expires; no permanent lockout. | RISK-AND-PIN-THROTTLE-001 / TASK-0048 | same blob as above | ACTIVE / NOT RUN |
| NC-AND-AUTH-011 | Security/Integrity/Recovery | `SettingsRepositoryRobolectricTest.corruptedPersistedDeadlineCannotExceedTenMinuteCap` | A modified authenticated attempt-record payload is detected and replaced with a fail-closed cooldown capped at ten minutes. | RISK-AND-PIN-THROTTLE-001 / TASK-0049 | `SettingsRepositoryRobolectricTest.kt` — `25198bef9274d207b3206d08698e14bf24d7f17a` | ACTIVE / NOT RUN |
| NC-AND-AUTH-012 | Security/Recovery | `SettingsRepositoryRobolectricTest.settingANewPinClearsPriorFailureHistory` | Setting a new PIN resets previous failed-attempt history. | RISK-AND-PIN-THROTTLE-001 / TASK-0048 | `SettingsRepositoryRobolectricTest.kt` — `25198bef9274d207b3206d08698e14bf24d7f17a` | ACTIVE / NOT RUN |
| NC-AND-AUTH-013 | Security/Integrity | `SettingsRepositoryRobolectricTest.tamperedAttemptStateMacFailsClosed` | A modified HMAC signature is rejected; PIN verification is blocked during the bounded fail-closed recovery cooldown. | TASK-0049 / RISK-AND-PIN-THROTTLE-001 | `SettingsRepositoryRobolectricTest.kt` — `25198bef9274d207b3206d08698e14bf24d7f17a` | BLOCKED / NOT RUN — APR-0017 approved; execution environment unavailable |
| NC-AND-AUTH-014 | Security/Recovery | `SettingsRepositoryRobolectricTest.missingAuthenticatedAttemptRecordWhileKeyExistsFailsClosed` | Deleting both signed state fields while the installation Keystore key remains is treated as tampering, not a fresh installation. | TASK-0049 / RISK-AND-PIN-THROTTLE-001 | same blob as above | BLOCKED / NOT RUN — APR-0017 approved; execution environment unavailable |
| NC-AND-AUTH-015 | Security/Recovery | `SettingsRepositoryRobolectricTest.missingKeystoreKeyWithPersistedRecordFailsClosedAndRekeys` | Loss of the installation HMAC key while an authenticated record remains triggers a bounded fail-closed cooldown and authenticated re-keying. | TASK-0049 / RISK-AND-PIN-THROTTLE-001 | same blob as above | BLOCKED / NOT RUN — APR-0017 approved; execution environment unavailable |
| NC-AND-AUTH-016 | Security/Migration/Recovery | `SettingsRepositoryRobolectricTest.legacyUnsignedAttemptStateMigratesWithConservativeCooldown` | Legacy unsigned TASK-0048 state is migrated to a Keystore-HMAC record; legacy active or suspicious cooldown state receives a conservative ten-minute wait. | TASK-0049 / RISK-AND-PIN-THROTTLE-001 | same blob as above | BLOCKED / NOT RUN — APR-0017 approved; execution environment unavailable |
| NC-AND-AUTH-017 | Instrumentation/Security/Keystore | `PinAttemptStateMacInstrumentedTest.keystoreHmac_roundTripsAndRejectsModifiedPayloadAndSignature` | On an Android runtime, creates the dedicated Keystore HMAC key, verifies valid data, rejects changed payload/signature, confirms non-exportability, and exercises key-loss re-creation. | TASK-0049 / RISK-AND-PIN-THROTTLE-001 | `PinAttemptStateMacInstrumentedTest.kt` — `6a7d4d1d5df2bcd1a4c950bbcb7a39bbaa9c58e0` | BLOCKED / NOT RUN — APR-0017 approved; execution environment unavailable |
| NC-AND-SMOKE-001 | Smoke/Resource | \`ExampleUnitTest.addition_isCorrect\` | Template arithmetic smoke assertion (not product behavior). | Example test; retention review | \`ExampleUnitTest.kt\` — \`e8edd2c5ce97e52b2aec4264020ba783c24e451d\` |
| NC-AND-SMOKE-002 | Smoke/Resource | \`ExampleRobolectricTest.read string from context\` | Android resources return the expected localized app name under Robolectric. | Resource smoke; retention review | \`ExampleRobolectricTest.kt\` — \`92055d3792115a90edd71f66baa0b223a9a9b9d1\` |
| NC-AND-SMOKE-003 | Instrumentation Smoke | \`ExampleInstrumentedTest.useAppContext\` | Device/emulator target package matches BuildConfig application ID. | Instrumentation smoke; not a SAF/Drive test | \`ExampleInstrumentedTest.kt\` — \`5e4660ceb7b7bfb2039aa32b62265ec955b4d63c\` |

### Android mapping findings and unresolved adjudications
1. **Mapped:** all 58 local JUnit methods and the two instrumentation methods have exactly one canonical Test ID. TASK-0049 adds four source methods; no prior test method was removed or renamed.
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


## VER-TEST-BE-0001 — Backend source-test to canonical Test ID mapping (2026-12-26)

### Immutable source checkpoint
- Repository: \`ashrafmageed-lab/netcards-whatsapp-automation\`
- PR #7: Draft/open/unmerged; branch \`feat/backend-reconcile-gravity-2026-12-26\`.
- Exact source SHA: \`91acf555586811e5f3e876147e3f28ee70bb8516\`.
- Exact tree SHA: \`7f83ed846cfc564e96123645272293a9c12d37f1\`.
- Inspected all 15 \`backend/test/*.test.js\` files, all four Python scripts, \`backend/package.json\`, helper \`d1_sqlite_harness.js\`, and migrations 0001–0006 at that source checkpoint.
- Counts reconciled: 92 Node \`node:test\` declarations across 15 JS files; four independent Python executable assertion scripts. Total mapped executable test artifacts: 96 (92 individual Node cases + 4 Python script-level scenarios). Python scripts contain multiple assertions but are not pytest/unittest test methods.
- No application code, test source, migration, helper, or package command was changed. This is source mapping only; no tests, Node check, SQLite script, Worker, or D1 environment was run.

### Canonical ID rules
- Existing \`NC-BE-ORDER-001..002\`, \`NC-BE-OUTBOUND-001..003\`, \`NC-BE-DISPATCH-001\`, and \`NC-BE-WEBHOOK-001\`, \`003..005\` are retained and assigned to their matching extant source methods.
- \`NC-BE-WEBHOOK-002\` remains \`MAPPING_MISMATCH\`: its register description says concurrent FAILED-event retry claim, but no such test method exists at this exact source SHA. It is not reassigned, retired, or silently replaced.
- New canonical IDs below are one per existing test declaration/script. \`AUD-*\` entries remain audit/requirement evidence bundles; \`TEST-0003\` remains a suite umbrella, not an individual Test ID.
- Common card defaults for every row unless stated: Owner = Backend Engineer + DB Engineer + QA; Trigger = change to the named source behavior, migration, Worker contract, or security/delivery control; Lifecycle = ACTIVE (source exists and mapped, not success); Execution = NOT RUN; Evidence = exact source file/blob SHA in the table. Exact-SHA command set: \`cd backend && npm run check && npm test && npm run test:concurrency && npm run test:queue && npm run test:retry && npm run test:operations\`. Do not run in CI; capture runtime versions, exit codes, complete logs, and exact SHA in the approved local batch.

### Canonical method map — 92 Node cases

| Test ID | Layer | Existing test declaration | One responsibility / expected result | Related requirement / audit | Source blob SHA |
|---|---|---|---|---|---|
| NC-BE-CIPHER-001 | Security/Unit | \`card_cipher.test.js::encrypts and decrypts a card password with mandatory card-bound AES-GCM AAD\` | Encrypt/decrypt password with card identity bound as AES-GCM AAD. | AUD-SEC-006 | \`bf540143c5cabf0194e258263f191c1379ec3326\` |
| NC-BE-CIPHER-002 | Security/Unit | \`card_cipher.test.js::requires card identity on both encryption and decryption\` | Reject encryption/decryption when card identity is absent. | AUD-SEC-006 | same |
| NC-BE-CIPHER-003 | Security/Unit | \`card_cipher.test.js::supports key rotation while retaining the original card identity binding\` | Key rotation preserves card-bound AAD identity. | AUD-SEC-006 | same |
| NC-BE-CIPHER-004 | Security/Failure | \`card_cipher.test.js::fails safely on wrong key or malformed ciphertext without leaking plaintext\` | Wrong key/malformed ciphertext fails closed without plaintext disclosure. | AUD-SEC-006 | same |
| NC-BE-DELIVERY-001 | Component/Unit | \`card_delivery.test.js::builds bounded Arabic card delivery text in memory\` | Composer bounds and formats Arabic delivery text without persistence. | AUD-SEC-006 | \`17bae785586a947665294f7e5998c25841645395\` |
| NC-BE-DELIVERY-002 | Component/Security | \`card_delivery.test.js::composes card content only for an issued order and issued card\` | Compose only when order and card are in issued state. | AUD-SEC-006; issuance boundary | same |
| NC-BE-DELIVERY-003 | Component/Validation | \`card_delivery.test.js::rejects delivery for non-issued or non-pending records\` | Reject delivery composition unless issued/pending preconditions hold. | AUD-SEC-006 | same |
| NC-BE-DELIVERY-004 | Security/Failure | \`card_delivery.test.js::hides decryption failures behind a stable error\` | Do not leak decryptor details or plaintext on failure. | AUD-SEC-006 | same |
| NC-BE-DELIVERY-005 | Component/Security | \`card_delivery.test.js::runs the Composer only after claiming and never passes ciphertext to the provider\` | Compose after claim; provider input must not contain stored ciphertext. | AUD-SEC-006 | same |
| NC-BE-DISPATCH-001 | Component/Failure | \`card_delivery.test.js::does not report SENT when the provider accepted but the lease-bound result was not recorded\` | Provider acceptance plus lost lease/result persistence is not reported as SENT. | Existing canonical ID; AUD-SEC-006 | same |
| NC-BE-DELIVERY-006 | Security/Validation | \`card_delivery.test.js::requires a stable card ID before invoking the decryptor\` | Require stable card ID before card-bound decryption. | AUD-SEC-006 | same |
| NC-BE-DELIVERY-007 | Security/Component | \`card_delivery.test.js::ADMIN_NOTIFICATION composer also binds password decryption to the card ID\` | Admin composer uses the same card-ID AAD binding. | AUD-SEC-006 | same |
| NC-BE-CONV-001 | Unit/Conversation | \`conversation.test.js::recognizes Arabic and English start/reset commands\` | Recognize supported Arabic/English start and reset phrases. | Conversation protocol | \`c6643944793544ac96518c6c183763380c65df3e\` |
| NC-BE-CONV-002 | Unit/Validation | \`conversation.test.js::selects a category by one-based menu position only\` | Accept category selection only by valid one-based menu index. | Conversation protocol | same |
| NC-BE-CONV-003 | Unit/Payment Policy | \`conversation.test.js::parses supported payment declarations without treating them as payment proof\` | Parse payment method declaration without asserting settlement. | RISK-0040 | same |
| NC-BE-CONV-004 | Unit/Conversation | \`conversation.test.js::renders available categories and preserves the phase-two state vocabulary\` | Render category menu and retain supported conversation-state vocabulary. | Conversation protocol | same |
| NC-BE-STATUS-001 | Unit/Provider Contract | \`delivery_status.test.js::normalizes an official delivered status without exposing unrelated fields\` | Normalize delivered status to bounded internal fields. | WhatsApp provider status contract | \`76b973701c2b7d99bd7cfbca189f7255c24cc21b\` |
| NC-BE-STATUS-002 | Unit/Provider Contract | \`delivery_status.test.js::normalizes a bounded provider failure and ignores unsupported statuses\` | Normalize bounded provider failure and ignore unknown status values. | WhatsApp provider status contract | same |
| NC-BE-STATUS-003 | Unit/Provider Contract | \`delivery_status.test.js::normalizes status webhooks with provider message id and delivery details\` | Extract provider message ID and delivery metadata. | WhatsApp provider status contract | same |
| NC-BE-STATUS-004 | Component/State | \`delivery_status.test.js::applies delivery status by provider message id and preserves monotonic guards\` | Apply status to matching outbound row without status regression. | Delivery lifecycle integrity | same |
| NC-BE-STATUS-005 | Component/Validation | \`delivery_status.test.js::does not claim a missing outbound message\` | Unknown provider message ID does not mutate/claim an outbound record. | Delivery lifecycle integrity | same |
| NC-BE-OPS-001 | Unit/Validation | \`operations.test.js::operations limit is bounded and invalid values use a safe default\` | Bound dashboard result limit and apply safe default to invalid inputs. | AUD-OPS-004 | \`13b0554891a42b1ae23fe340b8c7c42794837766\` |
| NC-BE-OPS-002 | Unit/Validation | \`operations.test.js::operations filters accept only known status and message kinds\` | Accept only allow-listed operational filters. | AUD-OPS-004 | same |
| NC-BE-OPS-003 | Security/Presentation | \`operations.test.js::dashboard shell contains no configured secret and points to protected summary API\` | Dashboard shell contains no embedded secrets and calls protected summary endpoint. | AUD-OPS-004 | same |
| NC-BE-ORDER-001 | Database/Transaction + Component | \`orders_production_paths.test.js::production reserveCard preserves idempotency and rejects a second request after stock is reserved\` | Repeated same key returns same order; conflicting request rejected; already reserved stock cannot be reserved again. | Existing canonical ID | \`013735cf61b10cd5ec026dcec3828498702a329e\` |
| NC-BE-ORDER-002 | Database/Transaction + Component | \`orders_production_paths.test.js::production confirmOrder issues the reserved card and enqueues exactly one text and image message\` | Confirm reserved card and enqueue exactly one customer text and image. | Existing canonical ID; AUD-WH-007 | same |
| NC-BE-ORDER-003 | Unit/Validation | \`orders.test.js::accepts a complete reservation request\` | Accept a complete structurally valid reservation request. | Order request contract | \`be98366538762e959dcb6f6e2a5f6560fc6c9732\` |
| NC-BE-ORDER-004 | Unit/Validation | \`orders.test.js::rejects missing identifiers and unsupported payment declarations\` | Reject missing identifiers and unsupported payment method values. | Order request contract | same |
| NC-BE-ORDER-005 | Unit/Payment Policy | \`orders.test.js::does not accept a payment claim as proof of payment\` | Explicitly distinguish payment declaration from settlement proof. | RISK-0040 | same |
| NC-BE-ORDER-006 | Unit/Validation | \`orders.test.js::confirmation requires an order identifier\` | Reject confirmation without an order identifier. | Order request contract | same |
| NC-BE-OUTBOUND-001 | Database/Transaction | \`outbound_production_paths.test.js::production enqueue, claim, and UNKNOWN result quarantine use the actual D1 functions\` | Production queue functions persist UNKNOWN conservatively and prevent automatic re-claim. | Existing canonical ID; AUD-OUT-005 | \`6bee1745f44e9e16b84b025d262b713ba16b5709\` |
| NC-BE-OUTBOUND-002 | Database/Transaction | \`outbound_production_paths.test.js::production result recording permits only explicitly retryable FAILED messages to be claimed again\` | Only definite explicitly retryable FAILED messages may be claimed again. | Existing canonical ID; AUD-OUT-005 | same |
| NC-BE-OUTBOUND-003 | Failure/Recovery | \`outbound_production_paths.test.js::production claim quarantines an expired in-flight lease instead of reclaiming it\` | Expired in-flight lease is quarantined rather than resent. | Existing canonical ID; AUD-OUT-005 | same |
| NC-BE-OUTBOUND-004 | Database/Transaction | \`outbound_production_paths.test.js::production result recording leaves the message unchanged when its matching claimed attempt is missing\` | Missing matching attempt prevents message state mutation. | AUD-OUT-005 | same |
| NC-BE-OUTBOUND-005 | Database/Transaction | \`outbound_production_paths.test.js::production result recording leaves both records unchanged when the attempt lease is mismatched\` | Lease mismatch prevents message and attempt mutation. | AUD-OUT-005 | same |
| NC-BE-OUTBOUND-006 | Database/Migration | \`outbound_production_paths.test.js::schema v5 adds bounded retry metadata without changing existing outbound safety fields\` | Migration v5 adds retry metadata while preserving quarantine/retry safety fields. | AUD-OUT-005 | same |
| NC-BE-OUTBOUND-007 | Component/Retry | \`outbound_production_paths.test.js::definite retryable rejection records exponential backoff and waits until due\` | Definite retryable rejection is delayed by exponential backoff until due. | AUD-OUT-005 | same |
| NC-BE-OUTBOUND-008 | Component/Dead Letter | \`outbound_production_paths.test.js::permanent rejection is dead-lettered and cannot be claimed again\` | Permanent rejection enters dead-letter and cannot be claimed again. | AUD-OUT-005 | same |
| NC-BE-OUTBOUND-009 | Component/Dead Letter | \`outbound_production_paths.test.js::retryable failure at the configured attempt limit is dead-lettered\` | Retryable failures stop at max attempts and dead-letter. | AUD-OUT-005 | same |
| NC-BE-QUEUE-001 | Component/Validation | \`outbound.test.js::outbound claim requires a message identifier\` | Reject outbound claim without a message ID. | Outbound API contract | \`32bd1f2e17223262e729208f00c83f3fd5e35b09\` |
| NC-BE-QUEUE-002 | Component/Validation | \`outbound.test.js::outbound result requires the lease token and an allowed status\` | Require a valid lease token and allow-listed result status. | Outbound API contract | same |
| NC-BE-QUEUE-003 | Component/Validation | \`outbound.test.js::failed delivery records are bounded to avoid unbounded error storage\` | Bound stored delivery failure details. | Outbound storage safety | same |
| NC-BE-DISPATCH-002 | Component/Security | \`outbound_dispatcher.test.js::builds provider input without storing card credentials\` | Provider input does not persist card credentials in outbound payload. | AUD-OUT-006 | \`abd66d2040ba00e2829ef51998b7a4630c4a0ccf\` |
| NC-BE-DISPATCH-003 | Component/Safety | \`outbound_dispatcher.test.js::does not claim or send while the explicit send flag is disabled\` | Disabled send configuration prevents queue claim and provider send. | Runtime send safety | same |
| NC-BE-DISPATCH-004 | Component/Lease | \`outbound_dispatcher.test.js::claims, sends text, and records SENT using the same lease\` | Claim, provider send and SENT result use the same lease identity. | Outbound lease integrity | same |
| NC-BE-DISPATCH-005 | Component/Failure | \`outbound_dispatcher.test.js::records FAILED when the provider client throws\` | Provider client exception records failure according to dispatcher policy. | Outbound failure handling | same |
| NC-BE-DISPATCH-006 | Component/Concurrency | \`outbound_dispatcher.test.js::returns the claim result without sending when another worker owns the lease\` | Worker that did not obtain lease does not send. | Outbound concurrency | same |
| NC-BE-DISPATCH-007 | Failure/Recovery | \`outbound_dispatcher.test.js::records UNKNOWN and does not make an ambiguous provider failure retryable\` | Ambiguous provider result is quarantined, not automatically retryable. | RISK-0031; AUD-OUT-005 | same |
| NC-BE-DISPATCH-008 | Failure/Recovery | \`outbound_dispatcher.test.js::does not record FAILED after Meta accepted but result persistence failed\` | Provider acceptance followed by persistence failure is not converted into definite retryable failure. | RISK-0031; AUD-OUT-005 | same |
| NC-BE-DISPATCH-009 | Component/Retry | \`outbound_dispatcher.test.js::marks permanent provider rejection as non-retryable\` | Permanent provider rejection is not automatically retried. | AUD-OUT-005 | same |
| NC-BE-RUNTIME-001 | Unit/Configuration | \`runtime_config.test.js::development defaults to disabled sending and allows unsigned local webhooks\` | Development defaults safe with sending disabled and local unsigned webhook allowance. | Runtime environment policy | \`8f1fecfa3733ab9da1aad0aa20e0280636f964f7\` |
| NC-BE-RUNTIME-002 | Security/Configuration | \`runtime_config.test.js::staging requires administrative and webhook secrets\` | Staging requires admin and webhook secrets. | Runtime secret policy | same |
| NC-BE-RUNTIME-003 | Security/Configuration | \`runtime_config.test.js::production rejects unsigned webhooks\` | Production rejects unsigned webhook mode. | Webhook signature policy | same |
| NC-BE-RUNTIME-004 | Security/Configuration | \`runtime_config.test.js::staging and production require send credentials only when sending is enabled\` | Send credentials are mandatory only when sending is explicitly enabled. | Runtime send safety | same |
| NC-BE-RUNTIME-005 | Unit/Validation | \`runtime_config.test.js::rejects invalid environment and Graph API version\` | Reject unsupported environment and Graph API version values. | Runtime config validation | same |
| NC-BE-RUNTIME-006 | Security/Configuration | \`runtime_config.test.js::public configuration is redacted and contains no secret values\` | Public config output omits all secret values. | Secret redaction | same |
| NC-BE-RUNTIME-007 | Security/Configuration | \`runtime_config.test.js::production safety assertion requires the mandatory secret set\` | Production readiness assertion requires complete mandatory secret set. | Runtime production guard | same |
| NC-BE-WEBHOOK-001 | Integration/Concurrency | \`webhook_idempotency_integration.test.js::only one of two concurrent deliveries of a new event is processed\` | Two concurrent deliveries of same new provider event create one processing path. | Existing canonical ID | \`754e2da5609dbddb6efbda2c2fb28974aae3c74b\` |
| NC-BE-WEBHOOK-006 | Integration/Idempotency | \`webhook_idempotency_integration.test.js::same provider event id with a different payload is rejected without side effects\` | Same event ID with different payload hash is rejected without effects. | AUD-WH-003 | same |
| NC-BE-WEBHOOK-007 | Failure/Recovery | \`webhook_idempotency_integration.test.js::FAILED events are quarantined and never replayed automatically\` | FAILED event is not automatically replayed. | AUD-WH-004 | same |
| NC-BE-WEBHOOK-008 | Failure/Recovery | \`webhook_idempotency_integration.test.js::legacy RECEIVED events are quarantined and never replayed automatically\` | Legacy RECEIVED row without safe fencing metadata is not replayed blindly. | AUD-WH-004 | same |
| NC-BE-WEBHOOK-003 | Integration/Idempotency | \`webhook_idempotency_integration.test.js::worker.fetch returns a processed duplicate without repeating conversation side effects\` | Processed duplicate webhook does not repeat conversation side effects. | Existing canonical ID | same |
| NC-BE-WEBHOOK-004 | Security/Integration | \`webhook_idempotency_integration.test.js::worker.fetch rejects an invalid Meta signature before persisting the event\` | Invalid Meta signature rejected before event persistence. | Existing canonical ID | same |
| NC-BE-WEBHOOK-005 | Security/Integration | \`webhook_idempotency_integration.test.js::worker.fetch accepts a valid Meta signature and processes the event\` | Valid signature permits Worker processing path. | Existing canonical ID | same |
| NC-BE-WEBHOOK-009 | Integration/Batching | \`webhook_idempotency_integration.test.js::worker.fetch processes every message in a batched Meta webhook independently\` | Each message in a batched webhook is independently processed. | AUD-WH-003 | same |
| NC-BE-WEBHOOK-010 | Integration/Idempotency | \`webhook_idempotency_integration.test.js::same message remains an idempotent duplicate when redelivered in a different batch composition\` | Message remains duplicate across different webhook batch composition. | AUD-WH-003 | same |
| NC-BE-WEBHOOK-011 | Failure/Recovery/Fencing | \`webhook_idempotency_integration.test.js::expired fenced PROCESSING event is reclaimed and queues exactly one conversation reply\` | Expired fenced event can be reclaimed safely and queues one reply. | AUD-WH-004/006 | same |
| NC-BE-WEBHOOK-012 | Failure/Recovery | \`webhook_idempotency_integration.test.js::legacy PROCESSING event without a fencing lease is not reclaimed blindly\` | Legacy PROCESSING event without lease remains quarantined. | AUD-WH-004 | same |
| NC-BE-WEBHOOK-013 | Security/Concurrency | \`webhook_idempotency_integration.test.js::stale Webhook worker token cannot commit any conversation side effects\` | Stale worker token cannot commit conversation side effects. | AUD-WH-006 | same |
| NC-BE-WEBHOOK-014 | Unit/Normalization | \`webhook.test.js::normalizes an incoming message with stable provider event id\` | Normalize incoming message and derive stable provider event ID. | AUD-WH-003 | \`d2fa41b902e7fb5f163a590f619f87237d00631a\` |
| NC-BE-WEBHOOK-015 | Unit/Idempotency | \`webhook.test.js::same webhook payload receives the same event id\` | Same webhook payload yields deterministic event ID. | AUD-WH-003 | same |
| NC-BE-WEBHOOK-016 | Security/Unit | \`webhook.test.js::constant-time comparison rejects different values\` | Constant-time comparator rejects nonmatching values. | Webhook security | same |
| NC-BE-WEBHOOK-017 | Security/Unit | \`webhook.test.js::Meta signature validation accepts a valid signature and rejects a bad one\` | HMAC signature verifier accepts valid and rejects invalid signatures. | Webhook security | same |
| NC-BE-WEBHOOK-018 | Component/Operations | \`webhook.test.js::health endpoint is public and reports phase six operations dashboard mode\` | Public health endpoint reports expected mode without admin access. | Operations API | same |
| NC-BE-WEBHOOK-019 | Security/Authorization | \`webhook.test.js::admin endpoints require a bearer secret and unknown routes return 404\` | Admin endpoints require bearer auth and unknown routes remain unavailable. | Admin access control | same |
| NC-BE-WEBHOOK-020 | Integration/Verification | \`webhook.test.js::WhatsApp verification endpoint returns the challenge for a valid token\` | Meta verification endpoint echoes challenge only for valid token. | WhatsApp webhook setup | same |
| NC-BE-CLOUD-001 | Unit/Provider Contract | \`whatsapp_cloud_api.test.js::builds the official text message payload\` | Build official Cloud API text payload. | WhatsApp Cloud API official channel | \`40435caaa0ba7880d4e9e129703d3c1922689909\` |
| NC-BE-CLOUD-002 | Unit/Provider Contract | \`whatsapp_cloud_api.test.js::builds an image payload by media id or public link\` | Build image payload using supported media ID or public link. | Image delivery contract | same |
| NC-BE-CLOUD-003 | Unit/Validation | \`whatsapp_cloud_api.test.js::rejects incomplete or ambiguous image input\` | Reject missing/ambiguous image source. | Image delivery contract | same |
| NC-BE-CLOUD-004 | Component/Provider | \`whatsapp_cloud_api.test.js::sends text through the official endpoint and returns provider message id\` | Send text through official endpoint and capture provider message ID. | Official WhatsApp API integration | same |
| NC-BE-CLOUD-005 | Component/Provider | \`whatsapp_cloud_api.test.js::sends an image through the official endpoint\` | Send image through official endpoint. | Official WhatsApp API integration | same |
| NC-BE-CLOUD-006 | Failure/Retry | \`whatsapp_cloud_api.test.js::classifies provider rate limits as retryable without exposing the access token\` | Classify rate limit as retryable while redacting token. | Provider retry/security | same |
| NC-BE-CLOUD-007 | Failure/Retry | \`whatsapp_cloud_api.test.js::classifies authentication errors as non-retryable\` | Authentication rejection is permanent/non-retryable. | Provider retry policy | same |
| NC-BE-CLOUD-008 | Failure/Security | \`whatsapp_cloud_api.test.js::network failures are retryable and do not include request secrets\` | Network failure classification does not expose request secrets. | Provider retry/security | same |
| NC-BE-CLOUD-009 | Failure/Ambiguity | \`whatsapp_cloud_api.test.js::successful HTTP response without a provider message id is ambiguous\` | Success response missing provider message ID is UNKNOWN/ambiguous. | RISK-0031 | same |
| NC-BE-CLOUD-010 | Failure/Ambiguity | \`whatsapp_cloud_api.test.js::provider server errors are classified as ambiguous\` | Provider server errors are classified ambiguous, not definite rejection. | RISK-0031 | same |
| NC-BE-POLICY-001 | Unit/Policy | \`whatsapp_delivery_policy.test.js::allows free-form service messages inside the 24-hour window\` | Allow free-form message inside customer service window. | Meta messaging policy | \`eaaffd8b3cc9d1598a021cfeea08d4b656ea9cb4\` |
| NC-BE-POLICY-002 | Unit/Policy | \`whatsapp_delivery_policy.test.js::requires an approved template outside the 24-hour window\` | Require approved template outside service window. | Meta messaging policy | same |
| NC-BE-POLICY-003 | Unit/Validation | \`whatsapp_delivery_policy.test.js::rejects stale activity without a template and invalid timestamps\` | Reject stale free-form send without template and invalid timestamps. | Meta messaging policy | same |
| NC-BE-POLICY-004 | Unit/Provider Contract | \`whatsapp_delivery_policy.test.js::builds a template payload with body parameters\` | Build approved template payload and body parameters. | Meta template contract | same |
| NC-BE-POLICY-005 | Unit/Validation | \`whatsapp_delivery_policy.test.js::rejects invalid template identifiers and empty parameters\` | Reject invalid template identifiers and empty parameter values. | Meta template contract | same |
| NC-BE-POLICY-006 | Component/Provider | \`whatsapp_delivery_policy.test.js::sends a template through the same official Messages endpoint\` | Route template through official Messages endpoint. | Official WhatsApp API integration | same |

### Python script-level map — 4 independent executables (not pytest cases)

| Test ID | Layer | Script | Responsibility / expected result | Schema actually applied | Source blob SHA |
|---|---|---|---|---|---|
| NC-BE-PY-001 | Database/Concurrency | \`reservation_concurrency.py\` | Eight concurrent SQLite connections reserve three cards without duplicate card allocation; eight confirm attempts issue the same order/card exactly once. This is direct SQL reproduction, not production reserve/confirm function test. | migrations 0001–0002 only | \`b01deb70a6e25512ec206bebc1e9dc17598028f1\` |
| NC-BE-PY-002 | Database/Concurrency | \`outbound_queue.py\` | Eight concurrent SQLite claimers produce one claim/attempt; lease-bound completion records one SENT result. Direct SQL race test. | migrations 0001–0006 | \`91e46796d546ea1df50a545098976c6273363dd7\` |
| NC-BE-PY-003 | Failure/Retry/Recovery | \`outbound_retry_failures.py\` | Direct SQL scenarios cover definite retry, stale lease result rejection, permanent rejection, UNKNOWN quarantine, and expired lease quarantine. | migrations 0001–0005 | \`4f2f1fe377081f07fcea6b8ed20c76ae2e44c3bc\` |
| NC-BE-PY-004 | Operations/Database | \`operations_dashboard.py\` | Assert aggregate queue/attempt/lease/failure/dead-letter dashboard SQL metrics. | migrations 0001–0005 | \`5dc4208d60d1a7e3064890e1358539dc2de899cc\` |

### Non-test support artifacts and command inventory
- \`backend/test/helpers/d1_sqlite_harness.js\` (blob \`6638b264e857f114682d0625601f440653dc3109\`) is a test adapter/helper, not a test case. It creates in-memory Node SQLite and applies migrations 0001–0006; it is not Cloudflare D1 and not a multi-process Worker runtime.
- \`backend/package.json\` (blob \`9c2b73ef0544c25772e4690e05178e2601a8994d\`) declares:
  - \`npm test\` → \`node --test test/*.test.js\` (15 JS files / 92 cases).
  - \`npm run check\` → \`node --check\` on listed production source modules.
  - \`npm run test:concurrency\` → \`python3 test/reservation_concurrency.py\`.
  - \`npm run test:queue\` → \`python3 test/outbound_queue.py\`.
  - \`npm run test:retry\` → \`python3 test/outbound_retry_failures.py\`.
  - \`npm run test:operations\` → \`python3 test/operations_dashboard.py\`.
- \`npm test\` does NOT run the four Python scripts. A backend pack that only invokes \`npm test\` is incomplete.
- Migrations 0001–0006 are schema inputs, not test cases. Exact blob SHAs are in the audit evidence; Python scripts apply different migration heads as shown above.

### Confirmed mismatch, overlap and coverage limits
1. **Registry mismatch retained:** \`NC-BE-WEBHOOK-002\` describes a concurrent FAILED-event retry claim test, but no such declaration exists in \`webhook_idempotency_integration.test.js\` at SHA \`91acf555586811e5f3e876147e3f28ee70bb8516\`. It remains MAPPING_MISMATCH / source-history review required. No replacement was silently assigned.
2. **Python retry overlap candidate:** \`NC-BE-PY-003\` overlaps \`NC-BE-OUTBOUND-001..009\` for definite retry, permanent failure, UNKNOWN quarantine and expired lease. The Python script executes direct SQL and migrations 0001–0005; JS production-path tests invoke current application functions through the local D1-compatible harness and migration 0006. These are different layers/schema heads, not proven duplicates. Preserve both until assertion-level equivalence and lifecycle are adjudicated.
3. **Reservation concurrency limitation:** \`NC-BE-PY-001\` is direct SQL with migrations 0001–0002 and FIFO selection; it does not execute current production \`reserveCard\` or current plan-aware selection (not implemented). It is a DB reproduction only, not proof that Worker/D1 production concurrency is safe.
4. **Outbound queue concurrency limitation:** \`NC-BE-PY-002\` is an eight-thread direct-SQL claim race against migrations 0001–0006. It complements application-level JS production-path tests but does not establish real Cloudflare D1 behavior.
5. **Schema drift across Python scripts:** PY-001 uses migrations 0001–0002; PY-003 and PY-004 use 0001–0005; PY-002 uses 0001–0006. Do not put them in one undifferentiated database pack without recording these schema scopes.
6. **Production environment gap:** Node production-path tests use \`node:sqlite\` in-memory adapter with a D1-compatible surface. They do not prove Cloudflare D1 transaction semantics, deployed Worker scheduling, provider delivery, cron/queue triggers, or actual Meta sends.
7. **Feature gaps are not covered:** no current test proves Android-to-D1 inventory sync, production encrypted card ingestion, customer CONFIRM→reserve→issue integration end-to-end, image media configuration, admin notification recipient configuration, or real WhatsApp delivery. AUD-WH-007 remains an open source finding.
8. **No execution evidence:** all 96 mapped artifacts remain NOT RUN at this source checkpoint. Mapping does not close backend verification, delivery, concurrency, or security gates.

### Backend pack selector — proposal only, not implemented
- \`PACK-BACKEND\`: all 92 canonical \`NC-BE-*\` Node test IDs plus the four Python script IDs, with \`npm run check\` as a static pre-step.
- \`PACK-DATABASE\`: database/transaction IDs and PY-001/PY-002 with their schema heads recorded separately.
- \`PACK-CRITICAL\`: order idempotency, webhook fencing, outbound lease/UNKNOWN quarantine, card encryption, and retry/dead-letter controls.
- No manifest, selector, or runner wiring has been implemented. Do not claim these packs executable.


## VER-TEST-UNIFIED-0001 — Cross-repository overlap and namespace adjudication (2026-12-26)

### Canonical namespace decision for the register
- \`NC-AND-*\` and \`NC-BE-*\` are canonical executable Test IDs: each identifies one existing test method or one standalone executable script.
- \`TEST-0001..0005\` are suite/acceptance umbrellas and must not be counted as individual executable tests.
- \`AUD-*\` are audit findings, evidence bundles, requirements, or historical defect references. They are not Test IDs and must not be used as pack members unless a separate canonical test ID points to an executable source.
- \`PACK-*\` are selectors only; they do not duplicate source tests and do not themselves assert execution success.
- Lifecycle (\`PROPOSED/ACTIVE/OBSOLETE/RETIRED\`) and execution result (\`PASS/FAIL/BLOCKED/SKIPPED\`) remain separate fields. Current source mapping does not convert a test to PASS.

### Cross-repository overlap adjudication
| Candidate | Evidence and difference | Decision | Required follow-up |
|---|---|---|---|
| Android \`NC-AND-DB-007/008\` vs \`NC-AND-BACKUP-001..009\` | Legacy \`CardsDao.restoreBackupData\` path vs current encrypted BackupManager v3 UUID merge/receipt path. Similar restore domain, different entry points and compatibility responsibilities. | OVERLAP CANDIDATE — NOT DUPLICATE; preserve both. | Trace production call sites and legacy backup compatibility; retire only after proof unreachable and owner review. |
| Android \`NC-AND-DB-002/003\` vs DEC-0008 | DAO issue/undo state transitions may look like customer dispense, but the tests alone do not prove a reachable customer path or admin correction requirement. | POLICY/SCOPE REVIEW — preserve both. | Trace UI/repository call graph; classify internal admin correction vs prohibited customer delivery; obtain owner approval before behavior/test retirement. |
| Android \`NC-AND-UNIT-008/009\` vs DEC-0008 | Legacy MessageTemplate formatting tests; test methods do not establish whether callers are customer delivery or admin preview/export. | CALL-SITE REVIEW — preserve both. | Trace callers and maintain test for any retained administrative formatting behavior. |
| Backend \`NC-BE-PY-003\` vs \`NC-BE-OUTBOUND-001..009\` and \`NC-BE-DISPATCH-007..009\` | Direct-SQL retry/permanent-failure/UNKNOWN/expired-lease assertions on migrations 0001–0005 vs production functions through current local SQLite D1-compatible harness on migrations 0001–0006. | DIFFERENT LAYERS + SCHEMA HEADS; overlap candidate, not duplicate. | Map each assertion to a unique invariant; preserve direct-SQL DB reproduction and production-function coverage unless an assertion is proven redundant and owner approves retirement. |
| Backend \`NC-BE-PY-001\` vs \`NC-BE-ORDER-001/002\` | Eight-thread direct SQL reservation/confirmation using migrations 0001–0002 and FIFO; JS invokes current production reserve/confirm functions using harness/migrations 0001–0006. | COMPLEMENTARY / NOT EQUIVALENT. | Replace or extend stale SQL scenario only after plan-aware production reservation and inventory ingestion contract exist; keep legacy SQL scenario clearly labeled. |
| Backend \`NC-BE-PY-002\` vs \`NC-BE-OUTBOUND-001..009\` | Eight-thread direct-SQL lease race vs application-level queue function tests. Both valuable, different execution layers. | COMPLEMENTARY / NOT DUPLICATE. | Retain both; eventual Cloudflare D1 integration test remains separate and missing. |
| Backend \`NC-BE-PY-004\` vs \`NC-BE-OPS-001..003\` | Python asserts aggregate SQL metrics; JS validates API filters/limits and dashboard shell/security. Different responsibilities. | NOT DUPLICATE. | Retain both; add API-to-real-query integration only if not already covered by future source tests. |
| Backend \`NC-BE-WEBHOOK-002\` | Registry describes a concurrent FAILED-event retry-claim case not present among current webhook integration declarations at PR #7 SHA. | MAPPING_MISMATCH — NOT ADJUDICATED. | Inspect historical commits/PR diff to identify whether test was removed, renamed, or description became stale; do not reassign or retire without evidence. |

### Proposed pack membership rules (selectors only; not materialized)
- \`PACK-ANDROID\`: all 49 mapped \`NC-AND-*\` IDs. Instrumentation smoke is included only in a separate device-capable run; local JVM/Robolectric execution must not claim device coverage.
- \`PACK-BACKEND\`: all 92 mapped Node IDs plus \`NC-BE-PY-001..004\`; run \`npm run check\` as static preflight. \`npm test\` alone is incomplete because it excludes Python scripts.
- \`PACK-DATABASE\`: Android \`NC-AND-DB-*\`, \`NC-AND-BACKUP-*\`, \`NC-AND-IMPORT-*\`; Backend order/production-outbound IDs plus Python \`NC-BE-PY-001/002\`. Record each Python migration head separately.
- \`PACK-CONTRACT\`: Backend \`NC-BE-CLOUD-*\`, \`NC-BE-POLICY-*\`, \`NC-BE-STATUS-*\`, \`NC-BE-WEBHOOK-014..020\`, and conversation/order input validation IDs. Does not imply live Meta network sends.
- \`PACK-CRITICAL\`: stable card encryption, order idempotency, webhook fencing/signature, outbound lease/UNKNOWN quarantine, permanent-failure/dead-letter safety, Android backup/migration/atomic import.
- \`PACK-QUICK\`: static checks and selected deterministic unit tests only after measured runtime and dependency graph are known. No arbitrary omission of critical tests.
- \`PACK-RELEASE\`: full applicable platform packs plus separately evidenced real-device backup/restore, production-like D1/Worker integration, security/recovery, and owner-approved staging checks. It cannot be marked complete from local SQLite alone.
- These are logical membership rules only. No manifest files, selectors, runners, CI configuration, or test executions have been created. Exact command/commit/environment/evidence capture must be implemented before a pack is considered executable.


## VER-TEST-PACKS-0001 — Materialized local test-pack selectors and runner (2026-12-26)

### Files
- `TEST_PACKS/netcards-test-packs.json`: canonical pack selector definitions, source register reference, audited Android/Backend branch+SHA pins, command lists, exclusions, and manual gates.
- `TEST_PACKS/Invoke-NetCardsTestPack.ps1`: Windows local runner; verifies clean working trees, exact branch and full SHA, captures command logs and JSON/text summaries. It never fetches, switches, resets, cleans, commits, or pushes application repositories.
- `TEST_PACKS/README.md`: usage, limitations, safety behavior, and exit-code semantics.

### Pack status and scope
| Pack | Implemented scope | Important limitation |
|---|---|---|
| PACK-QUICK | Backend `npm run check` only | Static check; no behavioral tests. |
| PACK-ANDROID | Existing exact-SHA Android helper | Runs JVM/Robolectric suite + debug build; instrumentation, physical Drive roundtrip, and Room schema review remain manual. |
| PACK-BACKEND | `npm run check`, `npm test`, and all four standalone Python scripts | No `npm ci`: the audited package has no dependencies and no lockfile. `npm test` alone is incomplete. Real D1/Worker behavior remains outside local SQLite coverage. |
| PACK-DATABASE | Android + Backend database-related ID selectors | Currently executes full platform suites as a safe superset; no per-ID filtering. |
| PACK-CONTRACT | Backend contract-related ID selectors | Currently executes full Node test suite as a safe superset. |
| PACK-CRITICAL | Critical Android + Backend ID selectors | Currently executes full platform suites as a safe superset. |
| PACK-RELEASE | Manual release acceptance checklist | Intentionally non-executable and BLOCKED pending external gates and owner approval. |

### Canonical-ID boundaries
- Pack membership is expressed as selectors over the existing `NC-AND-*` / `NC-BE-*` IDs; the register remains the source of truth.
- `NC-BE-WEBHOOK-002` remains excluded from runnable membership pending source-history mapping adjudication.
- `NC-AND-SMOKE-003` remains a device/emulator instrumentation gate and is not covered by the local Android helper.
- Runner output classifies command/pack status only. Individual Test IDs deliberately remain `NOT_INDIVIDUALLY_CLASSIFIED` until machine-readable Gradle/Node/Python evidence is reliably mapped to each canonical ID.
- Database/Contract/Critical packs run broader suites than their selectors. A pack-level result must not be represented as individual Test ID results.

### Exact audited source pins
- Android: `android/room-v2-backup-v3` @ `f1879b8a9c546558656cc0192185dd039d42e8ae` (live PR #3 head, rechecked 2026-12-27).
- Backend: `feat/backend-reconcile-gravity-2026-12-26` @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf` (live PR #7 head, rechecked 2026-12-26).

### Validation status
- Manifest and PowerShell runner source written on the Governance PR branch.
- PowerShell syntax/runtime validation: NOT RUN (PowerShell unavailable in authoring environment).
- Android/Backend builds and tests: NOT RUN.
- No CI, no test execution, no application source changes, no merge, deployment, or WhatsApp send.


### Implementation correction — Backend workspace and dependency setup
- Verified the actual package path is `backend/package.json`, not repository root. All Backend manifest commands now execute with working directory `backend/`; Python paths are relative to that directory.
- Verified `backend/package.json` declares no dependencies and `backend/package-lock.json` is absent. The manifest therefore does NOT run `npm ci`; it invokes the declared Node check/test scripts and four standalone Python scripts directly.
- Runner now records PowerShell, OS, Git, Node, npm, Python launcher/interpreter, and Java version metadata where available.
- Android helper path was verified at the pinned Android branch. PowerShell execution remains NOT RUN.


### ID attribution clarification
- `NC-BE-WEBHOOK-002` is not used as a canonical ID-level PASS claim until source-history review resolves the mismatch. This does NOT remove or skip the corresponding current Node test declaration: full `npm test` still executes all current test declarations.
- `NC-AND-SMOKE-003` is excluded from the Android JVM helper because it is an instrumentation/device test; it remains a separate device/emulator gate.


## Backend PR #7 — META_4 retry fixture correction (2026-12-26)

- Reviewed live PR #7 at head `4a92c0f4b066a68b6a16e009a2f3691b853363bf` and fetched exact source for `backend/src/whatsapp_cloud_api.js`, `backend/src/outbound_dispatcher.js`, and `backend/test/outbound_dispatcher.test.js`.
- Production Cloud API classifies HTTP 429 as retryable via `isRetryableStatus(429)`; the dispatcher intentionally propagates `error.retryable` to the persisted failure record.
- The dispatcher test fixture threw a plain Error carrying `status: 429` and `providerCode: 4`, but omitted `retryable: true`. This made the fixture inconsistent with the production Cloud API error contract.
- Corrected only the test fixture to include `retryable: true` and `outcomeUnknown: false`; no production code, retry policy, database logic, or send behavior changed.
- Backend commit: `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; updated test file blob: `e28f2dd3344fffd1394e630690eef2732416195e`.
- Test execution after correction: NOT RUN. The earlier 77-test output remains a historical failed run from a local working copy with no attributable commit SHA; it is not evidence of a pass or of PR #7 behavior.
- Classification: SOURCE REVIEW COMPLETE / TEST FIX COMMITTED / RERUN REQUIRED.


## Owner-directed deferral of all test execution — 2026-12-26

- All test execution is deferred until **2026-12-27** by owner instruction.
- Applies to every pack: PACK-QUICK, PACK-ANDROID, PACK-BACKEND, PACK-DATABASE, PACK-CONTRACT, PACK-CRITICAL, plus all manual/device/release verification gates.
- Until then, do not run unit, integration, concurrency, database, security, build, schema-generation, backup/restore, device, or other verification tests. Read-only source/governance review may continue where it does not execute tests.
- Status remains NOT RUN / DEFERRED, not PASS or FAIL. Tomorrow, execute only through the approved Test Packs process after checking exact SHAs, branch identity, clean trees, evidence location, and blockers.
- No automatic schedule was created; explicit operator initiation is required. GitHub Actions remain prohibited; CircleCI remains unauthorized.


## AUDIT-MASTER-001 Phase 0 — fresh source inventory (2026-12-26)

### Exact source snapshots
- Android legacy `main`: `1a73065e1c480bf416fd1041f95e023f4c814473`; proposed PR #3 head: `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Backend default `master`: `2d0faa8c7a82b5f86ad0af72635d300bb37b7b3a`; protected Gravity integration base: `7651def287e6d3d41fdab966d69f441c54a66dec`; proposed PR #7 head: `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Governance PR #3 head at start of this inventory: `610cb1b9269cea424acfb8cf35ecfc5189a7829a`.

### Static inventory (not execution evidence)
- Android PR #3 tree: 122 entries / 83 blobs; one app module; 12 Kotlin test source files with 49 `@Test` declarations counted statically. Room v2 migration is defined in `CardsDatabase.kt`; KSP schema export is configured. The PR3 manifest still has no INTERNET permission; Android-to-D1 sync remains unimplemented. The repository tree has wrapper properties but no Gradle wrapper scripts/JAR. No Android build, tests, or schema generation were run.
- Backend PR #7 tree: 58 entries / 52 blobs; migrations `0001` through `0006`; 15 Node `*.test.js` files, four standalone Python regression scripts, and one SQLite harness helper. `backend/package.json` defines `check`, `test`, and four Python-related scripts; it declares no dependencies and no `package-lock.json` exists. `wrangler.toml.example` is present; no deployed Worker/D1 state was inspected. Worker entrypoint `backend/src/index.js` exports `fetch` only; no `scheduled()` or Queue consumer export is present in that entrypoint. No tests/build/deploy were run.
- No authorized local checkout was available for either app repository; local dirty/uncommitted state is UNKNOWN and was not inferred from GitHub.

### Live PR and branch map
- Android PR #1: `9693945b02ab85388ac6feb5e5f5689145f71c2c`, base `main` `1a73065e1c480bf416fd1041f95e023f4c814473`, 6 commits ahead / 0 behind.
- Android PR #2: `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`, base recorded as PR #1 SHA `14b20cfe5886673734fb709a867ea0d7b47d9a47`; comparison against current PR #1 head shows divergence: 16 ahead / 1 behind.
- Android PR #3: `7955e4f404614825311d8173f2d07cc827ab6bdf`, base PR #2 head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`, 32 ahead / 0 behind; 19 changed files. PR description contains stale head `b25841766ae917a8840995db3d8c672df879ab6e` and stale ahead count 28.
- Android branch `audit-and-safety-fixes` at `3052a55618b46377250110e875469a73c63ab78f` is 7 commits ahead of `main`, has no PR in the all-state PR inventory, and contains `.circleci/config.yml`; classify as unlinked/orphan candidate for later review only. Do not delete or run CircleCI.
- Backend PR #1: `0241f9f80dd8db3fe72140e7915f9346b8f5cf17`, base `master`, 6 ahead / 0 behind.
- Backend PR #2: `06a85e7af466cac66f5ba05563555416c1b1460b`, base recorded at `5b675bc3d4004d9a92ad28ece013ffae5425e230`; current PR #1→PR #2 comparison diverges 28 ahead / 4 behind.
- Backend PR #3: `d297f1017351e26f471a3eaf73c09cd463803d69`, base recorded at `6c29994b233452366ae9940c855f3cd3c1f024e4`; current PR #2→PR #3 comparison diverges 16 ahead / 1 behind.
- Backend PR #4 `a82413d04b951d23a8cfd1b5e0dbe37196f30b44` and PR #5 `185117efd212a9724ac0bb4c11bddfb15ba737fd` are parallel children of an earlier PR #3 ancestor `a594b432879fb6fd29ed3e57eabfd5bb35e58473`, not the current PR #3 head.
- Backend Gravity integration branch remains present at `7651def287e6d3d41fdab966d69f441c54a66dec`, 8 ahead / 0 behind `master`; it is 6 ahead / 43 behind current PR #3 and must remain preserved under APR-0006/DEC-0006.
- Backend PR #6 is a parallel branch from `master` at `51e29a9521d11f2718cbe4610a00d6f99da2d739` (5 ahead / 0 behind master); it is not the PR #1→#2→#3 chain.
- Backend PR #7: `4a92c0f4b066a68b6a16e009a2f3691b853363bf`, based directly on the Gravity integration SHA `7651def287e6d3d41fdab966d69f441c54a66dec`, 27 ahead / 0 behind, 23 changed files.
- Governance PR #3 remains Draft/open/unmerged; no PR or branch state was changed by this inventory.

### Discrepancies and dispositions
- Corrected the stale Backend pack pin from `91acf555586811e5f3e876147e3f28ee70bb8516` to the live PR #7 head `4a92c0f4b066a68b6a16e009a2f3691b853363bf`; corrected the Android test-register pin to live PR #3 head `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Corrected the stale PACK-BACKEND summary that said `npm ci`; actual package has no dependencies and no lockfile, and the runner correctly does not invoke `npm ci`.
- Corrected the stale PR #7 source-review reference SHA in this register. PR descriptions themselves were not edited; their stale summary text remains a documentation discrepancy.
- Existing risks for missing Dispatcher trigger, customer issuance flow, encryption wiring, key lifecycle, webhook recovery, and D1 concurrency remain open; Phase 0 did not close or reclassify them as verified fixes.
- All seven test packs and manual gates remain NOT RUN / DEFERRED until 2026-12-27. This inventory ran no tests, builds, CI, deployments, live D1 operations, or WhatsApp sends.

### Phase 1 gate
Phase 0 inventory is complete. Phase 1 (architecture and end-to-end data/control-flow tracing) is NOT STARTED and requires owner direction. No application repository, test source, migration, PR, branch, or deployment state was changed.


## Phase 2 Android deep-audit coverage gaps — proposed only (2026-12-26)
The following test responsibilities were identified from Phase 2 source review. These are **PROPOSED lifecycle entries**, not implemented test methods and not execution results. They must be mapped to the existing layered suite before adding duplicate tests. All remain NOT RUN / DEFERRED.

| Test ID | Layer / Component | Proposed responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-TRASH-001 | Database/Transaction | Soft-delete then restore one ISSUED card; preserve ISSUED status and issuedAt, never reopen as AVAILABLE; also confirm AVAILABLE remains AVAILABLE. | AUD-AND-004 | IMPLEMENTED / NOT RUN |
| NC-AND-TRASH-002 | Database/Recovery | Restore all mixed AVAILABLE/ISSUED trash rows and preserve each pre-trash status. Injected-failure rollback coverage remains outstanding. | AUD-AND-004 | PARTIAL / NOT RUN |
| NC-AND-UNDO-001 | Database/Transaction | Local undo changes only an ISSUED row to AVAILABLE and returns zero affected rows for non-ISSUED cards. | AUD-AND-002 | IMPLEMENTED / NOT RUN |
| NC-AND-AUTH-005 | Security/Recovery | PIN-enabled app backgrounds and resumes according to the approved lock policy; no unlocked state survives beyond the policy timeout. | AUD-AND-005 | PROPOSED |
| NC-AND-AUTH-006 | Security/Recovery | Activity/process saved-state restoration cannot bypass the PIN gate. | AUD-AND-005 | PROPOSED |
| NC-AND-IMPORT-005 | Component/Boundary | Text import enforces documented byte/row limits during streaming and rejects oversized/malformed input without unbounded allocation. | AUD-AND-006 | PROPOSED |
| NC-AND-BACKUP-010 | Component/Performance | Maximum supported backup export/restore keeps crypto and JSON processing off Main and remains responsive. | AUD-AND-007 | PROPOSED |
| NC-AND-DB-012 | Database/Transaction | Full reset is atomic; injected failure leaves either the complete pre-reset inventory or the complete reset state, never a partial state. | AUD-AND-008 | PROPOSED |

No test source, selector, pack command, or test result was changed by registering these proposals. Before implementation, inspect existing test files and IDs to avoid overlap, then obtain the appropriate owner authorization for any behavior-affecting remediation.

### Phase 4 first Android inventory-integrity wave — 2026-12-26
- Test source file: `app/src/test/java/com/example/cardsmanager/data/CardsRepositoryTrashRobolectricTest.kt`.
- `NC-AND-TRASH-001`: source cases written for ISSUED restore with timestamp preservation and AVAILABLE restore; NOT RUN.
- `NC-AND-TRASH-002`: mixed restore-all state preservation case written; injected-failure rollback case is still outstanding; PARTIAL / NOT RUN.
- `NC-AND-UNDO-001`: guarded local undo and affected-row behavior source case written; NOT RUN.
- No test result is PASS. No test/build/CI command was executed. Test execution remains separately authorized only.

### Android administrator PIN export gate — APR-0010
| Test ID | Layer / Component | Proposed responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-EXPORT-001 | UI/Security | Export opens share chooser only after correct PIN; wrong PIN, cancel, and missing PIN never invoke sharing. | APR-0010 / AUD-AND-003 | PROPOSED / NOT RUN |
| NC-AND-EXPORT-002 | UI/Security | Changing an existing PIN requires successful verification of the current PIN; initial PIN setup remains possible. | APR-0010 | PROPOSED / NOT RUN |
- No tests were added or executed for this PIN gate in this change. The above cases are registered as proposed coverage; no PASS is claimed.

### APR-0010 export payload handoff regression
| Test ID | Layer / Component | Proposed responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-EXPORT-003 | UI/Security | After warning confirmation and correct PIN, the exact pending export payload is shared once; cancel, wrong PIN, or missing PIN clears it and never invokes the share helper. | APR-0010 / AUD-AND-003 | PROPOSED / NOT RUN |

### APR-0011 — Android Room password encryption and migration (all NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-CRYPT-001 | Database/Migration | Upgrade Room v1→v2→v3; preserve category/card IDs, stable UUIDs, relationships, status, timestamps and all credential values. | AUD-AND-001 / APR-0011 | IMPLEMENTED / NOT RUN |
| NC-AND-CRYPT-002 | Database/Recovery | Inject encryption/key-provider failure during v2→v3; migration rolls back to v2 with every original plaintext row and schema intact. | AUD-AND-001 / APR-0011 | IMPLEMENTED / NOT RUN |
| NC-AND-CRYPT-003 | Security/Storage | New and migrated Room password values are BLOB ciphertext; normal database and post-migration WAL/free-page cleanup do not retain searchable plaintext. | AUD-AND-001 / APR-0011 | IMPLEMENTED / NOT RUN |
| NC-AND-CRYPT-004 | Security/Cryptography | AES-GCM uses randomized nonces; modified ciphertext and a wrong key fail closed. | AUD-AND-001 / APR-0011 | IMPLEMENTED / NOT RUN |
| NC-AND-CRYPT-005 | Security/Integrity | Moving one card's ciphertext to a different stable UUID is rejected by the per-card AAD/identity check. | AUD-AND-001 / APR-0011 | IMPLEMENTED / NOT RUN |
| NC-AND-CRYPT-006 | Component/Backup | Encrypted backup v3 export/restore across different installation keys and explicit legacy v2 import remain compatible; imported credentials are re-encrypted under the destination local Keystore key. | AUD-AND-001 / APR-0011 | EXISTING COVERAGE / NOT RUN |
| NC-AND-CRYPT-007 | Performance/Recovery | Measure migration time, memory, disk-space headroom and backup/restore behavior at the maximum supported inventory on a physical device. | AUD-AND-001 / APR-0011 | PROPOSED / NOT RUN |
| NC-AND-CRYPT-008 | Device/Key lifecycle | Verify upgrade persistence, app reinstall/key-loss recovery from encrypted portable backup, and device-specific Android Keystore behavior. | AUD-AND-001 / APR-0011 | PROPOSED / NOT RUN |

- Test source is written for NC-AND-CRYPT-001 through NC-AND-CRYPT-005. NC-AND-CRYPT-006 maps to existing BackupManagerRobolectricTest coverage plus a new cross-installation-key backup/restore test; tests use isolated test key providers.
- No tests, builds, schema generation, CI, or device runs were executed. All statuses remain NOT RUN; no PASS is claimed.
- Before release, require a pre-upgrade encrypted portable backup with a verified restore, generated Room schema review, exact-SHA test evidence, physical-device migration and restore, and independent Android/DB/Security/QA review.

### APR-0011 independent-review follow-up tests (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-CRYPT-009 | Database/Migration | Migrate at least 257 cards across two keyset batches; assert exact IDs, UUIDs, category references, names, plans, statuses, timestamps and decryptability. | REV-AND-003 / APR-0011 | REQUIRED / NOT RUN |
| NC-AND-CRYPT-010 | Database/Startup | Fresh Room database creation does not perform legacy plaintext cleanup/VACUUM; existing v2→v3 migration still performs checkpoint and cleanup exactly once. | REV-AND-001 / APR-0011 | REQUIRED / NOT RUN |
| NC-AND-CRYPT-011 | Database/Failure | Simulate checkpoint busy/failure after migration and verify the documented startup/recovery behavior without data loss or silently claiming cleanup. | REV-AND-001 / APR-0011 | REQUIRED / NOT RUN |
| NC-AND-CRYPT-012 | Schema/Build | Run KSP Room schema export at exact SHA; review v3 JSON and verify migration SQL/schema identity. | REV-AND-002 / APR-0011 | REQUIRED / NOT RUN |

- No tests/build were run as part of this review. All rows remain NOT RUN.

### APR-0011 exact-SHA verification batch — Android source 4d63aef786ef83c2ef2de03a64f867e3d2820cad
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-CRYPT-009 | Database/Migration | Migrate 257 cards across two keyset batches and verify all IDs, stable UUIDs, category refs, names, passwords, plans, statuses and timestamps. | REV-AND-003 / APR-0011 | SOURCE ADDED / NOT RUN |
| NC-AND-CRYPT-010 | Database/Startup | Verify fresh database onCreate marks legacy cleanup complete and does not invoke the old-data cleanup path; upgraded legacy database still runs cleanup once. | REV-AND-001 / APR-0011 | SOURCE ADDED / NOT RUN |
| NC-AND-CRYPT-011 | Database/Failure | Verify WAL checkpoint busy/failure is fail-closed and recoverable without data loss or falsely marking cleanup complete. | REV-AND-001 / APR-0011 | REQUIRED / NOT RUN |
| NC-AND-CRYPT-012 | Schema/Build | Run KSP schema generation, inspect Room v3 JSON and validate schema/migration alignment. | REV-AND-002 / APR-0011 | SCRIPT PREPARED / NOT RUN |

- Windows batch: `.scripts/verify-room-v2-backup-v3.ps1 -ExpectedCommitSha 4d63aef786ef83c2ef2de03a64f867e3d2820cad`
- The script requires the exact branch and SHA, clean worktree and project's Gradle version; runs KSP, unit/Robolectric tests and assembleDebug; stores evidence and generated schemas outside the repo.
- Script itself is NOT PowerShell-validated. No Gradle command or test has been run. All results remain NOT RUN.


## APR-0012 — test execution explicitly excluded (2026-12-27)
- Owner authorized source remediation but explicitly excluded all tests. No test, build, KSP/schema generation, CI, PowerShell execution, device validation, or runtime check was run for the source commits below.
- Android source head: d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd.
- Backend source head: 4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c.
- All affected test cases retain status NOT RUN / DEFERRED. Source-level review is not test evidence and must not be promoted to PASS or VERIFIED.


### TASK-0022 — Android history database-side filtering (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-HIST-001 | Database/Query | Verify issued-card search and optional category filter are applied by Room SQL; category A results exclude category B, blank search still respects category, and AVAILABLE rows never appear. | TASK-0022 / RISK-AND-HISTORY-LIST-SCALING-001 | SOURCE ADDED / NOT RUN |

- Test source: `app/src/test/java/com/example/cardsmanager/data/CardsDaoRobolectricTest.kt`, method `searchIssuedCards_appliesSearchAndCategoryFilterInDatabase`.
- Android source SHA: `5ebc35c5d3680295511a6455f82dcc6f66c983b6`.
- Required verification: Room/KSP query compilation; execute NC-AND-HIST-001; verify HistoryViewModel updates on search and category changes; verify ordering when issuedAt ties; compare blank-query behavior with the previous all-issued behavior. All NOT RUN.
- Broader list scalability tests for category list, Trash, and unfiltered history remain proposed/required after paging design. No PASS is claimed.


### TASK-0023 — Compose stable lazy-list keys (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-UI-LIST-001 | UI/Compose | Verify stable item identity across insert/delete/status changes for category, category-card, history-filter, issued-history and Trash lazy lists; ensure row actions still target the correct database ID. | TASK-0023 / RISK-AND-HISTORY-LIST-SCALING-001 | REQUIRED / NOT RUN |

- Source files: `CategoriesScreen.kt`, `HistoryScreen.kt`, `TrashScreen.kt`.
- Android source SHA: `4d6854fee2386cfb40279cee5f625a81a891e3cd`.
- No UI test/build/performance run. Stable keys are a source-level optimization only; no measured benefit is claimed.


### TASK-0024 — progressive bounded Android lists (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-LIST-PAGE-001 | Database/Query | Verify category, Trash and issued-history queries honor LIMIT while independent count queries report the complete matching set; verify ordering remains stable and increasing LIMIT exposes the next ordered rows. | TASK-0024 / RISK-AND-HISTORY-LIST-SCALING-001 | SOURCE ADDED / NOT RUN |
| NC-AND-LIST-PAGE-002 | UI/Compose | Verify initial 100 rows, load-more increments, count labels, search/category reset, and Room updates after insert/delete/restore; ensure bulk restore/empty Trash/export still affect the full intended set. | TASK-0024 / DEC-0008 | REQUIRED / NOT RUN |

- DAO source cases: `CardsDaoRobolectricTest.searchIssuedCards_appliesSearchAndCategoryFilterInDatabase` and `categoryAndTrashQueriesRespectLimitsWithoutTruncatingTheirCounts`.
- Android source SHA: `dfe34481a2568026264f25c3f63255db8dde326c`.
- No test, build, KSP, Compose UI, performance or device run. All results remain NOT RUN.


### TASK-0025 — Android import/export responsiveness and credential gate (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-IMPORT-UI-001 | UI/Responsiveness | Verify text parsing runs off Main for pasted and file imports; verify large valid/invalid inputs do not block Compose interaction or trigger ANR. | TASK-0025 / RISK-AND-IMPORT-EXPORT-RESOURCE-001 | REQUIRED / NOT RUN |
| NC-AND-EXPORT-PIN-004 | Security/UI | Verify pending export state contains only category/export metadata before PIN; no credential query/decryption/formatting occurs before successful PIN; cancel/wrong/missing PIN never invokes share; correct PIN fetches the complete intended export once. | TASK-0025 / APR-0010 | REQUIRED / NOT RUN |
| NC-AND-EXPORT-RESOURCE-001 | Performance/Memory | Measure full-set export peak heap and latency at supported inventory sizes; confirm generation occurs off Main and remains complete. | TASK-0025 / RISK-AND-IMPORT-EXPORT-RESOURCE-001 | PROPOSED / NOT RUN |
| NC-AND-BACKUP-RESOURCE-001 | Performance/Recovery | Measure backup v3 export/restore peak heap, allocation and latency at maximum supported inventory; validate fail-closed behavior at byte/card limits and restore compatibility. | TASK-0025 / RISK-AND-IMPORT-EXPORT-RESOURCE-001 | PROPOSED / NOT RUN |

- Android source SHA: `bd4a9567adaaaeb884c247edf4b4575f8fa7f8ed`.
- No tests/build/KSP/CI/PowerShell/runtime/performance/device checks were run. All rows remain NOT RUN; test authorization remains false.


### TASK-0026 — bounded lazy text import parser (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-IMPORT-BOUNDS-001 | Component/Parser | Verify lazy line iteration, first-line header/BOM behavior, delimiter compatibility, and rejection at 100,001 lines, a line over 64 KiB, and text over the configured character cap. | TASK-0026 / RISK-AND-IMPORT-EXPORT-RESOURCE-001 | REQUIRED / NOT RUN |
| NC-AND-IMPORT-REPLACE-002 | Database/Failure | For over-limit input in replace mode, verify parser failure is reported and no AVAILABLE stock is deleted or changed; append mode also performs no partial insert on parser-bound failure. | TASK-0026 / RISK-AND-IMPORT-EXPORT-RESOURCE-001 | REQUIRED / NOT RUN |

- Android source SHA: `7ce38914b863890b465471e28e0c982c0ad8c01c`.
- No tests/build/KSP/CI/PowerShell/runtime/performance/device checks were run. All rows remain NOT RUN; test authorization remains false.

### TASK-0027 — pasted backup classification guard (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-BACKUP-UI-001 | Unit/Security/Input Guard | `BackupManagerRobolectricTest::pastedBackupClassification_rejectsOversizedEnvelopeBeforeJsonParsing` rejects text above 14 MiB before JSON parsing and still recognizes malformed encrypted-envelope markers so they cannot silently fall back to legacy plaintext. Main-dispatcher behavior remains source-reviewed, not proven by this unit test. | TASK-0027 / RISK-AND-IMPORT-EXPORT-RESOURCE-002 | ACTIVE / NOT RUN |

- Android source SHA: `0bb14b6ca7b42daa32643c2ecb0dd243149c8eb8`.
- No tests, build, KSP, CI, PowerShell, runtime, performance or device checks were run. Test authorization remains false.

### TASK-0028 — Webhook quarantine recovery (NOT RUN / NOT IMPLEMENTED)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-BE-WEBHOOK-RECOVERY-001 | Integration/Idempotency | Verify expired PROCESSING event takeover uses CAS fencing and an old worker token cannot commit event, conversation, audit or delivery-status side effects after lease takeover. | TASK-0028 / RISK-BE-WEBHOOK-RECOVERY-0001 | REQUIRED / NOT RUN |
| NC-BE-WEBHOOK-RECOVERY-002 | Operations/Recovery/Security | Verify FAILED and RECEIVED events are inspectable only through redacted admin output; recovery requires event-type-specific proof of no committed side effects, a fresh token, immutable audit, and explicit non-replay of ambiguous outbound events. | TASK-0028 / RISK-BE-WEBHOOK-RECOVERY-0001 | PROPOSED / NOT RUN |

- Backend source SHA reviewed: `5914d547c4c70ed7f1a74bc6c95ff2a7dd08a6ca`.
- No recovery implementation or test execution is claimed. Tests remain NOT AUTHORIZED.

### TASK-0029 — redacted Webhook event inspection (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-BE-WEBHOOK-INSPECT-001 | Integration/API/Security | `webhook_idempotency_integration.test.js::admin webhook event inspection is authenticated, bounded, and redacts raw payload` verifies Bearer admin auth, status allow-list, 500→100 cap, event metadata/hash, and omission of raw payload/customer text. | TASK-0029 / RISK-BE-WEBHOOK-RECOVERY-0001 | ACTIVE / NOT RUN |

- Backend source SHA: `6efc96dd9dac71dce81d61e6a78aecbc9fb1d4f7`.
- No tests, build, CI, D1 runtime or Worker checks were run. Test authorization remains false.


### TASK-0030 — Exact test-source placement and pack attribution (NOT RUN)
- Android test source: `app/src/test/java/com/example/cardsmanager/data/BackupManagerRobolectricTest.kt`.
- Backend test source: `backend/test/webhook_idempotency_integration.test.js`.
- Canonical IDs remain in this register only; PACK-ANDROID/PACK-BACKEND/PACK-DATABASE/PACK-CONTRACT/PACK-CRITICAL are selectors, not duplicate test definitions.
- New/updated cases are included by existing platform globs. `NC-BE-WEBHOOK-INSPECT-001` is explicitly added to PACK-CRITICAL.
- Android exact SHA: `0bb14b6ca7b42daa32643c2ecb0dd243149c8eb8`; Backend exact SHA: `6efc96dd9dac71dce81d61e6a78aecbc9fb1d4f7`.
- All execution results remain NOT RUN; testsAuthorized=false.

### TASK-0031 — Unmatched provider delivery-status quarantine regression (NOT RUN)
- Source: Backend PR #7, `backend/src/index.js` and `backend/test/webhook_idempotency_integration.test.js`.
- Behavior changed: when `applyDeliveryStatus` returns `not_found`, the webhook event now enters the existing FAILED quarantine path instead of being marked PROCESSED. No automatic replay or outbound resend is introduced.
- Test ID: `NC-BE-STATUS-006`.
- Backend source SHA: `21bff48cb6d245eb133817fcf285eea95a74a9b4`.
- Expected behavior is source-defined only; test NOT RUN. No PASS claimed.

### TASK-0032 — quarantined delivery-status reconciliation (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-BE-STATUS-007 | Integration/API/Idempotency/Recovery | webhook_idempotency_integration.test.js: admin reconciles a quarantined delivery status only after its outbound target exists; verifies exact FAILED event matching, no change while target absent, monotonic status reconciliation, event completion/audit, no resend, and repeat-call rejection. | TASK-0032 / RISK-BE-WEBHOOK-RECOVERY-0001 | ACTIVE / NOT RUN |

- Backend source SHA: 6c30b6de11100348c1d46c83edbfad15c89c7c57.
- Metadata reconciliation only; no Webhook replay or WhatsApp call. Tests/build/CI/D1/Worker runtime checks remain NOT RUN; testsAuthorized=false.

### TASK-0033 — provider timestamp range guard (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-BE-STATUS-008 | Unit/Normalization/Failure | delivery_status.test.js verifies malformed and finite-but-out-of-range timestamps normalize to null without throwing, while the provider status remains available for processing. | TASK-0033 / Webhook status normalization | ACTIVE / NOT RUN |

- Backend source SHA: e06554b6dd0bd33d7ea50bd0be897d4ddc1bad40. No test execution; testsAuthorized=false.

| NC-BE-WEBHOOK-RECOVERY-003 | Integration/Recovery/Ordering | webhook_idempotency_integration.test.js verifies a later committed conversation event blocks recovery even if the session last_event_id still points to an older event. | TASK-0034 / Webhook ordering | ACTIVE / NOT RUN |
- NC-AND-BACKUP-IO-001 latest Android SHA after test-class placement correction: 72a20a5cb0cf0b4a9ffb3fff8079d1eddd59ae2c. Source only / NOT RUN.

- Android BackupDocumentIO final source cleanup removed an unused import; latest Android source SHA: 3a2bfef0b214b2c1d45ab8fffaeacc5f9c17c57e. No verification executed.

| NC-AND-BACKUP-IO-002 | Android/Room/Backup/ResourceGuard | BackupManagerRobolectricTest.kt verifies getBackupSnapshotWithinLimits rejects a card-count limit before returning a snapshot and leaves inventory unchanged. | TASK-0036 / Backup memory preflight | ACTIVE / NOT RUN |
- Android source SHA: 875b8f949b9ab7f2c7faa1d29259059a0e7086bb. No build/Room/Robolectric verification.

| NC-AND-BACKUP-IO-003 | Android/Backup/Restore/ResourceGuard | BackupManagerRobolectricTest.kt verifies restore rejects an envelope exceeding MAX_ENVELOPE_CHARS before parsing or modifying inventory. | TASK-0037 / Restore byte preflight | ACTIVE / NOT RUN |
- Android source SHA: 1c56ba6145a77685df674b598fc6f16d19f6175d.

 
## TASK-0041 — Test harness integrity audit (not a new application Test ID)
- Reviewed Android helper scripts/verify-room-v2-backup-v3.ps1 and found a duplicate appended script body containing a stale hard-coded SHA. Removed the duplicate and corrected the EvidenceRoot path containment check.
- This is a test-harness source repair, not a new application test responsibility; no canonical Test ID was created to avoid duplicating test definitions.
- Helper execution remains NOT AUTHORIZED / NOT RUN. It would invoke KSP schema generation, Android JVM/Robolectric tests, and assembleDebug. No PowerShell parser/runtime validation or device test has occurred.
- Audited Android head updated to 9831876a8ab04e560deb8bc9b2f7a635dc9f70a3. Existing Android tests remain WRITTEN / NOT RUN unless separately evidenced.

 
### TASK-0042 — Room schema evidence classification (test-harness integrity; no new Test ID)
- Corrected helper reporting: existing schema JSON is no longer labelled generated after a failed KSP task. Failed KSP or missing schema output is explicitly UNVERIFIED.
- No application Test ID added; this changes evidence classification in the runner, not an application behavior test.
- Helper remains NOT RUN / NOT AUTHORIZED. No KSP, PowerShell, test, build, CI, or device evidence exists.

### TASK-0043 — Strict UTF-8 decoding for encrypted backup restore (NOT RUN)
| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-BACKUP-CRYPTO-001 | Android/Crypto/Backup/Integrity | `BackupCryptoRobolectricTest.kt::decrypt_rejectsAuthenticatedMalformedUtf8InsteadOfReplacingBytes` verifies that a valid AES-GCM authentication tag does not permit malformed UTF-8 plaintext to be silently replacement-decoded; decrypt must reject it. | TASK-0043 / RISK-AND-BACKUP-UTF8-001 | ACTIVE / NOT RUN |

- Android source SHA: `4542c4db8fa3a7681c1ae0ba3b48c0eade294036`. Test source added only; no build or execution. testsAuthorized=false.

### TASK-0044 — Whole-card integrity and stock reconciliation requirements
- Owner-approved acceptance criteria added to FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md: PLAN-016 whole-card tuple integrity/no field mixing; PLAN-017 atomic issue + state transition + order/audit linkage; PLAN-018 exact remaining-stock reconciliation from card states/ledger; PLAN-019 replay/concurrency cannot deliver the same card tuple twice.
- These are feature acceptance criteria, not evidence of implementation or test execution. No test source was added and no tests were run.
- Lifecycle: SPECIFICATION APPROVED / IMPLEMENTATION BLOCKED / TESTS NOT RUN.

### TASK-0049 — Keystore-authenticated PIN attempt-state integrity (SOURCE ONLY / NOT RUN)
- Added `PinAttemptStateMac` and `AndroidKeystorePinAttemptStateMac` using a non-exportable Android Keystore HMAC-SHA256 key under a dedicated alias, separate from the card-password AES key.
- `SettingsRepository` now authenticates a versioned fixed-format record containing failure count, monotonic cooldown deadline, boot count and sequence. Record + MAC + removal of unsigned TASK-0048 fields are committed atomically in SharedPreferences.
- Missing/modified record or MAC, or a missing Keystore key with a persisted record, enters a bounded 600-second fail-closed recovery state; it does not silently reset to zero. Failed persistence also arms the existing process-local 600-second fallback, including pre-threshold failures.
- Legacy unsigned state is migrated once. A legacy count at/above threshold or any non-zero legacy deadline is conservatively migrated to a 600-second cooldown.
- Added NC-AND-AUTH-013..016. Existing PIN behavior/call sites and progressive delay tiers remain source-defined; all tests remain NOT RUN.
- Android test source blob: `25198bef9274d207b3206d08698e14bf24d7f17a`; Android head at task checkpoint: `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- Residual: HMAC detects field tampering but cannot distinguish replay of an older correctly signed record; sequence is authenticated but has no rollback-resistant hardware anchor. Root/process instrumentation can still invoke the app's Keystore key. Keystore hardware backing varies by device; clearing both app preferences and the installation key (e.g. full app-data reset/reinstall) is indistinguishable from a fresh install. Four-digit PBKDF2 hash remains vulnerable to offline enumeration. No Keystore runtime, build, tests, CI, PowerShell or device verification was run. NC-AND-AUTH-017 is a device/emulator instrumentation test source, covers missing-key re-creation and non-exportability of the recreated key, and is not executed by the existing local unit-test helper.


### APR-0017 scoped execution attempt — 2026-12-27
- Authorized exact Android SHA: `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- Authorized IDs: NC-AND-AUTH-013..017 only.
- Result: all five BLOCKED / NOT RUN. This runtime has Java 21 and Git, but no Gradle installation, no Gradle wrapper script in the repository root, no Android SDK/android.jar, and no adb/device/emulator. Network DNS resolution for github.com also failed, preventing a clean checkout or toolchain acquisition.
- No test command was launched; no build, CI, CircleCI or GitHub Actions was used. The failure is environmental, not a test assertion failure.
- Retry only after a clean checkout at the exact authorized SHA and a compatible Android SDK/Gradle environment are available; NC-AND-AUTH-017 additionally requires a connected Android device/emulator.


## APR-0018 — scoped Android data-integrity verification batch
- Authorization: APPROVED by owner on 2026-12-27; exact Android SHA `f384d7310b3f9ad43eb4f8cba21e1262532899a0` only.
- Execution result: BLOCKED / NOT RUN. Preflight found Java 21 but no Gradle, no root Gradle Wrapper, no Android SDK, no adb/device/emulator, and no local checkout. No test/build/KSP command was launched. Environment blocker, not test failure.

| Test ID | Scope | Status | Evidence / blocker |
|---|---|---|---|
| NC-AND-CRYPT-001 | Room v1→v2→v3 data preservation | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-002 | Migration rollback on encryption failure | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-003 | Encrypted BLOB / plaintext cleanup | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-004 | AES-GCM tamper and wrong-key rejection | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-005 | Card UUID/AAD substitution rejection | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-006 | Cross-install portable backup compatibility | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-009 | 257-card migration batch boundary | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-010 | Fresh DB vs legacy cleanup path | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-CRYPT-011 | WAL checkpoint busy/failure recovery | BLOCKED / NOT RUN | No Gradle/SDK/checkout; exact test-source presence not independently confirmed |
| NC-AND-CRYPT-012 | KSP Room schema generation/review | BLOCKED / NOT RUN | No Gradle/SDK/checkout; generated schema absent in reviewed branch snapshot |
| NC-AND-BACKUP-IO-001 | Backup document I/O boundaries and UTF-8 | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-BACKUP-IO-002 | Transactional backup snapshot count preflight | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-BACKUP-IO-003 | Oversized restore envelope guard | BLOCKED / NOT RUN | No Gradle/SDK/checkout |
| NC-AND-BACKUP-CRYPTO-001 | Authenticated malformed UTF-8 rejection | BLOCKED / NOT RUN | No Gradle/SDK/checkout |

### Physical-device test IDs — defined, not executed
| Test ID | Required scenario | Status |
|---|---|---|
| NC-AND-BACKUP-DEVICE-001 | SAF local save → close/reopen → restore → full inventory comparison | BLOCKED / NOT RUN — no device |
| NC-AND-BACKUP-DEVICE-002 | Google Drive provider save/upload → reopen → restore on another test installation | BLOCKED / NOT RUN — no device/provider session |
| NC-AND-ROOM-DEVICE-001 | Upgrade an isolated Room v2 installation to v3 and compare all records/relations | BLOCKED / NOT RUN — no device |
| NC-AND-BACKUP-DEVICE-003 | Inject restore failure and prove destination DB rollback/no partial writes | BLOCKED / NOT RUN — no device/test harness |
| NC-AND-BACKUP-DEVICE-004 | Picker cancellation and provider read/write failure handling | BLOCKED / NOT RUN — no device |
| NC-AND-OFFLINE-DEVICE-001 | Core local inventory operations remain usable Offline after restore | BLOCKED / NOT RUN — no device |
| NC-AND-KEY-DEVICE-001 | Restore portable encrypted backup on clean test install after source-install Keystore key loss | BLOCKED / NOT RUN — no device |

- These IDs are canonical only in this register. They are not claimed implemented or passed. Do not substitute Robolectric for the physical SAF/Drive/device gates.
- NC-AND-AUTH-013..017 are excluded; no PIN test was repeated.


## TASK-0054 — Android Replace-mode transactional rollback regression (2026-12-31)

| Test ID | Layer / Component | Responsibility | Traceability | Lifecycle |
|---|---|---|---|---|
| NC-AND-IMPORT-REPLACE-001 | Android / Room / Import / Transaction | `CardsDaoRobolectricTest.replaceAvailableCardsBatch_rollsBackWhenInsertFails` forces an insert failure during Replace-mode and verifies the Room transaction rolls back: prior AVAILABLE inventory is restored, prior ISSUED inventory remains untouched, and newly inserted rows do not remain. | TASK-0054 / Replace-mode atomicity | PASS — targeted JUnit execution; broader DAO suite NOT RUN |

- Test execution date: 2026-12-31.
- Android worktree: `C:\Users\ashra\Documents\Codex\NetCardsPP\NetCards_PR2_Task4`.
- Repository base SHA: `7032886170582bc0a4b9f748d14ce508054dd58e`. The tested worktree contained local, uncommitted changes; therefore this result is tied to that local worktree state and is NOT a committed/pushed Git SHA.
- Changed source/test paths in the tested worktree: `app/src/main/java/com/example/cardsmanager/data/CardsDao.kt`, `app/src/main/java/com/example/cardsmanager/data/CardsRepository.kt`, `app/src/test/java/com/example/cardsmanager/data/CardsDaoRobolectricTest.kt`.
- Toolchain reported by the local preflight: Gradle 9.3.1, JDK 21.0.11, Android SDK Platform 36.1 and Build Tools 36.0.0.
- Targeted command: `gradle -p <worktree> --no-daemon --max-workers=1 -Dorg.gradle.jvmargs="-Xmx1536m -Dfile.encoding=UTF-8" -Dorg.gradle.configuration-cache=false --console=plain :app:testDebugUnitTest --tests com.example.cardsmanager.data.CardsDaoRobolectricTest.replaceAvailableCardsBatch_rollsBackWhenInsertFails`.
- Gradle task result: `BUILD SUCCESSFUL`, exit code 0; 38 actionable tasks (20 executed, 18 from cache); reported task duration 13m 34s.
- JUnit evidence: `app/build/test-results/testDebugUnitTest/TEST-com.example.cardsmanager.data.CardsDaoRobolectricTest.xml`; suite reports tests=1, skipped=0, failures=0, errors=0; testcase name exactly matches the target above; testcase time 36.083s. HTML report exists at `app/build/reports/tests/testDebugUnitTest/index.html`.
- Scope limitation: this proves only the named rollback regression on the described local worktree state. The complete `CardsDaoRobolectricTest` class, other Android tests, full build/APK, backup/restore, migration, device behavior and final pre-install audit are NOT RUN / NOT VERIFIED by this result.
- No commit, push, PR update, merge, deployment, production data access or WhatsApp send was performed. No source SHA for the uncommitted diff is claimed.


## TASK-0055 — Android CardsDaoRobolectricTest class execution (2026-12-31)

- Authorization: APR-0022, scoped execution of the complete `com.example.cardsmanager.data.CardsDaoRobolectricTest` class only.
- Preflight: PASS. Worktree `C:\\Users\\ashra\\Documents\\Codex\\NetCardsPP\\NetCards_PR2_Task4`; Detached HEAD confirmed at base SHA `7032886170582bc0a4b9f748d14ce508054dd58e`; exactly the three authorized modified paths were present.
- Gradle command target: `:app:testDebugUnitTest --tests com.example.cardsmanager.data.CardsDaoRobolectricTest`; Gradle 9.3.1, JDK 21.0.11, one worker, `-Xmx1536m`.
- Gradle result: `BUILD SUCCESSFUL`, exit code 0, 38 actionable tasks (1 executed, 37 up-to-date), elapsed 3m 28s.
- JUnit XML: `app/build/test-results/testDebugUnitTest/TEST-com.example.cardsmanager.data.CardsDaoRobolectricTest.xml`; last write time 2026-12-31 09:15:23; tests=9, skipped=0, failures=0, errors=0, suite time=36.619s. HTML report exists at `app/build/reports/tests/testDebugUnitTest/index.html`.
- Individual test results (all PASS):
  - `softDelete_movesCardToTrashAndRestoresIt` — 31.530s.
  - `cascadeDelete_deletesAllCardsInCategory` — 0.582s.
  - `replaceAvailableCardsBatch_rollsBackWhenInsertFails` — 0.944s.
  - `undoDispense_restoresCardToAvailable` — 0.425s.
  - `restoreBackupData_rollsBackAllChangesWhenCategoryReferenceIsInvalid` — 0.315s.
  - `emptyTrash_permanentlyDeletesOnlyTrashCards` — 0.298s.
  - `uniqueConstraint_skipsDuplicateUsernameInSameCategoryCaseInsensitive` — 0.434s.
  - `atomicDispense_marksCardAsIssuedAndSetsTimestamp` — 0.335s.
  - `restoreBackupData_remapsCategoryIdsAndImportsCards` — 0.358s.
- Classification: PASS — all 9 tests in this one DAO test class. This does not establish that all Android tests, the complete application build/APK, migration, backup/restore end-to-end, device behavior, or final pre-install audit passed; those remain NOT RUN / NOT VERIFIED.
- Evidence scope: the test execution used the approved base commit plus the three local uncommitted changes. No commit SHA exists for that diff; this is not a committed branch/PR verification.
- No source, test, Gradle, or Git state was changed by this test run. No commit, push, PR update, merge, CI, device, D1, WhatsApp, or deployment action occurred.
