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


## VER-0001 — تحديث دليل الاختبارات (2026-12-21)
- RISK-0005 ما زال OPEN، وتم تأكيد وجود أربع جولات CI فاشلة بدلًا من مجرد غياب التشغيل.
- يلزم استخراج logs التفصيلية، ثم إصلاح أسباب الفشل على فروع مستقلة، وإعادة تشغيل الاختبارات على SHAs جديدة.
- لا دمج قبل نجاح الاختبارات والمراجعة وموافقة المالك.
