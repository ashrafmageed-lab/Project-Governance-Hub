# NetCards++ Risk Register

## RISK-0001 — Room card passwords at rest
- Component: NC-ANDROID
- Status: OPEN (reported)
- الوصف: لم يثبت تشفير كلمات مرور الكروت داخل Room.
- المعالجة: تصميم تشفير وترحيل آمن مع الحفاظ على البيانات واختبار الاستعادة.

## RISK-0002 — Stuck webhook PROCESSING
- Component: NC-BACKEND
- Status: OPEN (partially addressed in later source; verification pending).
- الوصف: يجب ألا يؤدي استرداد حدث PROCESSING بعد توقف Worker إلى تداخل عامل قديم وجديد أو تكرار side effects.
- Read-only review: the older branch path returns duplicate/inProgress for an existing PROCESSING event, preventing replay but potentially leaving it stuck. PR #7 documents newer fenced recovery work; exact-head behavioral tests and crash/recovery evidence remain pending.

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
- Components: NC-ANDROID and NC-BACKEND.
- Status: OPEN (partially mitigated; updated 2026-12-27).
- Update: a bounded Backend regression batch is reported PASS 6/6 on SHA `924b3b1ae11187cb7792dc3c81b417edaa47995e`; evidence location is `NetCards-Test-Evidence/batch-924b3b1`.
- Remaining gap: Android build/Robolectric/backup-restore, broader integration and end-to-end tests, and production-like WhatsApp scenarios remain unverified. The reported local Backend evidence has not yet been independently inspected in the Governance Hub.
- Do not close this risk based solely on the six Backend checks.

## RISK-0006 — Historical claims not revalidated
- Component: Governance
- Status: OPEN
- الوصف: بيانات التنفيذ السابقة منقولة من ملخص محادثة وتحتاج مراجعة GitHub.

