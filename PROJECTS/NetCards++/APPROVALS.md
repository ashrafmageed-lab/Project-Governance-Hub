# NetCards++ — Owner Approvals

## APR-0001 — اعتماد دستور المشروع
- الحالة: APPROVED
- المرجع: دستور NetCards++ المقدم من المالك.

## APR-0002 — اعتماد الاختبارات المرحلية
- الحالة: APPROVED
- الشرط: ربط كل جولة بـCommit SHA وحفظ النتائج وتصنيف كل اختبار بدقة.

## APR-0003 — اعتماد Project Governance Hub
- الحالة: APPROVED
- النطاق: مستودع مستقل Private وقالب عام ونسخة NetCards++.

## APR-0004 — اعتماد أول Commit تأسيسي
- الحالة: APPROVED
- النطاق: إنشاء أول Commit على main لمستودع الحوكمة فقط.
- لا يشمل الدمج أو النشر في مستودعي Android أو Backend.

## APR-0005 — دمج تغييرات التطبيقات أو النشر الإنتاجي
- الحالة: PENDING
- لا توجد موافقة.

## APR-0006 — اعتماد خطة استكمال NetCards++ وحماية فرع Gravity
- الحالة: APPROVED
- التاريخ: 2026-12-26
- الموافقة: المالك وافق صراحة على اعتماد البرومبت التنفيذي وتوزيع الأدوار الثمانية كخطة عمل وخارطة طريق لاستكمال المشروع من نقطة التوقف.
- شرط الحفاظ: عدم إهدار أو حذف أو استبدال الفرع `integration/reconcile-pr1-pr2-pr3-2026-12-26` المنتج باستخدام حصة شهر كامل من Gravity؛ يجب حفظه ومراجعته واستخلاص عمله الصالح.
- حدود الموافقة: لا تشمل دمج أي PR أو حذف فروع أو Force Push أو إرسال WhatsApp حقيقي أو نشر إنتاجي أو اعتماد خدمات مدفوعة.

## APR-0007 — إزالة workflow المحظور من Backend PR #6
- الحالة: APPROVED / EXECUTED
- التاريخ: 2026-12-26
- النطاق الحصري: حذف `.github/workflows/backend-ci.yml` من الفرع `feat/phase-a-audit-hardening` فقط.
- commit الناتج: `51e29a9521d11f2718cbe4610a00d6f99da2d739`.
- التحقق: الملف لم يعد موجودًا على الفرع (GitHub API 404 NOT_FOUND). لم يتم تشغيل GitHub Actions أو فحص سجلاتها.
- لا تشمل الموافقة حذف أي ملف آخر أو دمج PR #6.

## APR-0008 — Phase 3 remediation planning only
- Status: APPROVED / PLANNING SCOPE ONLY
- Date: 2026-12-26.
- Owner authorization: selecting option 3 authorized preparation of the detailed engineering remediation plan based on completed Phase 1 and Phase 2 source audits.
- Allowed: read existing governance records and source snapshots; define remediation order, dependencies, acceptance criteria, owner decisions, and deferred test coverage; update Governance Hub planning records.
- Not allowed by this approval: changing Android or Backend source, tests, schemas, migrations, runtime configuration, branches or PR metadata; running tests/builds/CI; changing deployed services or D1; sending WhatsApp messages; merging PRs; production deployment; enabling real customer fulfillment; paid services.
- Any implementation stage, test execution, business-policy choice, destructive action, merge, or deployment requires its own explicit authorization under the project constitution.

## APR-0009 — Phase 4 first Android inventory-integrity wave
- Status: APPROVED / LIMITED IMPLEMENTATION SCOPE
- Date: 2026-12-26.
- Owner authorization: the owner's response "٤" authorized the first Phase 4 implementation wave only, as proposed: Android inventory-state integrity.
- Allowed scope: source changes on the existing Android implementation PR branch for AUD-AND-004 (trash restore state preservation), AUD-AND-002 (guarded local undo and explicit local-only confirmation), and a protective confirmation before credential export/share under AUD-AND-003; add corresponding test source without executing it; update this Governance Hub.
- Constraints: preserve the existing Android app and Offline operation; no Room schema/migration change unless separately authorized; no user-data access or mutation; no build, test execution, CI, or device operation; no GitHub Actions or CircleCI; no merge, branch deletion, force push, deployment, real WhatsApp send, or paid service.
- Explicit limitation: this authorization does not approve inventing or enabling a role-based admin authorization model. The export confirmation is a warning barrier only; actual role enforcement remains an owner decision.
- Test execution remains separately gated and deferred; all newly written tests are NOT RUN.

