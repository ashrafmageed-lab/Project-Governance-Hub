# NetCards++ — Owner Approvals

## APR-0001 — اعتماد دستور المشروع
- الحالة: APPROVED
- المرجع: دستور NetCards++ المقدم من المالك.

## APR-0002 — اعتماد الاختبارات المرحلية
- الحالة: APPROVED
- الشرط: ربط كل جولة بـCommit SHA وحفظ النتائج وتصنيف كل اختبار بدقة.

## APR-0003 — اعتماد Project Governance Hub
- الحالة: APPROVED
- النطاق: مستودع مستقل Private وقالب عام ونسخة NetCards++.

## APR-0004 — اعتماد أول Commit تأسيسي
- الحالة: APPROVED
- النطاق: إنشاء أول Commit على main لمستودع الحوكمة فقط.
- لا يشمل الدمج أو النشر في مستودعي Android أو Backend.

## APR-0005 — دمج تغييرات التطبيقات أو النشر الإنتاجي
- الحالة: PENDING
- لا توجد موافقة.


## APR-0006 — PR #7 reservation and test-harness repairs
- Date: 2026-12-27.
- الحالة: APPROVED (implementation scope only).
- النطاق: تعديل اختيار الكارت ليكون عشوائيًا على مستوى سجل الكارت الكامل؛ إصلاح Node/Python regression harness ليتوافق مع عقود lease/runtime/schema الحالية؛ إضافة assertions تغطي schema v6 وربط حقول الكارت.
- مكان التنفيذ: سلسلة PR #7 الحالية فقط، دون إنشاء فرع جديد.
- لا تشمل الموافقة تشغيل الاختبارات أو تثبيت الحزم أو CI أو الدمج أو النشر أو تشغيل D1 أو تفعيل Cron أو إرسال WhatsApp حقيقي. هذه الأعمال تحتاج تفويضًا مستقلًا عند الحاجة.
