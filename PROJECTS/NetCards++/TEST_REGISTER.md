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


## VER-0001 — GitHub Actions verification (2026-12-21)
> قيد تحقق لاحق يضيف نتيجة التشغيل الفعلية ولا يمحو حالة السجل وقت إنشائه.

### NC-ANDROID
- TEST-0002 / PR #1
- Commit SHA: `14b20cfe5886673734fb709a867ea0d7b47d9a47`
- Workflow: Android CI — Run ID `50719796216`
- Job: `android` — `failure`
- Step `Unit and Robolectric tests`: `failure`
- Step `Assemble debug APK`: `skipped`
- النتيجة: TEST_FAILED. سبب الفشل التفصيلي غير متاح في السجل المستخرج.

- TEST-0004 / PR #2
- Commit SHA: `9942d2c91dc7d3b6d4f0d483cbb0f9d39b6424ca`
- Workflow: Android CI — Run ID `50720454443`
- Job: `android` — `failure`
- Step `Unit and Robolectric tests`: `failure`
- Step `Assemble debug APK`: `skipped`
- النتيجة: TEST_FAILED. سبب الفشل التفصيلي غير متاح في السجل المستخرج.

### NC-BACKEND
- TEST-0003 / PR #1
- Commit SHA: `5b675bc3d4004d9a92ad28ece013ffae5425e230`
- Workflow: Backend CI — Run ID `50717393264`
- Job: `test` — `failure`
- النتيجة: TEST_FAILED. تفاصيل الخطوات/السبب لم تكن متاحة عبر استجابة الوظائف.

- TEST-0005 / PR #2
- Commit SHA: `6c29994b233452366ae9940c855f3cd3c1f024e4`
- Workflow: Backend CI — Run ID `50721003876`
- Job: `test` — `failure`
- النتيجة: TEST_FAILED. تفاصيل الخطوات/السبب لم تكن متاحة عبر استجابة الوظائف.

### ملاحظة تفسيرية
هذه نتائج CI فعلية وليست نتائج نجاح. لا يجوز استنتاج سبب الفشل دون logs تفصيلية. لم يثبت Android APK build في الجولتين لأن خطوة البناء تم تخطيها بعد فشل الاختبارات.