## APR-0010 — اشتراط PIN المسؤول قبل كل تصدير للكروت
- الحالة: APPROVED / LIMITED IMPLEMENTATION SCOPE
- التاريخ: 2026-12-26.
- موافقة المالك: وافق صراحة على طلب PIN المسؤول قبل كل عملية تصدير.
- النطاق: Android فقط؛ تصدير الفئة وتصدير الكروت قبل التفريغ. استخدام آلية PIN الحالية في SettingsRepository وPinLockScreen، ورفض التصدير إذا لم يكن PIN معيّنًا مع إرشاد المالك إلى إعدادات التطبيق.
- حماية مرتبطة بالنطاق: تغيير PIN قائم يتطلب التحقق من PIN الحالي أولًا.
- القيود: لا تغيير في Backend أو WhatsApp أو مسار التسليم التلقائي؛ لا يتطلب صرف العميل فتح Android أو إدخال PIN. لا تغيير Room أو Migration أو بيانات المستخدم.
- لا تشمل الموافقة تشغيل الاختبارات أو البناء أو CI أو الدمج أو النشر. تظل جميعها غير منفذة/غير معتمدة على نحو مستقل.

## APR-0011 — تشفير كلمات مرور الكروت داخل Room وترحيل البيانات القديمة
- الحالة: APPROVED / LIMITED IMPLEMENTATION SCOPE
- التاريخ: 2026-12-26.
- موافقة المالك: وافق صراحة على تصميم وتنفيذ تشفير كلمات مرور الكروت داخل Room مع ترحيل آمن يحافظ على البيانات القديمة.
- النطاق: Android فقط وعلى سلسلة PR الحالية؛ تشفير AES-256-GCM بمفتاح Android Keystore محلي غير قابل للتصدير، وربط كل ciphertext بمعرف الكارت الثابت stableId عبر AAD؛ ترقية Room من الإصدار 2 إلى 3 مع دعم المسار 1→2→3؛ الحفاظ على معرفات الكروت والفئات والحالة والتواريخ والعلاقات والفهارس؛ استمرار التوافق مع النسخ الاحتياطية المشفرة الحالية وإعادة تشفير بيانات الاستيراد محليًا.
- يشمل النطاق إضافة مصدر الاختبارات وتحديث Governance Hub، ولا يشمل تشغيل الاختبارات أو البناء أو CI أو عمليات الأجهزة أو الوصول إلى بيانات المالك.
- قيود غير مشمولة: لا دمج، لا نشر، لا تغيير Backend/D1/WhatsApp، لا رسائل حقيقية، لا خدمات مدفوعة، ولا تغيير أو حذف بيانات فعلية.
- بوابة إلزامية قبل إصدار تحديث لمخزون قائم: إنشاء نسخة احتياطية محمولة مشفرة والتحقق من استعادتها، ثم تشغيل اختبارات الترحيل والاستعادة على SHA محدد ومراجعة schema وتجربة جهاز فعلي. لا تعتبر كتابة الكود إثباتًا لسلامة الترحيل.

