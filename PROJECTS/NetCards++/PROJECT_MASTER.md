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

## الحالة المثبتة
- توجد تغييرات سابقة مبلغ عنها في PRs، لكن نتائج البناء والاختبارات لم تثبت في السجل الحالي.
- لا تعتبر أي تغيير منتهي الكود ناجحًا بالاختبار دون سجل دليل مرتبط بـSHA.
- لا دمج في مستودعي التطبيقات، ولا إرسال حقيقي، ولا نشر إنتاجي دون موافقة صريحة.

## مكونات مستقلة
- COMPONENTS/ANDROID/ يوثق Android فقط.
- COMPONENTS/BACKEND/ يوثق Backend فقط.
## Latest checkpoint — 2026-12-27 (Backend PR #7)
- Backend PR #7 remains OPEN / DRAFT / NOT MERGED; current branch head read from GitHub is `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- The six-command evidence-corroborated test batch is tied only to SHA `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- Three targeted monotonic delivery-status regressions are reported PASS on SHA `1348d80479b7d62ef1014f73d7bce9a58bff6e60`; raw evidence review remains pending. See TASK-0024, TEST-0020, and RISK-0012.
- Do not rerun the three cases on the same unchanged SHA just to reproduce the reported result. Do not treat them as independently verified until raw evidence is reviewed.
- PR description metadata is stale and cites an earlier head/count; see TASK-0024. No PR description edit, merge, deployment, D1 operation, Cron activation, or real WhatsApp send was performed or authorized by this documentation update.
