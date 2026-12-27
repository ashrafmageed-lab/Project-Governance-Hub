# NetCards++ — حزم الاختبار المحلية

**الغرض:** تعليمات تشغيل الحزم المحلية فقط.  
**سجل الاختبارات الوحيد:** `../TEST_REGISTER.md`.  
**ملف الحزم الوحيد:** `netcards-test-packs.json`.  
**المشغّل:** `Invoke-NetCardsTestPack.ps1`.

## حالة التفويض الحالية
- APR-0012 يستثني صراحة جميع الاختبارات والبناء وCI وPowerShell execution وفحوص الأجهزة وRuntime checks.
- `testsAuthorized=false` و`authorizationStatus=NOT_AUTHORIZED` في manifest.
- المشغّل يفشل مغلقًا قبل تنفيذ أي أمر إذا لم يكن هناك تفويض منفصل مسجل في APPROVALS وتحديث مصرح به للـmanifest.
- لا تشغّل الحزم الآن، حتى PACK-QUICK أو الفحوص الثابتة.
- GitHub Actions محظور، وCircleCI غير معتمد. لا تستخدم Runner مدفوعًا أو تنقل أسرارًا/بيانات حقيقية.

## الحزم المسجلة
- PACK-QUICK: فحوص Backend الثابتة.
- PACK-ANDROID: Android JVM/Robolectric وDebug build، مع بوابات الجهاز المنفصلة.
- PACK-BACKEND: Node suite والاختبارات المساعدة المحددة في manifest.
- PACK-DATABASE: حزمة تغطي قواعد البيانات والترحيلات.
- PACK-CONTRACT: حزمة عقود Backend.
- PACK-CRITICAL: حزمة المسارات الحرجة.
- PACK-RELEASE: قائمة بوابات قبول غير قابلة للاختزال إلى أوامر محلية.

هذه الحزم selectors وليست تعريفات اختبار مستقلة. بعض الحزم تنفذ حاليًا مجموعة أوسع من الاختبارات؛ لذلك لا تنسب PASS إلى كل Test ID من نتيجة حزمة واحدة دون دليل فردي.

## سلامة المشغّل
عند صدور تفويض اختبار جديد:
1. يسجل المالك الموافقة في `APPROVALS.md`.
2. يراجع مدير الهندسة الفروع والـSHAs الحالية وبيئة التنفيذ وحدود التكلفة والأمان.
3. يُحدّث manifest بالـSHA الدقيق وبحالة التفويض المعتمدة.
4. يجب أن يكون Governance checkout نظيفًا وعلى الفرع والـSHA المتوقعين.
5. يجب أن تكون مستودعات التطبيقات نظيفة وعلى SHAs المطابقة للـmanifest.
6. يجب أن تكون مجلدات الأدلة خارج جميع المستودعات.
7. تُراجع المخرجات ويُسجل كل Test ID بنتيجته ودليله في `TEST_REGISTER.md`.

المشغّل لا يقوم بعمليات fetch/checkout/reset/clean/commit/push للمستودعات التطبيقية. ولا يستخدم GitHub Actions أو CircleCI، ولا يرسل WhatsApp ولا ينشر.

## قيود معروفة
- اختبارات SQLite المحلية لا تثبت وحدها سلوك D1 متعدد العمليات أو جدولة Worker أو قبول Meta للرسائل.
- Android schema generation وRoom migrations واستعادة نسخة فعلية وSAF/Drive تحتاج أدلة مستقلة.
- نتيجة الحزمة لا تعني أن كل Test ID فردي نجح إذا لم يوجد mapping موثوق.
- فحص الأسرار heuristic وليس DLP أو شهادة أمنية؛ راجع الأدلة يدويًا قبل مشاركتها.
- لا تُسجل أي نتيجة قديمة أو غير مرتبطة بـSHA الحالي كنجاح للشفرة الحالية.

## SHAs المرجعية الحالية — source only
- Android: `android/room-v2-backup-v3` @ `0bb14b6ca7b42daa32643c2ecb0dd243149c8eb8`.
- Backend: `feat/backend-reconcile-gravity-2026-12-26` @ `21bff48cb6d245eb133817fcf285eea95a74a9b4`.
- هذه SHAs للتخطيط والمراجعة فقط؛ لا يوجد تفويض اختبار حالي.