## APR-0012 — تفويض استكمال الأعمال المتبقية مع استثناء الاختبارات
- الحالة: APPROVED / CONTINUOUS SOURCE-WORK AUTHORIZATION
- التاريخ: 2026-12-27.
- موافقة المالك: طلب المالك استكمال جميع الأعمال المتبقية دون توقف، ومنح جميع الصلاحيات اللازمة، مع استثناء الاختبارات.
- المسموح: مواصلة التدقيق وقراءة المستودعات، وإصلاحات المصدر الآمنة، وإضافة/تعديل التوثيق وسجلات المخاطر والقرارات، وتحديث أوصاف PR، والعمل على الفروع الحالية دون طلب موافقة منفصلة لكل إصلاح داخل حدود دستور المشروع.
- المستثنى صراحة: لا تشغيل اختبارات أو بناء أو CI أو فحوص تنفيذية؛ ولا يجوز تسجيل أي نجاح اختباري دون دليل.
- لا تُفسر هذه الموافقة على أنها اعتماد لسياسة تحصيل الأموال، أو كشف كلمات المرور لمستلم إداري، أو اختيار/تدوير مفاتيح إنتاجية، أو تفعيل إرسال حقيقي، أو نشر إنتاجي، أو تغيير D1 الحي، أو شراء خدمة مدفوعة. تظل هذه القرارات خاضعة لشروط الدستور وبوابات السلامة.
- لا دمج أو إغلاق PRs أو حذف/إعادة كتابة فروع؛ تبقى التغييرات مفتوحة وغير معتمدة حتى اكتمال الاختبارات والمراجعة.

## APR-0013 — توحيد وتنظيف توثيق الحوكمة ودمج مهارات المشروع
- الحالة: APPROVED / DOCUMENTATION-ONLY SCOPE
- التاريخ: 2026-12-27.
- موافقة المالك: طلب المالك التأكد من اكتمال التوثيق، وتنظيف ملفات الحوكمة وتوحيدها بحيث يكون ملف مسؤول واحد لكل وظيفة، وتحديث مهارات المشروع وحفظها داخل المستودع وربطها بسياق ChatGPT.
- النطاق: توحيد الفهرس، الدستور، خارطة الطريق، مرجع المهارات والفريق، منهجية التدقيق، سجل المخاطر، سجل الاختبارات، حزم الاختبار، وسجل تغييرات الحوكمة. دمج محتوى الملفات الأربعة المرفقة في الملفات المالكة بدل إنشاء نسخ موازية.
- حدود التنفيذ: لا حذف لملفات أو بيانات ذات محتوى فريد؛ لا تعديل في Android أو Backend خلال هذا الاعتماد؛ لا تشغيل اختبارات أو بناء أو CI أو PowerShell أو فحوص Runtime؛ لا دمج أو نشر.
- المخرجات: ملفات حوكمة مختصرة حسب وظيفة كل ملف، إحالات بدل تكرار التفاصيل، تسوية معرفات المخاطر المكررة مع جدول aliases، مشغّل اختبارات fail-closed حتى تفويض منفصل، ومرجع مهارات واحد في ENGINEERING_TEAM.md.
- الحالة النهائية لا تعتمد صحة كود التطبيقات ولا نتائج الاختبارات؛ تبقى كل التحققات التنفيذية NOT RUN.

## APR-0014 — اعتماد الصرف التلقائي بعد إقرار وسيلة الدفع
- الحالة: APPROVED / BUSINESS-POLICY DECISION
- التاريخ: 2026-12-27.
- موافقة المالك: اختار المالك الخيار (أ): عند اختيار العميل وسيلة الدفع، يمضي النظام تلقائيًا في الحجز والصرف دون انتظار دخول الإدارة.
- المعنى الدقيق: اختيار وسيلة الدفع هو إقرار من العميل فقط وليس إثباتًا للتحصيل. المالك يقبل هذا الأساس التشغيلي. يمنع وصف الطلب بأنه مدفوع/مُحصّل أو تسجيل تسوية مالية مؤكدة ما لم يوجد دليل منفصل.
- التنفيذ المسموح ضمن APR-0012: تعديل مصدر Backend على فرع PR #7 الحالي لتنفيذ انتقال العميل إلى الحجز والصرف التلقائي، مع idempotency وربط الحدث وذرية الحجز/الصرف والطابور قدر الإمكان، وتحديث الوثائق والمخاطر.
- القيود: لا تشغيل اختبارات أو بناء أو CI أو فحوص Runtime/PowerShell؛ لا D1 حي أو بيانات إنتاجية؛ لا رسائل WhatsApp حقيقية؛ لا تفعيل إرسال أو Cron في بيئة منشورة؛ لا نشر أو دمج أو خدمات مدفوعة. يجب أن يظل WHATSAPP_SEND_ENABLED معطلاً افتراضيًا، وأي غموض في نتيجة الإرسال لا يعاد صرفه.
- هذه الموافقة لا تعتمد صحة التنفيذ أو نجاح الاختبارات؛ التنفيذ يظل CODED / VERIFICATION PENDING حتى التحقق لاحقًا.

