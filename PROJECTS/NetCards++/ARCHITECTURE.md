# NetCards++ Architecture

## NC-ANDROID
- Repository: https://github.com/ashrafmageed-lab/NetCards
- مسؤول عن تطبيق Android المحلي وإدارة المخزون وRoom والعمل Offline والنسخ والاستعادة.
- مصدر الحقيقة للبيانات المحلية أثناء Offline.
- يرسل تغييرات المخزون إلى Backend عبر بروتوكول مزامنة موثق؛ فشل الاتصال لا يوقف الإدارة المحلية ولا يحذف العمليات المعلقة.

## NC-BACKEND
- Repository: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation
- مسؤول عن الطلبات وWhatsApp Webhooks والحجز والصرف والطوابير والإرسال الرسمي.
- مصدر الحقيقة لطلبات WhatsApp والحجز والصرف المركزي.
- يقبل مخزون Android في D1 بعد التحقق والتشفير وربط كل سجل بهوية كارت ثابتة؛ وصول البيانات وحده لا يعني اعتمادها للصرف.

## حدود المزامنة
- مالك المشروع أكد في 2026-12-26 أن مصدر كروت WhatsApp هو تطبيق Android عبر المزامنة إلى D1.
- يلزم UUID ثابت وفريد لكل كارت وفئة، مستقل عن مفاتيح Room المحلية auto-generated.
- يلزم بروتوكول versioned/idempotent مع revisions أو آلية مكافئة، ومزامنة تدريجية قابلة لإعادة المحاولة.
- يجب الفصل بين بيانات تعريف الكارت التي يملكها Android وبين حالة الحجز/الصرف المركزي التي يملكها Backend.
- لا يجوز للمزامنة العمياء إعادة كارت مصروف مركزيًا إلى AVAILABLE أو استبدال حالة أحدث ببيانات أقدم.
- يجب تشفير كلمة المرور عند استقبالها في Backend قبل تخزينها في D1، باستخدام AES-256-GCM وربط AAD بهوية الكارت؛ لا تخزين للنص الصريح أو تسجيله.
- لا يُعتمد الكارت مركزيًا إلا بعد نجاح التحقق من الفئة والهوية وعدم التكرار والتشفير وإمكانية فك التشفير ضمن اختبار آمن.
- يجب أن تبقى عمليات Room المحلية متاحة Offline، وأن تحفظ العمليات المعلقة حتى نجاح المزامنة.
- يجب أن تحافظ Room migrations والنسخ الاحتياطية القديمة على البيانات والهويات الجديدة دون destructive migration.

## الحالة الحالية وحدود الدليل
- القرار المعماري لمسار Android → Backend → D1 معتمد من المالك.
- بروتوكول المزامنة نفسه غير منفذ وغير مختبر.
- مراجعة Android main أظهرت Room version 1، مفاتيح Long محلية auto-generated، وfallbackToDestructiveMigration(dropAllTables=true)، وعدم وجود INTERNET permission في AndroidManifest؛ هذه موانع يجب معالجتها قبل تفعيل المزامنة.
- مراجعة Backend PR #7 أظهرت عدم وجود مسار إنتاجي لاستقبال/تشفير مخزون Android حتى الآن.
- هذه الوثيقة لا تثبت اكتمال التكامل أو جاهزية أي كارت للصرف.



### Android PR-chain clarification — 2026-12-26
- Android PR #1 and child PR #2 are Draft/open/unmerged. Their proposed branch chain removes the destructive migration fallback; main still contains it until approved merge.
- PR #2 adds authenticated encrypted portable backup format and atomic restore, but Room card passwords remain plain fields in the inspected entity and there are no stable cross-installation UUIDs. Backup encryption is not equivalent to database-at-rest encryption.
- Backup restore intentionally maps old category IDs to new local IDs and creates new card rows; this is valid for portable restore but confirms that local numeric IDs cannot serve as synchronization identity.
- No Internet permission exists on the proposed PR #2 branch yet.


### Fulfillment boundary — owner decision DEC-0008 (2026-12-26)
- Owner explicitly decided that all customer card fulfillment occurs through WhatsApp; Android is not a customer-issuance channel, online or offline.
- Android may continue local/offline inventory administration and retain pending administrative changes for later sync, but it must not create a customer delivery, reserve a card for a customer, or mark a card issued through an offline/local dispense action.
- Backend/D1 is the sole authority for WhatsApp order, reservation, issuance, delivery timestamp, and customer delivery archive.
- Remove the previously proposed LOCAL_ANDROID vs CENTRAL_WHATSAPP dual-fulfillment pool model; it is no longer the intended architecture. Local inventory administration is distinct from customer fulfillment.
- Before implementation, audit existing Android dispense/undo/restore UI and DAO call chains. Any disabling/removal or conversion of customer-facing local dispense behavior must be planned with compatibility and owner approval; do not silently delete legacy features.
- This removes the cross-writer offline-issuance race only if every Backend/D1 reservation/issuance path is atomic and Android cannot issue locally. Tests must prove that invariant.


### Customer delivery and payment archive — planned
- Each confirmed WhatsApp issuance must create one immutable delivery record linked to customer, order, card UUID, category, delivered_at, and amount; D1 owns the canonical record.
- Android presents the administrative archive, payment ledger, weekly debt filters, and reminder status. Local administrative payment edits may be queued offline but remain pending until D1 ACK.
- Automated reminders after 72 hours must re-check balance and payment state before enqueue and before provider send. If the Android payment state may be stale or an offline payment update cannot be ruled out, pause automatic reminder and surface it for review rather than risk a false reminder.
- Detailed feature contract: `FEATURE_SPECS/CUSTOMER_DELIVERY_PAYMENT_ARCHIVE_AND_REMINDERS.md`.