## تحديث حالات الاختبار الجديدة
- `NC-AND-BACKUP-UI-001`: source test في `BackupManagerRobolectricTest` للتحقق من رفض النص الأكبر من 14 MiB والتعرف على envelope المشفر التالف دون fallback إلى plaintext.
- `NC-BE-WEBHOOK-INSPECT-001`: source test في `webhook_idempotency_integration.test.js` للتحقق من مصادقة الإدارة، وحد النتائج، وقائمة الحالات، وحجب payload الخام.
- المعرفان محددان في `../TEST_REGISTER.md` فقط. الحزم selectors؛ لا تنسخ تعريف الاختبار إلى manifest.
- لا تُشغّل الحزم؛ `testsAuthorized=false` ما زالت سارية.

- `NC-BE-STATUS-006`: `backend/test/webhook_idempotency_integration.test.js` covers an unmatched delivery-status callback entering FAILED quarantine instead of being acknowledged as PROCESSED. It is selected by PACK-BACKEND/PACK-CONTRACT status globs and explicitly by PACK-CRITICAL.

- NC-BE-STATUS-007: source regression for authenticated reconciliation of a FAILED delivery-status event after its exact outbound target appears. Verifies no resend and repeat-call fencing. Added to PACK-CRITICAL; selected by existing Backend status-test patterns. NOT RUN.
- Backend audited source SHA after TASK-0032: 6c30b6de11100348c1d46c83edbfad15c89c7c57. Execution remains NOT AUTHORIZED.

- NC-BE-STATUS-008: delivery_status.test.js covers a finite provider timestamp outside JavaScript Date range; normalization returns null instead of throwing. Selected by Backend and Critical status patterns. NOT RUN.
- Backend source head: e06554b6dd0bd33d7ea50bd0be897d4ddc1bad40.

- NC-BE-WEBHOOK-RECOVERY-001/002: guarded FAILED conversation-event recovery and refusal of stale events with later session state. Source regressions in webhook_idempotency_integration.test.js; NOT RUN.
- NC-AND-BACKUP-IO-001: strict UTF-8 and bounded document I/O regressions in BackupManagerRobolectricTest.kt; NOT RUN.
- Latest source heads: Backend dbda77cf1e3ca0de0ca047ec7e51d3ff198da5d7; Android 817489e463b48c9e5665857cbfc25408a9caebc0. Execution remains NOT AUTHORIZED.

- NC-BE-WEBHOOK-RECOVERY-003: stale-event regression for a later committed conversation message when session last_event_id did not advance. NOT RUN.
- Android audited head updated after source-only test-class placement correction: 72a20a5cb0cf0b4a9ffb3fff8079d1eddd59ae2c.

- Android BackupDocumentIO final source cleanup removed an unused import; latest Android source SHA: 3a2bfef0b214b2c1d45ab8fffaeacc5f9c17c57e. No verification executed.

- NC-AND-BACKUP-IO-002: Room transactional count-preflight regression for bounded backup snapshot loading. Source only / NOT RUN.
- Android audited head: 875b8f949b9ab7f2c7faa1d29259059a0e7086bb.

- NC-AND-BACKUP-IO-003: oversized encrypted-envelope restore guard regression; NOT RUN. Android head: 1c56ba6145a77685df674b598fc6f16d19f6175d.


## APR-0018 — scoped Android data-integrity exception (2026-12-27)
- Owner approved only the exact Android SHA `f384d7310b3f9ad43eb4f8cba21e1262532899a0` and the Test IDs listed under APR-0018 in `../TEST_REGISTER.md`.
- This does NOT authorize PACK-ANDROID, PACK-DATABASE, PACK-CRITICAL, PACK-RELEASE, any full suite, or other platform tests. Global `testsAuthorized=false` remains unchanged; the exception is per-ID only and must not be represented as blanket pack authorization.
- Physical-device cases have separate IDs in TEST_REGISTER and require a real isolated Android device with dummy data. Robolectric cannot replace SAF/Google Drive save→restore evidence.
- Current preflight is BLOCKED / NOT RUN because Gradle, Android SDK, adb, a clean checkout and a physical device are unavailable. Do not attempt execution until these prerequisites exist and the exact SHA is revalidated.