## APR-0015 — تأكيد اختيار الكارت كوحدة كاملة وسجل المخزون
- الحالة: APPROVED / REQUIREMENT CLARIFICATION
- التاريخ: 2026-12-27.
- موافقة المالك: أكد أن الاختيار العشوائي للكارت معتمد وسبق الاتفاق عليه، بشرط سحب الكارت كاملًا وعدم التبديل بين بياناته، وأن تقتصر العشوائية على اختيار الكارت مع ضبط سجل ما تم سحبه وما تبقى.
- النطاق الملزم: اختيار سجل كارت واحد مؤهل كاملًا؛ تسليم بياناته الأصلية المترابطة دون خلط حقول أو استبدال أو توليد/تعديل؛ ربط الصرف بهوية الكارت والطلب والعميل؛ تسجيل حركة المخزون والرصيد المتبقي بدقة مع منع التكرار والصرف المزدوج.
- لا يغيّر هذا التوضيح ترتيب التنفيذ أو بوابة Android/المزامنة أو سياسة الاختبارات. الاختبارات تظل غير مصرح بتشغيلها؛ لا إرسال حقيقي أو D1 حي أو نشر أو دمج.

## APR-0016 — اعتماد الإصدار التنفيذي 2.0 والتوثيق قبل/بعد كل خطوة
- الحالة: APPROVED / GOVERNANCE OPERATING RULE
- التاريخ: 2026-12-27.
- موافقة المالك: اعتمد المالك تحديث خارطة التنفيذ وتوزيع الأدوار والبرومبت التنفيذي، وطلب رفع التحديث إلى مستودع الحوكمة المركزي.
- القاعدة التشغيلية الملزمة: قبل كل خطوة تنفيذية، يجب الرجوع إلى الملفات الحاكمة الحالية في Governance Hub، والتحقق من المرحلة والقرارات والموافقات والمخاطر والاختبارات ذات الصلة، ثم تحديد النطاق والـSHA والتفويض المطلوب.
- بعد كل خطوة تنفيذية، يجب فحص النتيجة الفعلية والـdiff والـcommit/PR/branch، ثم تحديث الملفات المالكة في Governance Hub بالأدلة والحالة الصحيحة وما لم يُنفذ والمخاطر والخطوة التالية. لا تُسجل نتيجة غير مثبتة.
- لا تُنشأ نسخ موازية للوثائق الخمس التي أُعدت محليًا؛ يُدمج محتواها في الملفات المالكة القائمة وفق قاعدة Single Source of Truth.
- لا توسع هذه الموافقة صلاحية تشغيل الاختبارات أو البناء أو CI؛ يظل استثناء APR-0012 نافذًا حتى موافقة منفصلة. ولا تشمل الدمج أو النشر أو الرسائل الحقيقية أو D1 الإنتاجي أو الخدمات المدفوعة أو إعادة كتابة تاريخ Git.

