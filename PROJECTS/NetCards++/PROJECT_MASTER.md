# NetCards++ — Project Master Index

**الحالة العامة:** IN_PROGRESS  
**مرجع الحوكمة:** هذا المستودع الخاص هو مصدر الحقيقة الوحيد للقرارات والسجلات.  
**المالك:** صاحب المشروع وصاحب القرار النهائي.

## الهدف والنطاق
إدارة مخزون كروت الإنترنت محليًا عبر Android مع معالجة طلبات WhatsApp والصرف المركزي عبر Backend، ومزامنة آمنة بينهما. يُحافظ على التطبيق القديم ووظائفه وبياناته والعمل Offline.

## المستودعات المعتمدة
| المكوّن | المستودع | المسؤولية |
|---|---|---|
| Android | https://github.com/ashrafmageed-lab/NetCards | إدارة المخزون محليًا وOffline والنسخ الاحتياطي والاستعادة |
| Backend | https://github.com/ashrafmageed-lab/netcards-whatsapp-automation | طلبات WhatsApp وWebhooks والحجز والصرف والطابور والإرسال |
| Governance | https://github.com/ashrafmageed-lab/Project-Governance-Hub | القرارات والمعمارية والمخاطر والتنفيذ والاختبارات والموافقات والمهارات |

## خريطة الوثائق المالكة — ملف واحد لكل وظيفة
| الوظيفة | الملف المسؤول |
|---|---|
| دستور المشروع | [CONSTITUTION.md](CONSTITUTION.md) |
| المعمارية وملكية البيانات وحدود الأنظمة | [ARCHITECTURE.md](ARCHITECTURE.md) |
| القيادة الهندسية والمهارات والتخصصات والأدوات | [ENGINEERING_TEAM.md](ENGINEERING_TEAM.md) |
| القرارات المعتمدة | [DECISIONS.md](DECISIONS.md) |
| موافقات المالك | [APPROVALS.md](APPROVALS.md) |
| سجل التنفيذ الزمني وCommits | [EXECUTION_LOG.md](EXECUTION_LOG.md) |
| سجل المخاطر والعيوب المفتوحة | [RISKS.md](RISKS.md) |
| خارطة المراحل والاعتماديات | [ROADMAP.md](ROADMAP.md) |
| جرد الاختبارات وحالاتها وأدلتها | [TEST_REGISTER.md](TEST_REGISTER.md) |
| منهجية التدقيق العميق فقط | [AUDIT/MASTER_DEEP_ENGINEERING_AUDIT.md](AUDIT/MASTER_DEEP_ENGINEERING_AUDIT.md) |
| مواصفات الميزات المعتمدة/المقترحة | [FEATURE_SPECS/](FEATURE_SPECS/) |
| تعريف حزم الاختبار وتشغيلها محليًا | [TEST_PACKS/README.md](TEST_PACKS/README.md) |
| قواعد الحوكمة العامة لكل المشروعات | [../../GOVERNANCE/PROTOCOL.md](../../GOVERNANCE/PROTOCOL.md) |

**قاعدة الفهرس:** هذا الملف للفهرسة والحالة العامة فقط. لا تُنسخ إليه تفاصيل القرارات أو المخاطر أو التنفيذ أو الاختبارات؛ تُحدّث الملفات المالكة أعلاه.

