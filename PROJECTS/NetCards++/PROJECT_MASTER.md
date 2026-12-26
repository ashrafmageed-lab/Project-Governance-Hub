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