## APR-0017 — تفويض محدود لاختبارات PIN وAndroid Keystore في TASK-0049
- الحالة: APPROVED / SCOPED TEST EXECUTION ONLY
- التاريخ: 2026-12-27.
- موافقة المالك: رد المالك «موافق» على طلب التفويض المستقل لتشغيل اختبارات PIN المحددة واختبار Keystore على جهاز Android.
- SHA المعتمد حصريًا: Android PR #3 head `f384d7310b3f9ad43eb4f8cba21e1262532899a0`.
- الاختبارات المسموح بها فقط:
  - `NC-AND-AUTH-013` — `SettingsRepositoryRobolectricTest.tamperedAttemptStateMacFailsClosed`
  - `NC-AND-AUTH-014` — `SettingsRepositoryRobolectricTest.missingAuthenticatedAttemptRecordWhileKeyExistsFailsClosed`
  - `NC-AND-AUTH-015` — `SettingsRepositoryRobolectricTest.missingKeystoreKeyWithPersistedRecordFailsClosedAndRekeys`
  - `NC-AND-AUTH-016` — `SettingsRepositoryRobolectricTest.legacyUnsignedAttemptStateMigratesWithConservativeCooldown`
  - `NC-AND-AUTH-017` — `PinAttemptStateMacInstrumentedTest.keystoreHmac_roundTripsAndRejectsModifiedPayloadAndSignature` على Android device/emulator.
- المسموح فقط هو تشغيل هذه الاختبارات على SHA المعتمد، مع أوامر Gradle الضرورية لتنفيذها. لا تشغيل لبقية الاختبارات أو كامل Test Pack، ولا CI أو GitHub Actions أو CircleCI أو PowerShell أو اختبارات Backup/Restore أو أداء.
- إذا تعذر توفير بيئة نظيفة على SHA المعتمد أو جهاز/محاكي فعلي لـNC-AND-AUTH-017، تسجل الحالة BLOCKED / NOT RUN ولا يستبدل بها اختبار بديل غير مكافئ.
- لا تشمل الموافقة تعديل المصدر أو تغيير إعدادات التشغيل أو دمج PR أو تغيير حالته أو نشر التطبيق أو إرسال WhatsApp أو تعديل بيانات المالك.
- تبقى جميع القيود الأخرى في APR-0012 وAPR-0016 نافذة خارج هذا الاستثناء المحدد.

## APR-0018 — تفويض محدود لاختبارات سلامة بيانات Android والنسخ الاحتياطي والاستعادة
- الحالة: APPROVED / SCOPED TEST EXECUTION ONLY; execution currently BLOCKED by environment.
- التاريخ: 2026-12-27.
- موافقة المالك: رد المالك الحرفي «موافق على APR-0018».
- SHA المعتمد حصريًا: Android PR #3 head `f384d7310b3f9ad43eb4f8cba21e1262532899a0` على الفرع `android/room-v2-backup-v3`.
- اختبارات المصدر المسموح بها فقط: NC-AND-CRYPT-001..006 وNC-AND-CRYPT-009..012 وNC-AND-BACKUP-IO-001..003 وNC-AND-BACKUP-CRYPTO-001. لا يُعاد أي اختبار PIN NC-AND-AUTH-013..017.
- اختبار Room Schema/KSP مسموح ضمن هذا النطاق، واختبارات Gradle المستهدفة فقط مسموحة عند توافر بيئة نظيفة على SHA المحدد. لا يُسمح بتشغيل Test Pack كامل أو اختبارات أخرى غير مذكورة.
- الاختبارات اليدوية المسموح بها على جهاز Android معزول وببيانات وهمية فقط: SAF save→reopen→restore roundtrip؛ Google Drive provider roundtrip إذا كان متاحًا؛ ترقية قاعدة v2 إلى v3؛ rollback عند فشل الاستعادة؛ إلغاء منتقي الملفات وأخطاء المزود؛ استمرار إدارة المخزون Offline؛ واستعادة نسخة محمولة بعد فقد مفتاح Keystore. يجب تسجيل معرفات مستقلة لهذه الاختبارات قبل تشغيلها.
- النطاق لا يسمح بتعديل مصدر التطبيق أو الاختبارات أو إعدادات التشغيل، ولا تغيير الفرع/SHA، ولا PowerShell، ولا CI/GitHub Actions/CircleCI، ولا بيانات حقيقية، ولا حذف أو إعادة تثبيت التطبيق الأساسي، ولا دمج/إغلاق/تغيير PR، ولا نشر أو WhatsApp أو D1 أو خدمات مدفوعة.
- إذا تعذر توفير Gradle/Android SDK وجهاز فعلي/بيانات اختبار معزولة، تسجل الاختبارات BLOCKED / NOT RUN. لا يُستبدل اختبار الجهاز الحقيقي بمحاكاة أو اختبار وحدة غير مكافئ.
- تبقى APR-0012 وAPR-0016 نافذتين خارج هذا الاستثناء المحدد. هذه الموافقة لا تغلق بوابة سلامة البيانات؛ الإغلاق يتطلب الأدلة المحددة والمراجعة المستقلة.

