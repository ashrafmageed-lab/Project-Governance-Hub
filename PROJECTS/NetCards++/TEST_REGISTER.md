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
