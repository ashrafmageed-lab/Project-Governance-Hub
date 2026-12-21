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