## APR-0019 — اعتماد مسودة مهمة إصلاح Backend للمبنى البحري وبدء مرحلة المراجعة المصدرية
- الحالة: APPROVED / SOURCE-REVIEW-ONLY START; IMPLEMENTATION REMAINS GATED.
- التاريخ: 2026-12-27.
- موافقة المالك: «تعتمد المسودة ابدا» لاعتماد مسودة مهمة Backend Plan-Aware Secure Card Issuance والبدء وفق ترتيبها.
- النطاق الذي بدأ: مراجعة المواصفة المعتمدة، وتثبيت خط أساس PR #7، ومراجعة مصدرية لقيم plan ومسارات إدخالها وحفظها في Android وBackend، وتوثيق العيوب والاعتماديات.
- لا توسع هذه الموافقة بوابة الميزة القائمة: FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md يحدد المرحلة A للمواصفات والمراجعة المصدرية فقط، ويمنع تعديل Android/Backend source قبل إغلاق بوابة Android backup/restore/schema/physical-device، كما يشترط جاهزية Android plan data وإغلاق متطلبات المزامنة الآمنة قبل تنفيذ Backend.
- لا تسمح هذه الموافقة بتشغيل اختبارات أو Build أو CI أو PowerShell أو Runtime checks أو D1 حي أو WhatsApp sends أو Cron أو نشر أو دمج أو خدمات مدفوعة. APR-0012 وAPR-0016 وبقية الدستور تظل نافذة.
- أي بدء لاحق لتعديل Backend source يتطلب أولًا إثبات إغلاق البوابة السابقة أو قرار مالك صريح مستقل يغير ترتيبها بعد عرض المخاطر والآثار؛ لا يُستنتج ذلك من اعتماد المسودة الحالية.

## APR-0020 — مراجعة جاهزية Android والمزامنة قبل ميزة المبنى البحري
- الحالة: APPROVED / SOURCE-ONLY READINESS REVIEW.
- التاريخ: 2026-12-27.
- موافقة المالك: «جهز مسودة للخطوة ونفذ»؛ التفويض يخص إعداد وتنفيذ مراجعة مصدرية لمدى جاهزية Android والمزامنة، ولا يجيز تنفيذ الميزة نفسها.
- Android baseline: PR #3، branch `android/room-v2-backup-v3`، HEAD `f384d7310b3f9ad43eb4f8cba21e1262532899a0`، base `security/encrypted-portable-backups` @ `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`.
- Backend baseline: PR #7، branch `feat/backend-reconcile-gravity-2026-12-26`، HEAD `1348d80479b7d62ef1014f73d7bce9a58bff6e60`، base `integration/reconcile-pr1-pr2-pr3-2026-12-26` @ `7651def287e6d3d41fdab966d69f441c54a66dec`.
- المسموح: قراءة مصدر Android لمسارات plan وRoom migration والنسخ الاحتياطي والاستيراد والتصدير ووجود/غياب مكونات المزامنة؛ وقراءة Backend schema والتشفير والـrouter وواجهات المخزون؛ ومقارنة النتائج بالمواصفة المعتمدة وDEC-0007/0008/0010؛ وتوثيق النتائج في ملفات الحوكمة المالكة.
- الممنوع: أي تعديل في مصدر Android أو Backend أو الاختبارات أو migrations أو الإعدادات؛ تشغيل اختبارات أو Build أو KSP أو PowerShell أو CI أو Runtime؛ الوصول إلى D1 أو قراءة سجلات/كروت فعلية؛ اختبار جهاز؛ تغيير branch أو SHA أو حالة PR؛ الدمج أو النشر أو تفعيل Cron أو إرسال WhatsApp حقيقي أو استخدام خدمة مدفوعة.
- لا يغير هذا التفويض ترتيب مراحل المواصفة `BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md` ولا يغلق بوابة Android backup/restore/schema/physical-device أو بوابات مزامنة الملكية والأمان. تبقى APR-0012 وAPR-0016 وAPR-0018 وبقية الدستور نافذة.
- نتيجة هذه المراجعة لا تُعد اختبارًا ناجحًا ولا إثباتًا تشغيليًا؛ أي تنفيذ لاحق يحتاج تفويضًا مستقلًا بعد إغلاق البوابات أو قرار مالك صريح يغير ترتيبها بعد عرض المخاطر.

