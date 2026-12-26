# NetCards++ — Project Master

## الهوية
- الغرض: إدارة مخزون كروت الإنترنت وصرفها عبر WhatsApp Business Cloud API الرسمية.
- الحالة العامة: IN_PROGRESS.
- المالك: صاحب القرار النهائي هو مالك المشروع.
- المرجع الأعلى: دستور NetCards++ المعتمد.

## المستودعات والمكونات
| Component | Repository | Scope |
|---|---|---|
| Android | https://github.com/ashrafmageed-lab/NetCards | تطبيق محلي Offline وإدارة الكروت والبيانات |
| Backend | https://github.com/ashrafmageed-lab/netcards-whatsapp-automation | الطلبات وWebhooks والحجز والصرف والطوابير والإرسال |

يجب فصل سجلات Android وBackend وعدم جمع نتائج اختباراتهما.

## الوثائق المالكة
- الدستور: CONSTITUTION.md
- المعمارية: ARCHITECTURE.md
- خارطة الطريق: ROADMAP.md
- القرارات: DECISIONS.md
- التنفيذ: EXECUTION_LOG.md
- الاختبارات: TEST_REGISTER.md
- المخاطر: RISKS.md
- الموافقات: APPROVALS.md
- القيادة الهندسية وتوزيع الأدوات: ENGINEERING_TEAM.md

## الحالة المثبتة
- توجد تغييرات سابقة مبلغ عنها في PRs، لكن نتائج البناء والاختبارات لم تثبت في السجل الحالي.
- لا تعتبر أي تغيير منتهي الكود ناجحًا بالاختبار دون سجل دليل مرتبط بـSHA.
- لا دمج في مستودعي التطبيقات، ولا إرسال حقيقي، ولا نشر إنتاجي دون موافقة صريحة.

## مكونات مستقلة
- COMPONENTS/ANDROID/ يوثق Android فقط.
- COMPONENTS/BACKEND/ يوثق Backend فقط.


## Live checkpoint — 2026-12-26
- Backend PR #6 is open and unmerged at head b9882904c3f20b99f4406e237c186186d880e720. It contains substantial backend hardening on schema version 4, but is NOT approved.
- Blocking gaps confirmed by diff review: prohibited GitHub Actions workflow reintroduced; customer conversation reply previews are not enqueued/sent; no autonomous Worker scheduled/Queue trigger invokes the Dispatcher; test claims need exact-SHA evidence; continuation prompt is stale.
- A blocking review comment was posted to PR #6 (comment ID 8096498067).
- Supplied local backend run is 76/77 with one META_4 retryability failure; exact SHA is missing. PR #6 claim of 77/77 is not independently verified.
- Android PR #1/#2 remain open Draft and unmerged; Android build, Room migration, and backup/restore tests remain unverified.
- No application PR was merged; no GitHub Actions run; no real WhatsApp send; no deployment.
- Next gate: correct PR #6 and verify on exact SHA, then continue Android data safety, then design the Android↔Backend sync contract.


- Additional live finding: Backend PR #6 is on a parallel/diverged branch, not the continuation of PR #1→#2→#3. It is 45 commits behind the PR #3 tip and 8 behind the integration branch, with overlapping source files. Direct merge is prohibited until branch reconciliation is reviewed.



## اعتماد خطة العمل ونقطة التوقف — 2026-12-26
- البرومبت التنفيذي وتوزيع التخصصات الثمانية معتمدان من المالك كخطة العمل الرسمية؛ التفاصيل المرحلية في ROADMAP.md، والتفويض في ENGINEERING_TEAM.md.
- فرع Backend `integration/reconcile-pr1-pr2-pr3-2026-12-26` محمي باعتباره عملًا عالي القيمة أنتج باستخدام حصة شهر كامل من Gravity. يجب الحفاظ عليه وفحصه قبل أي reconciliation، ولا يُفترض اعتماده أو دمجه تلقائيًا.
- إزالة workflow المحظور من PR #6 نُفذت بموافقة المالك، commit `51e29a9521d11f2718cbe4610a00d6f99da2d739`; الملف غير موجود على الفرع.
- لا تزال PR #6 غير معتمدة؛ لا دمج ولا إرسال حقيقي ولا نشر. الاختبارات لم تُنفذ في هذه المرحلة.
