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


### Offline double-issue boundary — decision required
- Android exposes local offline dispense operations (`dispenseNextCard`, `dispenseNextCards`, undo/restore paths); Backend independently reserves D1 stock for WhatsApp.
- When the phone is offline, the backend cannot know that Android has locally issued a card. Therefore no retry queue or idempotency key alone can guarantee no double issue across both writers.
- Before implementing sync, define mutually exclusive card ownership/pools or an equivalent provable allocation protocol. Candidate model: each card is assigned either `LOCAL_ANDROID` (Android may dispense offline; never central WhatsApp stock) or `CENTRAL_WHATSAPP` (D1 owns reservation/issuance; Android may manage metadata but cannot locally dispense it). The assignment must be durable, visible, and enforced in both applications.
- This candidate is a design proposal, NOT an approved change. Preserve current Android behavior until the owner decides. Track as RISK-0027.