## APR-0021 — تفويض تشغيل جميع اختبارات CardsDaoRobolectricTest في Worktree TASK-0054
- الحالة: APPROVED / SCOPED TEST EXECUTION ONLY.
- التاريخ: 2026-12-31.
- موافقة المالك: «موافق على تفويض تشغيل جميع اختبارات `CardsDaoRobolectricTest` في Worktree الحالي: `NetCards_PR2_Task4`».
- النطاق الدقيق: تشغيل جميع الاختبارات الموجودة في كلاس `com.example.cardsmanager.data.CardsDaoRobolectricTest` فقط، في Worktree المحلي `C:\\Users\\ashra\\Documents\\Codex\\NetCardsPP\\NetCards_PR2_Task4` وعلى حالته الحالية بعد إعادة التحقق من الفرع والـHEAD والـdiff.
- أمر Gradle المسموح: `:app:testDebugUnitTest --tests com.example.cardsmanager.data.CardsDaoRobolectricTest` مع إعدادات البيئة المحافظة الموثقة في TASK-0054 (Gradle 9.3.1، JDK 21.0.11، عامل واحد، `-Xmx1536m`، configuration cache disabled).
- المخرجات المطلوبة: exit code، نتيجة Gradle، JUnit XML لكل suite متأثر، عدد tests/skipped/failures/errors، أسماء الاختبارات، وتقرير HTML إن وجد. تُحفظ الأدلة خارج ملفات المصدر ولا تُعدّل ملفات التطبيق لأجل الاختبار.
- الشروط: لا تعديل مصدر، لا تعديل اختبارات، لا تغيير إعدادات Gradle أو Git، لا تشغيل أي Test class آخر أو testDebugUnitTest كامل، لا Build/APK إضافي، لا CI/GitHub Actions/CircleCI، ولا اختبارات جهاز أو Backup/Restore.
- المحظورات: لا Commit أو Push أو PR update أو Merge أو تغيير فرع/SHA أو reset/clean/stash/checkout أو حذف ملفات أو بيانات. لا إرسال WhatsApp أو D1 حي أو نشر.
- حدود الإثبات: التفويض لا يعني نجاح الاختبارات؛ كل نتيجة تصنف حسب JUnit الفعلي. إذا تغيرت الملفات أو الفرع/HEAD عن الحالة الموثقة، يتوقف التنفيذ وتُطلب مراجعة جديدة.
- لا يوسع هذا الاستثناء صلاحيات APR-0012 العامة، ولا يجيز أي اختبار خارج الكلاس المحدد.

## APR-0022 — استثناء Detached HEAD لتشغيل مجموعة CardsDaoRobolectricTest في TASK-0054
- الحالة: APPROVED / SCOPED TEST EXECUTION ONLY.
- التاريخ: 2026-12-31.
- موافقة المالك: «تعتمد»؛ اعتماد المسار الهندسي الأول: الإبقاء على Worktree الحالي في حالة Detached HEAD دون أي تغيير في Git، مع استثناء شرط اسم الفرع الوارد في APR-0021.
- SHA الأساسي المعتمد: `7032886170582bc0a4b9f748d14ce508054dd58e`.
- Worktree الحصري: `C:\\Users\\ashra\\Documents\\Codex\\NetCardsPP\\NetCards_PR2_Task4`.
- الحالة المسموح بها: Detached HEAD على SHA الأساسي أعلاه، مع التعديلات المحلية الثلاثة التي سبق التحقق منها فقط:
  - `app/src/main/java/com/example/cardsmanager/data/CardsDao.kt`
  - `app/src/main/java/com/example/cardsmanager/data/CardsRepository.kt`
  - `app/src/test/java/com/example/cardsmanager/data/CardsDaoRobolectricTest.kt`