## الحالة الحالية — 2026-12-27
- Android PR #3: [Draft / Open / Unmerged](https://github.com/ashrafmageed-lab/NetCards/pull/3), branch `android/room-v2-backup-v3`, head `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- Backend PR #7: [Draft / Open / Unmerged](https://github.com/ashrafmageed-lab/netcards-whatsapp-automation/pull/7), branch `feat/backend-reconcile-gravity-2026-12-26`, head `1348d80479b7d62ef1014f73d7bce9a58bff6e60` (live-verified 2026-12-27).
- Governance PR #3: [Draft / Open / Unmerged](https://github.com/ashrafmageed-lab/Project-Governance-Hub/pull/3); هذه التحديثات نفسها ما زالت على فرع المراجعة.
- آخر التفويضات: APR-0012 يسمح بأعمال المصدر والتوثيق ويستثني الاختبارات عمومًا؛ APR-0013 للتوثيق والمهارات؛ APR-0017 اختبارات PIN المحددة فقط؛ APR-0018 موافقة محدودة لاختبارات سلامة بيانات Android والنسخ الاحتياطي والاستعادة على SHA f384d7310b3f9ad43eb4f8cba21e1262532899a0 فقط. محاولة التنفيذ الحالية BLOCKED / NOT RUN بسبب غياب Gradle وAndroid SDK وadb والجهاز الفعلي. لا تزال بقية الاختبارات والبناء وCI غير مصرح بها.
- Android: إضافة استعلام إحصاءات الفئات الخفيف، تحويل فلتر سجل الصرف إلى Room SQL، تثبيت مفاتيح Compose، وتحميل تدريجي أولي لقوائم الفئة وTrash وسجل الصرف، ثم نقل تحليل الاستيراد وتنسيق التصدير إلى مسارات خلفية وتأجيل تحميل بيانات التصدير لما بعد PIN، وإضافة حدود وتحليل كسول لأسطر الاستيراد، ثم نقل تصنيف النسخ الاحتياطية الملصوقة إلى Dispatchers.Default وإضافة حد 14 MiB؛ تفاصيل TASK-0021 إلى TASK-0031 في EXECUTION_LOG، بما فيها اختبارات مصدرية جديدة لحارس استعادة النسخ وWebhook inspection وحجر delivery-status غير المطابق؛ جميعها NOT RUN. بقيت مخاطر استهلاك الذاكرة في المسارات الكاملة موثقة. الاختبارات لم تُشغّل.
- Android PR #3 TASK-0048/0049: progressive PIN cooldown now uses a versioned Keystore-HMAC-authenticated attempt record; tampered/missing records and key loss with a surviving record fail closed for up to 600 seconds. Four new local test IDs NC-AND-AUTH-013..016 and Keystore instrumentation ID NC-AND-AUTH-017 (including key-loss re-creation) are WRITTEN / NOT RUN. HMAC does not prevent replay of an older valid record; root/process instrumentation and four-digit offline hash enumeration remain. Details: EXECUTION_LOG, RISKS and TEST_REGISTER.
- كل التعديلات المصدرية الأخيرة: CODED / VERIFICATION PENDING؛ لا يوجد PASS جديد.
- لا دمج، ولا نشر، ولا تشغيل D1 حي، ولا رسائل WhatsApp حقيقية، ولا خدمة مدفوعة.

## بوابات الإطلاق المفتوحة
تفاصيلها في [RISKS.md](RISKS.md) و[ROADMAP.md](ROADMAP.md). أهمها: إكمال دورة طلب العميل وسياسة الدفع، إدخال الكروت المشفر وإدارة المفاتيح، تشغيل Dispatcher الآلي، معالجة حالات التسليم والـWebhook العالقة، عقد المزامنة Android↔D1، والتحقق من ترحيل Room والنسخ الاحتياطي والاستعادة على جهاز حقيقي.

## قواعد الحالة
- PROPOSED ليس APPROVED.
- CODE_COMPLETE لا يعني TEST_PASSED.
- لا PASS دون دليل مرتبط بـCommit SHA كامل.
- لا حذف تاريخ أو بيانات، ولا تغيير مصدر الحقيقة، ولا دمج أو نشر خارج صلاحيات المالك.

## سجل تحديث الفهرس
- 2026-12-27: اختُصر هذا الملف إلى فهرس مركزي؛ نُقلت تفاصيل الحالة التاريخية إلى سجلاتها المالكة بدل تكرارها هنا.

- TASK-0032: أضيفت مصالحة إدارية محمية لحالة delivery-status المحجوزة FAILED بعد ظهور outbound provider ID المطابق، مع تحقق من هوية الحدث ونوعه، وتحديث monotonic داخل D1 batch واحد، وتسجيل audit مرة واحدة، دون replay أو إعادة إرسال. أضيف الاختبار NC-BE-STATUS-007 إلى الحزمة الحرجة؛ المصدر فقط والاختبار NOT RUN. Backend SHA: 6c30b6de11100348c1d46c83edbfad15c89c7c57.

- TASK-0033: عولجت قيمة timestamp رقمية لكنها خارج نطاق Date حتى لا تُسقط معالجة Webhook كاملة؛ تتحول إلى null وتظل حالة التسليم قابلة للمعالجة. أضيف NC-BE-STATUS-008؛ المصدر فقط وNOT RUN. Backend SHA: e06554b6dd0bd33d7ea50bd0be897d4ddc1bad40.

