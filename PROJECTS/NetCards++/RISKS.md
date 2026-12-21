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


## RISK-0007 — Destructive Room migration fallback
- Component: NC-ANDROID
- Status: OPEN — confirmed by source inspection, not a runtime migration test.
- Evidence: `CardsDatabase.kt` at Android main commit `1a73065e1c480bf416fd1041f95e023f4c814473`; Room version 1, `exportSchema=false`, and `fallbackToDestructiveMigration(dropAllTables = true)`.
- Impact: an unsupported schema upgrade can drop user tables and card inventory.
- Required action: review migration policy and introduce non-destructive migration coverage before any schema upgrade; preserve old database fixtures and prove restore. No code change made in this inventory step.

## RISK-0008 — Backup encryption path not verified end-to-end
- Component: NC-ANDROID
- Status: OPEN — partial source evidence; final export/share path not yet audited.
- Evidence: `BackupManager.createBackupJson` serializes card password fields into JSON. This does not alone prove the final exported file is plaintext because a caller-side encryption layer may exist.
- Required action: trace the complete backup/export/import path and test encryption, tamper detection, compatibility, and restore. Never use real card data in tests.

## RISK-0009 — Test execution is not currently reproducible in the available runner
- Components: NC-ANDROID / NC-BACKEND
- Status: OPEN.
- Evidence: current Android tree has wrapper properties but no wrapper scripts/JAR and no `.github/workflows/` paths; current execution container has no Gradle installation and cannot resolve GitHub network access. Owner previously reported exhausted GitHub Actions credits.
- Required action: select and verify a no-cost execution environment before treating any test result as PASS. Keep environment blockage separate from code failure.