- التفويض: تشغيل جميع اختبارات `com.example.cardsmanager.data.CardsDaoRobolectricTest` فقط باستخدام أمر Gradle وإعدادات البيئة المحددة في APR-0021.
- جميع قيود APR-0021 الأخرى تظل نافذة دون تغيير: لا تعديل مصدر/اختبارات/Gradle/Git؛ لا تشغيل أي Test class آخر أو testDebugUnitTest كامل؛ لا Build/APK إضافي أو CI أو اختبارات جهاز/Backup/Restore؛ لا Commit/Push/PR update/Merge؛ لا تغيير SHA أو Git state أو حذف ملفات/بيانات؛ ولا WhatsApp أو D1 حي أو نشر.
- شرط التوقف: إذا تغير HEAD أو ظهرت/اختفت/تغيرت الملفات المعدلة الثلاثة أو تغير Worktree، يتوقف التنفيذ ويطلب تفويض جديد.
- حدود الإثبات: هذه الموافقة تسمح بالتشغيل فقط ولا تفترض نجاح أي اختبار. يجب فحص JUnit XML الحديث وتوثيق النتائج الفعلية، مع بيان أن الاختبارات أجريت على commit الأساسي المذكور مع تعديلات محلية غير committed، لا على commit منشور.


## APR-0024 — اعتماد الخيار C لمسار مصالحة B/L/R/W المستقل
- الحالة: APPROVED / INDEPENDENT RECONCILIATION PATH; SOURCE PRESERVATION REQUIRED.
- التاريخ: 2027-01-02.
- موافقة المالك: «اعتمد وخلص. احنا ضيعنا وقت طويل. حاول تسرع العمل».
- القرار: اعتماد الخيار C كأساس وحيد لمسار المصالحة المستقبلي، مع إنشاء مسار مستقل يحفظ B/L/R/W ومصادرها وبصماتها وتواريخها، دون إعلان أي من B أو L أو R أو W مرجعًا تاريخيًا بديلًا أو حذف/استبدال أي منها.
- المصادر المثبتة:
  - B: `39cbb6d1ee88260dc96c35a773ea16e8f4ac05e7`
  - L: `f167381a8ae769139cd3c71fe104f8fde3554cc3`
  - R: `97bf2a20b4b4832bea2a4c397bdf020835a2dbcd`
  - W: اللقطة المستقلة `NC-GOV-W-SNAPSHOT-RECOVERY-001-20270102T090248Z-cfb94d9bf2814629b15ec91fadd947d8`؛ بصمات الملفات الثلاثة كما وردت في تقرير REVIEW-002.
- حدود الموافقة: تسمح بإنشاء مسار عمل مستقل وفرع مراجعة وتوثيق المصالحة المقترحة وإعداد عرض موحد قابل للتراجع. لا تسمح بتعديل أو إعادة كتابة مصادر B/L/R/W الأصلية، أو حذف أي تاريخ، أو تخصيص معرفات تاريخية بديلة، أو دمج/إغلاق/تغيير PR #3، أو دمج PR المصالحة، أو تغيير بيانات Android/Backend، أو تشغيل اختبارات/Build/CI، أو D1/WhatsApp/النشر/الخدمات المدفوعة. أي اعتماد نهائي للعرض الموحد أو تغيير مرجع الحوكمة المركزي يبقى قرارًا منفصلًا بعد مراجعة أدلة القبول.
- متطلبات الحفظ: لا تُستنتج محتويات W من بصماتها أو من تقرير المراجعة؛ يجب استرجاع الملفات الأصلية الثلاثة والتحقق من SHA-256 قبل إدراجها في المسار المستقل. تحفظ B/L/R بالـSHAs والملفات والتاريخ والإحالات الأصلية.
- PR #3: يبقى Draft/Open/Unmerged ودون أي تعديل.