- TASK-0034: أضيفت استعادة إدارية محدودة لحدث محادثة FAILED فقط إذا ثبت أنه لم يُلتزم ولم ينشئ طلبًا أو Outbox أو سجل استقبال، مع مطابقة hash وترتيب الأحداث وحد أقصى للمحاولات. أضيف NC-BE-WEBHOOK-RECOVERY-001/002؛ المصدر فقط وNOT RUN. Backend SHA: dbda77cf1e3ca0de0ca047ec7e51d3ff198da5d7.
- TASK-0035: خُفّض استهلاك الذاكرة في قراءة ملف النسخة المشفرة بإزالة نسخة byte-array إضافية، وأضيف تحقق مسبق لحجم UTF-8 ورفض surrogate غير صالح قبل الكتابة. أضيف NC-AND-BACKUP-IO-001؛ المصدر فقط وNOT RUN. Android SHA: 817489e463b48c9e5665857cbfc25408a9caebc0. ما زال إنشاء/استعادة JSON الكامل في الذاكرة غير محلول.

- TASK-0034 follow-up: أضيف حاجز إضافي يمنع استعادة رسالة قديمة إذا وُجد حدث محادثة أحدث مكتمل لنفس العميل حتى لو لم يتغير last_event_id؛ أضيف NC-BE-WEBHOOK-RECOVERY-003، المصدر فقط وNOT RUN. Backend SHA: fc6b0078529ee13f07e7ab377212afa727d0d8f9.
- TASK-0035 follow-up: تم تصحيح موضع اختبارات BackupDocumentIO داخل كلاس Robolectric الموجود؛ Android SHA الحالي 72a20a5cb0cf0b4a9ffb3fff8079d1eddd59ae2c؛ لم يتم تشغيلها.

- Android BackupDocumentIO final source cleanup removed an unused import; latest Android source SHA: 3a2bfef0b214b2c1d45ab8fffaeacc5f9c17c57e. No verification executed.

- TASK-0036: أضيف فحص COUNT داخل معاملة Room قبل تحميل كل بيانات النسخة، واستُخدم JSON مضغوط دون تغيير إصدار النسخة أو التشفير. أضيف NC-AND-BACKUP-IO-002؛ المصدر فقط وNOT RUN. Android SHA: 875b8f949b9ab7f2c7faa1d29259059a0e7086bb. لا تزال عملية إنشاء/استعادة النسخة كاملة في الذاكرة وليست Streaming.

- TASK-0037: أصبح فحص حدود UTF-8 في إنشاء واستعادة النسخة يحسب الحجم دون إنشاء نسخة ByteArray كاملة قبل التحقق، ويرفض surrogate غير صالح. أضيف NC-AND-BACKUP-IO-003؛ المصدر فقط وNOT RUN. Android SHA: 1c56ba6145a77685df674b598fc6f16d19f6175d. يظل التشفير وتحليل JSON الكامل في الذاكرة.

- TASK-0038: أُنجز تدقيق توافق المزامنة بين Android وBackend على مستوى المصدر. توجد UUID ثابتة للفئات والكروت ويمكن ربطها بمعرّفات TEXT في D1، لكن تشفير Room بمفتاح Keystore محلي غير متوافق مع تشفير Backend، كما أن حالات Android المحلية لا يجوز أن تستبدل حالات الحجز والصرف والتسليم المركزية. لم يُنفذ أي endpoint أو uploader. المزامنة متوقفة لحين اعتماد مصادقة الأجهزة، ملكية الحقول، نقل التشفير، tombstones وسياسة التعارض. لا اختبارات أو تشغيل أو D1.
- تصحيح TASK-0038: يوجد GET /api/admin/inventory محمي بالمصادقة ويعيد أعدادًا مجمعة حسب الفئة فقط، ويوجد GET للفئات؛ لا يمثل أي منهما API لإدخال/مزامنة الكروت، ولم يظهر مسار كتابة للمخزون في Router الذي تمت مراجعته.

- TASK-0039: تدقيق إرسال الصورة وإشعار الإدارة: توجد دوال بناء وإرسال صورة، لكن مجدول الرسائل يختار CUSTOMER_TEXT فقط ولا يوجد resolver لمعرّف/رابط الصورة؛ لذلك تظل رسائل CUSTOMER_IMAGE معلقة. كما توجد دالة صياغة إشعار الإدارة لكن لا يتم إنشاء رسالة ADMIN_NOTIFICATION ولا يوجد مستلم معتمد. لا إرسال أو رفع وسائط أو تفعيل Cron أو اختبارات.

- TASK-0040: تدقيق متطلب المبنى البحري أكد التدفق المعتمد: فئة واحدة «المبنى البحري» ثم اختيار 5 GB أو 10 GB ثم وسيلة الدفع؛ وبعدها اختيار كارت متاح عشوائيًا بانتظام باستخدام CSPRNG من نفس الفئة والباقة فقط، دون توليد أو تغيير كلمة المرور. Backend الحالي لا يحتوي خطوة اختيار الباقة ويستخدم FIFO دون فلترة plan، ولا يحفظ plan في order. التنفيذ مؤجل حسب بوابة Android للنسخ الاحتياطي/الاستعادة ومتطلبات المزامنة الآمنة. DEC-0009 يحسم أن تصريح وسيلة الدفع يطلق الصرف التلقائي لكنه لا يثبت التحصيل. لا اختبارات أو تشغيل.

 
- TASK-0041: تم إصلاح سكربت تحقق Android بعد اكتشاف نسخة مكررة ملحقة به وSHA قديم مثبت داخل النسخة المكررة. تم حذف التكرار وإصلاح فحص مسار حفظ أدلة الاختبار لمنع إنشاء الأدلة داخل المستودع. الإصلاح على فرع Android PR #3، لكن لم يتم تشغيل PowerShell أو Gradle أو KSP أو الاختبارات أو البناء؛ يظل التحقق غير منفذ وغير مصرح به حتى الآن.

 
- TASK-0042: تم إصلاح تصنيف أدلة Room Schema في سكربت Android؛ لم يعد يعتبر وجود ملفات JSON قديمة دليلًا على نجاح توليد المخطط إذا فشل KSP. عند الفشل تُصنّف الملفات المنسوخة UNVERIFIED. لم يتم تشغيل KSP أو PowerShell أو الاختبارات أو البناء.


- TASK-0043: تدقيق مسار النسخ والاستعادة أكد حدود معاملات Room ودمج البيانات دون مسح المخزون، وكشف أن فك تشفير AES-GCM كان يستخدم UTF-8 replacement decoding. تم تحويله إلى strict UTF-8 rejection مع مسح buffer وإضافة NC-AND-BACKUP-CRYPTO-001؛ المصدر فقط والاختبار NOT RUN. Android SHA: 4542c4db8fa3a7681c1ae0ba3b48c0eade294036. لم تُنفذ اختبارات أو SAF/Drive على جهاز حقيقي.

- TASK-0044: أكد المالك أن السحب العشوائي يختار سجل الكارت كاملًا كما هو، ولا يجوز التبديل أو الخلط بين بيانات كارتين. أضيف DEC-0010 / APR-0015 ومعايير PLAN-016..019 لضمان سلامة tuple الكارت، ذرية الصرف، وتسجيل المسحوب والمتبقي القابل للمطابقة. توثيق فقط؛ لا تنفيذ أو اختبارات أو D1 أو إرسال أو دمج.

## قاعدة التشغيل المعتمدة — APR-0016 (2026-12-27)
- قبل كل خطوة: الرجوع إلى وثائق الحوكمة الحالية، والتحقق من المرحلة والتفويض والفرع والـSHA.
- بعد كل تنفيذ: مراجعة النتيجة والـDiff، وتحديث الملف المالك بالأدلة، ثم إعادة جلب الوثيقة للتحقق.
- التفاصيل التشغيلية الملزمة: ENGINEERING_TEAM.md، وتسلسل المراحل: ROADMAP.md، وسجل الاعتماد: APPROVALS.md.
- لا يغير هذا الفهرس حالات الاختبار أو صلاحيات الدمج والنشر.


### TASK-0049 verification checkpoint — 2026-12-27
- APR-0017 approved only NC-AND-AUTH-013..017 on Android SHA `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- Attempted environment preflight; all five authorized tests are BLOCKED / NOT RUN because Gradle, Android SDK, adb/device and network access are unavailable in the execution runtime.
- Global test execution remains disabled under APR-0012; scoped exception does not enable full packs or CI. See TEST_REGISTER and EXECUTION_LOG.


- TASK-0053 / APR-0020: اكتملت مراجعة مصدرية لمدى جاهزية Android plan والمزامنة على SHAs الحالية. Add/import ما زالا يقبلان plan حرًا؛ لا يوجد Android sync client أو Backend ingest route/enrollment؛ تشفير Room المحلي غير متوافق مباشرة مع تشفير Backend. بوابة Android backup/restore وبوابات عقد المزامنة ما زالت مفتوحة. التفاصيل والأدلة في EXECUTION_LOG.md وRISKS.md وROADMAP.md. لم تُشغّل اختبارات ولم يتغير كود التطبيقات.
