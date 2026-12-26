# NetCards++ Roadmap

| المرحلة | الوصف | الحالة |
|---|---|---|
| PH-01 | التدقيق الكامل وتحديد المخاطر | IN_PROGRESS |
| PH-02 | إصلاح Android وحماية البيانات والاستعادة | IN_PROGRESS |
| PH-03 | إصلاح Backend والحجز وIdempotency والطابور | IN_PROGRESS |
| PH-04 | دورة الطلب والإرسال الرسمي | PROPOSED |
| PH-05 | المزامنة الآمنة | PROPOSED |
| PH-06 | اختبارات التكامل والفشل والتزامن والاستعادة | BLOCKED / لم تثبت |
| PH-07 | تشغيل تجريبي ببيانات اختبار | NOT_STARTED |
| PH-08 | مراجعة واعتماد المالك للإنتاج | NOT_STARTED |

## شروط القبول
- الحفاظ على وظائف Android القديمة والعمل Offline وعدم استخدام destructive migration.
- حماية كلمات مرور الكروت وPIN والنسخ الاحتياطية واختبار الاستعادة فعليًا.
- Webhook signature validation وIdempotency والحجز والصرف الذري.
- منع تكرار تسليم بيانات الكارت عند غموض إرسال WhatsApp.
- مزامنة آمنة قابلة لإعادة التنفيذ دون فقد أو تكرار.
- لا إعلان اكتمال قبل نجاح الاختبارات المطلوبة وموافقة المالك.


## نقطة التوقف المحدثة — 2026-12-26
- PH-01: التدقيق التأسيسي أُنجز، لكن إعادة التحقق من المخاطر مستمرة مع PR #6.
- PH-02: Android PR #1/#2 ما زالا Open Draft وغير مدمجين؛ البناء واختبارات Room/Backup/Restore غير مثبتة.
- PH-03: Backend PR #6 يحتوي تنفيذًا واسعًا للمراحل A/B/C/E1-E3 على schema v4، لكنه غير معتمد؛ توجد بوابات مانعة: إزالة GitHub Actions، إرسال ردود المحادثة، ربط Dispatcher trigger، ومراجعة دليل الاختبارات على SHA الدقيق.
- PH-04: غير مكتملة؛ لا توجد رحلة عميل مؤكدة من Webhook إلى ردود الطابور ثم الإرسال الرسمي.
- PH-05: لم تبدأ؛ لا عقد مزامنة معتمد ولا توحيد لهوية الكارت بين Room وD1.
- PH-06: BLOCKED / PARTIAL؛ سجل التشغيل المحلي 76/77 فاشل على SHA غير مثبت، وادعاء PR #6 بـ77/77 لم يُتحقق منه على رأسه.
- PH-07 وPH-08: لم تبدآ؛ لا تشغيل تجريبي ولا إنتاج دون موافقة المالك.

### ترتيب التنفيذ التالي
1. إغلاق ملاحظات PR #6 دون دمج.
2. إصلاح رحلة المحادثة والطابور التلقائي واختبارهما ببيانات وهمية.
3. تثبيت اختبار Backend على SHA محدد ببيئة معتمدة.
4. استكمال Android data-safety والاختبارات على فرع PR المتسلسل.
5. اعتماد عقد المزامنة بعد اكتمال أمان الطرفين.


### بوابة إضافية — توحيد سلسلة Backend
- PR #6 ليس امتدادًا لسلسلة PR #1→#2→#3؛ فرعه متباعد عن رأس PR #3 بمقدار 45 commit وعن فرع integration بمقدار 8 commits.
- توجد تعديلات متداخلة في index.js وoutbound.js وoutbound_dispatcher.js وwhatsapp_cloud_api.js والاختبارات.
- يمنع الدمج المباشر أو تشغيل فرعين متوازيين لنفس الوظيفة. يجب أولًا اعتماد رأس سلسلة واحد ثم إجراء reconciliation موثق دون إسقاط UNKNOWN/lease/idempotency fixes.


- مانع P0 جديد في PR #6: معالجة Webhook لا تمنع عاملًا ثانيًا من متابعة حدث حالته PROCESSING؛ يجب استعادة claim/CAS/lease من سلسلة PR #1→#2→#3 وإثبات اختبار التزامن قبل أي دمج.



## خارطة التنفيذ المعتمدة من المالك — 2026-12-26
**الحالة: APPROVED — خطة العمل الملزمة لاستكمال المشروع من نقطة التوقف.** تعتمد هذه الخارطة البرومبت التنفيذي السابق وتوزيع التخصصات الثمانية. وهي لا تلغي الدستور أو صلاحيات المالك ولا تعني أن التنفيذ أو الاختبارات قد اكتملت.

### أ. قاعدة الحفاظ على العمل عالي القيمة
- الفرع `integration/reconcile-pr1-pr2-pr3-2026-12-26` أُنتج باستخدام حصة شهر كامل من Gravity وفق إفادة المالك؛ لذلك يُعامل كأصل هندسي عالي القيمة ومحمي.
- يمنع حذفه أو استبداله أو إعادة كتابة تاريخه أو Force Push أو إسقاط أي Commit منه. لا يُعاد إنشاؤه من الصفر.
- يجب أولًا تثبيت SHA الحالي، ثم جرد كل Commit وملف واختبار، ومقارنته بسلسلة PR #1→#2→#3 وPR #6، وتحديد التغييرات الفريدة والتعارضات والمخاطر.
- لا يعني الحفاظ عليه اعتماد كل ما يحتويه. تُستخلص التغييرات السليمة انتقائيًا إلى سلسلة PR خطية واحدة بعد المراجعة، مع إبقاء الفرع الأصلي دون مساس.
- الفحص الحي الحالي: الفرع متقدم 8 commits على master، ويحتوي تغييرات في 20 مسارًا، منها اختبارات production-path وملف CircleCI. وهو متباعد عن فرع PR #3 (6 commits ahead / 43 behind)، لذا لا يُعلن أنه السلسلة الأساسية قبل المراجعة.

### ب. توزيع المسؤوليات الثمانية
1. **المعمارية وإدارة التنفيذ:** تحديد مصدر الحقيقة والعقود وحدود Android/Backend، إدارة الأولويات والاعتماديات، ومراجعة كل تغيير مع الدستور.
2. **Android:** صيانة المستودع القديم، حماية Room والترحيلات والنسخ الاحتياطية، الحفاظ على كل الوظائف والعمل Offline.
3. **Backend:** إصلاح Worker/Webhooks/المحادثات/الحجز/الصرف والطوابير وواجهات API.
4. **WhatsApp API:** التكامل الرسمي، التوقيع، القوالب، حالات الإرسال، وعدم تكرار تسليم بيانات الكارت.
5. **قواعد البيانات:** المعاملات والقيود الفريدة وAtomic Claim/Lease والترحيلات والاستعادة.
6. **الأمن:** التشفير وإدارة المفاتيح والأسرار والصلاحيات ومنع تسرب بيانات الكروت.
7. **QA:** جرد الاختبارات وتصميم وتشغيل اختبارات الوحدة والتكامل والتزامن والفشل والاستعادة، وتوثيق الدليل على SHA.
8. **DevOps والمراجعة المستقلة:** بيئات التشغيل المجانية المصرح بها، مراجعة الفروع والـDiff والتكلفة وسلامة سلسلة التوريد. GitHub Actions ممنوع ولا يستخدم.

### ج. تسلسل التنفيذ من نقطة التوقف
1. **تثبيت خط الأساس وحماية الفروع:** تسجيل SHA وحالة PRs والفروع، حماية فرع Gravity المذكور، وجرد commits/diffs قبل أي نقل للتغييرات.
2. **توحيد سلسلة Backend:** مقارنة PR #1/#2/#3 وفرع integration وPR #6؛ تحديد رأس canonical واحد، ثم reconciliation انتقائي دون Force Push أو إعادة كتابة تاريخ. الحفاظ على UNKNOWN/lease/idempotency الموجود.
3. **إصلاح Webhook P0:** تنفيذ Atomic Claim/CAS/Lease ومالك معالجة واضح يمنع عاملين من تنفيذ side effects للحدث نفسه؛ اختبار concurrent duplicate وcrash/reclaim.
4. **إكمال المحادثة والردود:** enqueue ذري idempotent لكل رد مرتبط بالحدث الوارد، ثم الإرسال خارج معاملة قاعدة البيانات؛ اختبار جميع حالات المحادثة عبر Worker fetch.
5. **تشغيل Dispatcher تلقائيًا:** scheduled() أو Queue consumer موثوق، bounded batches وleases وbackoff وسياسة UNKNOWN؛ يظل `WHATSAPP_SEND_ENABLED=false` افتراضيًا.
6. **مراجعة الأمن والبيانات:** تدقيق AES-GCM/AAD وربطها بهوية الكارت، تدوير المفاتيح والترحيلات، عدم ظهور plaintext في API/dashboard/logs، وسلامة backup/restore.
7. **تثبيت اختبارات Backend:** إصلاح/تفسير META_4 retryable، تشغيل الاختبارات في بيئة معتمدة غير GitHub Actions، وربط كل نتيجة بالـSHA والأمر والبيئة والمخرجات والـexit code.
8. **استكمال Android data safety:** مراجعة PR #1/#2 والفرع المتسلسل، Room migrations، التشفير، الاستيراد/التصدير، النسخ الاحتياطي والاستعادة، مع الحفاظ على الوظائف Offline.
9. **تصميم المزامنة:** بعد أمان الطرفين فقط، اعتماد Card ID ثابت وField Ownership وقواعد التعارض وإعادة التنفيذ الآمنة؛ لا مزامنة عمياء.
10. **التكامل والتشغيل التجريبي:** اختبارات طرف إلى طرف ببيانات وحسابات اختبار، ومنع إرسال حقيقي أو نشر إنتاجي حتى موافقة المالك.
11. **مراجعة ما قبل الإنتاج:** مراجعة مستقلة شاملة، نتائج اختبارات موثقة، runbooks واستعادة، ثم قرار المالك النهائي.

### د. بوابات القبول
- لا صرف مزدوج، ولا معالجة Webhook متزامنة مكررة، ولا تسليم بيانات كارت مرتين.
- لا رد عميل يظل Preview دون Queue/Dispatcher فعلي.
- لا Outbound Queue معلقة بلا Trigger موثوق.
- لا PASS دون دليل مربوط إلى SHA الدقيق.
- لا فقد بيانات Android أو destructive migration، والعمل المحلي لا يعتمد على الإنترنت.
- لا مزامنة قبل توحيد الهوية وملكية الحقول.
- لا GitHub Actions، ولا خدمات مدفوعة دون موافقة، ولا WhatsApp حقيقي أو نشر إنتاجي دون موافقة.
- لا دمج أو حذف فروع أو ملفات أو وظائف دون الصلاحية المطلوبة.

### هـ. نقطة الحالة الحالية
- تمت إزالة `.github/workflows/backend-ci.yml` فقط من فرع PR #6 بموافقة المالك؛ commit: `51e29a9521d11f2718cbe4610a00d6f99da2d739`. تم التحقق من غياب الملف. لم يتم تشغيل GitHub Actions.
- ما زالت ملاحظات PR #6 المتعلقة بـAtomic Webhook claim والردود وDispatcher والتشفير والأدلة وتباعد الفروع قائمة حتى إصلاحها والتحقق منها.
- فرع Gravity integration محفوظ، ولم يُدمج أو يُحذف أو يُعاد كتابة تاريخه.
- لا source tests نُفذت في هذه المرحلة، ولا دمج أو إرسال حقيقي أو نشر.


### Checkpoint — Gravity branch audit completed (2026-12-26)
**الحالة: REVIEWED / NOT MERGED / TESTS NOT RUN.**

- تم فحص محتوى الفرع المحمي `integration/reconcile-pr1-pr2-pr3-2026-12-26` دون تعديل الفرع. المقارنة الحية: 8 commits ahead of master و20 changed paths.
- تُحفظ منه كأصول مفيدة: اختبارات production-path، SQLite D1 harness، حجز ذري بمفتاح idempotency، تأكيد ذري مع إنشاء رسالتي النص والصورة، وOutbound leases ومحاولات وسجل نتائج وعزل delivery uncertainty.
- لم يكتمل تدفق WhatsApp: ردود المحادثة مجرد previews، ولا يوجد CONFIRM handler فعلي في المحادثة، ولا يتم enqueue لردود العملاء، ولا يوجد scheduled/Queue trigger لتشغيل Dispatcher.
- تطبيع Webhook في Gravity يعالج أول message/status فقط؛ يجب الاحتفاظ بفكرة التطبيع المتعدد من PR #6 بعد مراجعتها واختبارها.
- توجد فجوة استرداد: PROCESSING يمنع التكرار لكنه قد يبقى عالقًا بعد crash؛ لا نعيد تشغيله عميانيًا.
- اختبارات التزامن المحلية تستخدم SQLite connection واحدة وBEGIN IMMEDIATE؛ لا تثبت وحدها تزامن D1 الحقيقي.
- مانع دمج جديد: ترحيلان مختلفان يحملان رقم 0004/schema_version 4 بين Gravity وPR #6. يجب توحيد تاريخ الترحيلات قبل أي نقل للكود.
- مراجعة أمنية إضافية: مسار فك تشفير PR #6 لا يمرر card ID كـAAD رغم أن cipher يدعم AAD.

### ترتيب التنفيذ التالي بعد التدقيق
1. تثبيت exact head SHA للفرع المحمي وتسجيله دون تعديل الفرع.
2. إنشاء خريطة مقارنة ملف-بملف بين Gravity وPR #6 وسلسلة PR #1→#3، مع الحفاظ على جميع commits الأصلية.
3. حسم خطة ترحيلات D1 forward-only بعد التحقق من عدم وجود بيئة مطبقة لها؛ لا إعادة كتابة migration مطبقة.
4. دمج/إعادة تطبيق التغييرات المتوافقة فقط على سلسلة PR خطية، مع اختبار كل تغيير.
5. تنفيذ Webhook multi-event + event claim lease/recovery آمن + idempotent reply enqueue + CONFIRM/order journey + bounded scheduled dispatcher.
6. إصلاح AAD binding، ثم تشغيل الاختبارات على exact SHA في Runner مصرح به؛ CircleCI config الحالي manual-only ولم يُشغّل.
7. لا دمج أو نشر أو إرسال حقيقي قبل مراجعة المخرجات وموافقة المالك.


### P0 reconciliation findings — PR #6 outbound/webhook (2026-12-26)
- **Webhook claim:** PR #6 processes existing RECEIVED/PROCESSING events instead of rejecting/claiming atomically; restore one-owner claim semantics and add safe lease/checkpoint recovery.
- **Unknown send result:** PR #6 maps network/408/5xx outcomeUnknown to retryable failure. This can duplicate a card message if Meta accepted it before the response was lost. Preserve Gravity delivery_uncertain quarantine; retry only definite rejection.
- **Attempt ledger:** PR #6 does not guard outbound message result update with existence of the matching CLAIMED attempt. Restore the Gravity EXISTS guard and regression tests.
- These are P0 blockers and must be fixed before branch integration or approval. PR #6 follow-up comment: 8096889646.



### Checkpoint — first Gravity-based reconciliation PR opened (2026-12-26)
**الحالة: CODE WRITTEN / TESTS NOT RUN / DRAFT PR.**
- Protected Gravity branch exact SHA: `7651def287e6d3d41fdab966d69f441c54a66dec`; left unchanged.
- Working branch: `feat/backend-reconcile-gravity-2026-12-26`; Draft PR #7 targets Gravity branch, not master.
- New forward-only schema v5 resolves the two competing schema-v4 migration names without rewriting either existing migration.
- Outbound retry implementation now distinguishes definite retryable rejection from UNKNOWN acceptance; UNKNOWN remains quarantined; definite rejection uses bounded exponential backoff; permanent/exhausted failures are dead-lettered.
- New regression tests were added for schema, backoff timing and dead-letter rules. They have NOT been executed.
- Next work: operations dead-letter visibility; multi-event Webhook with safe claim/recovery; atomic idempotent conversation replies and CONFIRM; autonomous bounded Dispatcher; mandatory card-ID AAD; exact-SHA test batch.
- No merge, deploy, CircleCI, GitHub Actions or WhatsApp send.



### Checkpoint — multi-event Webhook processing added to PR #7 (2026-12-26)
- The working branch now normalizes all messages/statuses from all entries/changes in a Meta webhook batch.
- Each event uses an individual event hash, independent of its enclosing batch, to prevent false payload-conflict errors when the same event is retried in a differently composed batch.
- Worker processes events sequentially and retains Gravity's unique `INSERT OR IGNORE ... PROCESSING` claim semantics; duplicates do not repeat side effects; FAILED/legacy RECEIVED remain quarantined.
- New tests cover two-message batches and stable event identity across changed batch composition; tests NOT RUN.
- Latest head SHA: `b0c07e56d26d3fef95b063098c9e72c92bfd51d9`; PR #7 is Draft/open/mergeable, targeting Gravity baseline.
- Do not implement naive timeout reclaim for PROCESSING. Design fenced claim tokens/checkpoints and atomic side-effect guards first.



### Checkpoint — operations dead-letter visibility added (2026-12-26)
- API and dashboard now expose dead-letter counts, scheduled retry time, attempt cap, dead-letter timestamp, and a dead-letter filter.
- Manual requeue was deliberately not added in this batch; no admin-triggered retry/send operation is available yet.
- Python operations harness now applies schema v5 and includes a dead-letter fixture; NOT RUN.
- Latest PR #7 head `84bfcd473ebf18152f7e1d29be8c14b2da90ae1a`; 13 commits ahead / 0 behind protected Gravity baseline; Draft/open/mergeable and not merged.



### Checkpoint — card-bound encryption helper and delivery composer hardening (2026-12-26)
- Added versioned AES-256-GCM helper with mandatory stable card ID AAD and key-ring lookup for rotation.
- Updated customer and admin delivery composers to require matching lease, ISSUED state, and card ID AAD on decrypt.
- Added security and composer tests; NOT RUN.
- This is not yet an end-to-end encrypted card ingestion/send feature: no card import path was wired to encrypt with card ID, existing ciphertext/key lineage is not inventoried, and Dispatcher has no scheduled trigger. Keep sending disabled.
- Latest PR #7 head `91acf555586811e5f3e876147e3f28ee70bb8516`; 26 commits ahead / 0 behind Gravity; Draft/open/mergeable, not merged.
## Backend continuation checkpoint — conversation reply transaction (2026-12-26)
- Completed in code on the existing Gravity-derived PR #7 branch: v6 forward-only migration, fenced Webhook claims/recovery, session revision + last-event CAS, atomic customer/session/reply-outbox/audit/event completion, and source-event uniqueness.
- Reviewed order-completion session writer now increments the session revision to prevent stale Webhook state from overwriting COMPLETED.
- Regression tests were added but NOT RUN. A minimal isolated SQLite migration/trigger smoke check is not equivalent to the full test suite or D1 concurrency evidence.
- PR #7 remains Draft and unmerged; Gravity base SHA `7651def287e6d3d41fdab966d69f441c54a66dec` remains untouched.
- Next implementation sequence:
  1. Independently review the v6 migration and transaction diff; inventory every writer of conversation_sessions.
  2. Implement WhatsApp CONFIRM→idempotent reservation/issuance and enqueue card text/image/admin notification without double issuance.
  3. Design a bounded autonomous Dispatcher trigger with lease/backoff/unknown-outcome protections; keep real sends disabled.
  4. Run the exact-SHA test batch in an approved local runner and record each result separately.
## Backend customer journey audit gate — 2026-12-26
- Reviewed current PR #7 head `91acf555586811e5f3e876147e3f28ee70bb8516`; no backend code changes in this audit stage.
- Existing `reserveCard` / `confirmOrder` are only exposed through admin-authenticated endpoints. WhatsApp CONFIRM state is not connected to them.
- Blocking prerequisites discovered:
  1. Owner approval of payment policy: immediate issue on customer declaration vs hold until admin payment verification.
  2. Identify the real card ingestion path and ciphertext/key lineage; current branch has AES-GCM card-bound delivery decryptor but no production encrypt-on-ingest service.
  3. Define image media source and admin notification recipient/configuration. Existing queue/composer path is incomplete for those outputs.
- Next implementation must place reservation, issuance, order/session state, audit, and idempotent outbound records in one atomic DB transaction; preserve cardId-bound decryption; never reissue because of send failure/unknown outcome.
- No tests or runtime checks were run in this source audit. No merge, deployment, real sends, or GitHub Actions.


## Phase gate — Android inventory synchronization to D1 (owner decision: 2026-12-26)
- Approved direction: Android is the inventory source for WhatsApp stock; it synchronizes to Backend/D1.
- Current state: DESIGN/AUDIT REQUIRED; no sync implementation exists and no application code changed in this checkpoint.
- Gate A — Android data safety: trace backup/export/restore call chain; inspect active PR chain and historical Room schema; design immutable category/card UUIDs; replace destructive migration fallback only with complete forward migrations and fixture-backed restore tests.
- Gate B — Sync contract: define authenticated device identity, protocol version, batch limits, per-record revisions/idempotency, server acknowledgements, retry/outbox state, conflict handling, and deletion/tombstone semantics. Preserve Offline operation.
- Gate C — Backend ingestion: add an authenticated D1 inventory ingestion path; validate category/card identities and uniqueness; encrypt password at ingestion with AES-256-GCM and card UUID AAD; never log plaintext; keep incoming records unavailable until validation succeeds.
- Gate D — End-to-end proof: test fresh install, old database upgrade, backup/restore, duplicate batch replay, interrupted network, stale revision conflict, category rename/delete, Android local issue, central WhatsApp reservation/issue race, and no double issue. Every run tied to exact SHA. No GitHub Actions.
- Do not merge, deploy, enable real sending, or introduce paid services without owner approval.


## Additional blocking gate — offline issuance ownership
- Source audit of Android `CardsDao` / `CardsRepository` confirmed local dispense and undo/restore paths that work without a server; Backend D1 can independently reserve stock.
- A disconnected phone cannot inform D1 of a local dispense in real time. Therefore syncing the status later cannot prevent a central WhatsApp issue that happened first.
- Before sync coding, obtain owner approval for mutually exclusive per-card ownership/pools (LOCAL_ANDROID vs CENTRAL_WHATSAPP) or another formally safe allocation mechanism. Do not change or remove legacy offline dispense behavior without approval.
- Once approved, enforce the ownership invariant in Room UI/repository and D1 reservation SQL, then add race/failure tests proving no card can be issued by both paths.


## مرحلة تطوير مستقبلية — أرشيف التسليم والتحصيل وتذكيرات WhatsApp
**الحالة: PLANNED — متطلب معتمد من المالك، لم يبدأ التنفيذ.**
- جميع عمليات تسليم العملاء تتم من WhatsApp فقط؛ لا صرف Offline أو صرف عملاء من Android.
- Backend/D1 ينشئ سجل التسليم عند نجاح مسار الصرف المركزي، ويربطه بالعميل والطلب والكارت والفئة والقيمة ووقت التسليم.
- Android يعرض أرشيف العملاء والمديونيات والتحصيلات والفلاتر والتقرير الأسبوعي، مع تسجيل التحصيلات الإدارية ومزامنتها بأمان.
- تذكير أول بعد 72 ساعة من التسليم إذا بقي رصيد مستحق، مع إعادة التحقق من حالة التحصيل، ومنع التكرار وعزل DELIVERY_UNKNOWN.
- إذا تعذر التأكد من حداثة حالة السداد بسبب انقطاع Android أو مزامنة معلقة، يوقف الإرسال التلقائي ويحول التذكير للمراجعة بدل إرسال تذكير قد يكون خاطئًا.
- المرجع التفصيلي: `FEATURE_SPECS/CUSTOMER_DELIVERY_PAYMENT_ARCHIVE_AND_REMINDERS.md`.
- لا تبدأ هذه المرحلة قبل تدقيق Android backup/export/restore، واعتماد عقد المزامنة، وإكمال/تأمين دورة WhatsApp issuance. لا اختبارات أو تنفيذ مثبت حتى الآن.


## Android Phase 1 checkpoint — backup/export/restore audit (2026-12-26)
- Active chain reviewed: Android PR #1 `9693945b02ab85388ac6feb5e5f5689145f71c2c` → PR #2 `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`; both Draft/open/unmerged.
- Confirmed protections: encrypted portable backup; explicit warning for legacy plaintext; consistent Room snapshot; atomic DAO restore; PR #1 removes destructive migration fallback on the proposed chain.
- Blocking findings: repeated restore can duplicate categories/cards because local IDs are regenerated; malformed rows may be silently skipped; arbitrary card status values are accepted; no immutable UUIDs or backup version carrying stable identity; Room password fields remain plaintext at rest.
- UX gap: encrypted JSON is shared as text/plain and restore is manual paste; restore cancel does not clear passphrase/text state.
- This checkpoint is SOURCE AUDIT ONLY. No source edits/build/tests were performed. Do not mark Phase 1 complete.
- Next sequence: (1) settle safe restore merge semantics; (2) design category/card UUID Room v1→v2 migration and schema export; (3) version backup payload and retain v2 compatibility; (4) validate every record before one atomic import; (5) add end-to-end backup/migration/replay tests; (6) independent security/QA review; (7) run exact-SHA Android test/build batch locally. Only after this gate proceed to the Android↔D1 sync contract.


### Follow-up — stock import/export review (2026-12-26)
- Text/file stock import uses a separate path from portable backup restore. Replace mode is not transactionally atomic and may proceed with only valid parsed rows after deleting existing AVAILABLE cards; see RISK-0035 and AUD-IMPORT-001.
- Individual card export shares credential text as plaintext text/plain; it is not protected by BackupCrypto. DEC-0008 also requires a separate safe enforcement review of Android dispense/share customer paths.
- A limited isolated SQLite reproduction confirmed the SQL-level partial-write behavior only; real Room tests remain NOT RUN.


## Next Android implementation gate — Room v2 / backup payload v3
- Design recorded in `FEATURE_SPECS/ANDROID_BACKUP_V3_AND_ROOM_V2_DESIGN.md`.
- Implement on a new child branch from PR #2 head `74486212f2dfe6ab18e4dfc0d82d6f4b9acdbe2f`; do not branch from main or alter existing PR branches.
- Add stable UUIDs to categories/cards while retaining local Long IDs and foreign keys; Room v1→v2 migration must preserve every existing row and export schema JSON.
- Encrypted envelope format v3 remains unchanged; decrypted payload changes from schema v2 to backupVersion 3.
- Restore v3 is merge-only and UUID-idempotent; exact-match rows skip, conflicting same-UUID or unique-name rows reject the whole transaction.
- Legacy v2 stays behind explicit plaintext warning; receipt fingerprint blocks exact replay only. Separate v2 exports cannot be safely deduplicated.
- Fix replace-mode text import to validate all rows first and perform delete+insert in one Room transaction; reject invalid-row partial replacement by default.
- Do not implement Android→D1 sync yet. Do not merge. All tests/builds remain pending until exact-SHA local execution.


### Room v2 implementation progress — 2026-12-26
- Child branch android/room-v2-backup-v3 created from PR #2 head and verified before edits.
- Completed first implementation slice: stable UUID fields/unique indices, Room 1→2 migration, KSP schema export configuration, fresh seed UUIDs, and migration Robolectric test source.
- Latest Android SHA: 3119a1290a128d972207c4c2b8f109a7ed78dd17.
- Status: SOURCE WRITTEN; tests NOT RUN; schema JSON not generated. Backup payload v3/restore, atomic text import, DEC-0008 enforcement review, and independent QA remain pending. Do not start Android→D1 sync or merge.


### Android backup/restore implementation progress — 2026-12-26
- Implementation branch: android/room-v2-backup-v3; latest source head 4873381f152e2f83cde728b93ab7458c2676d7b2; Draft PR #3 targets security/encrypted-portable-backups.
- Source now includes Room v2 stable UUIDs and legacy receipt table; payload v3 writer/parser; strict validation; merge-only idempotent restore; v2 exact-payload receipt; atomic replace-mode import; invalid-row reject-all; DEC-0008 UI enforcement; restore state cleanup.
- Migration, backup/restore, conflict, receipt, and import rollback Robolectric tests are written but NOT RUN. Room schema JSON is not generated. No Android build or test PASS claimed.
- Next gate: local exact-SHA build/test and generated schema review, then independent review. Do not begin Android→D1 sync, merge, or production work until the gate is closed.


### Additional Android implementation updates — 2026-12-26
- Corrected CategoryEntity unique stableId @Index to match migration DDL.
- CategoriesScreen file picker no longer uses a no-op callback; selected documents flow through TextFiles and the atomic import path.
- Empty/all-duplicate replace source is rejected to prevent accidental clearing of AVAILABLE stock.
- Added tests for category UUID uniqueness, dangling category references, legacy receipt rollback, and empty replace source. All remain NOT RUN.
- Latest source head 6e0e9e485b4e165d4d909ae97b8dae956a8bc8c3; Draft Android PR #3 remains open/unmerged.


### Exact-SHA local verification support — 2026-12-26
- Added scripts/verify-room-v2-backup-v3.ps1 for the owner’s Windows checkout. It runs unit/Robolectric tests and assembleDebug, records branch/HEAD SHA, captures logs, and collects generated Room schema JSON. The script has not been run; this does not change test status.


### Google Drive-compatible file storage — 2026-12-26
- Added SAF CreateDocument/OpenDocument in Settings backup UI. User can choose Google Drive as a provider when available; backup is encrypted before writing. Restore can open the same document from Drive or device.
- Existing share flow and manual paste restore remain available. No direct Drive API or background sync.
- Unit-test source added for bounded document I/O; all tests and real-device Drive roundtrip remain NOT RUN. This feature is source-implemented but not yet verified operationally.


## Owner-approved feature — Al-Bahr Al-Mabni random plan selection (2026-12-26)
- Requirement approved: one category named `المبنى البحري`, with plans `5 GB` and `10 GB`; the plan is a card attribute, not a second category hierarchy.
- Customer flow: WhatsApp category → plan → payment-method declaration → order confirmation according to an explicit owner-approved payment policy.
- Customer fulfillment remains WhatsApp-only (DEC-0008). Android remains offline inventory administration; no customer dispense path.
- Randomness applies only to selecting an existing AVAILABLE card inside the exact category+plan. Do not generate/change passwords. Use Web Crypto CSPRNG with unbiased bounded sampling; never Math.random/FIFO/ORDER BY RANDOM.
- Detailed spec: `FEATURE_SPECS/BUILDING_ALBAHRI_RANDOM_PLAN_SELECTION.md`.
- Current status: SPECIFICATION RECORDED; source implementation NOT STARTED. The Android backup/restore gate remains open (exact-SHA build/tests, Room schema review, and physical-device Drive roundtrip not run). Do not begin backend implementation or sync until that gate closes, unless the owner explicitly approves a roadmap exception.


### Unified test-system implementation — 2026-12-26
- Completed materialization of the initial pack selector manifest and local Windows runner source under `TEST_PACKS/`.
- Next gate: independent PowerShell syntax/runtime review, verify manifest paths and package commands against the exact pinned application heads, then owner-run PACK-QUICK first.
- After that, run Backend and Android batches separately on their pinned clean checkouts and retain the exact evidence folders. Do not infer individual Test ID PASS from a suite-level result.
- Remaining manual/release gates remain unchanged: Android instrumentation and physical Drive roundtrip, generated Room schema review, real D1/Worker integration/scheduling, security/recovery review, and owner-approved staging.
- No test/build/CI was run as part of creating the pack system.


### Test pack implementation audit correction — 2026-12-26
- Backend command paths were checked against the actual PR #7 changed-file list and `backend/package.json`; commands now run from `backend/`.
- Removed dependency installation because the audited Backend package has no dependencies and no lockfile. Runner captures local toolchain metadata.
- Next action remains PowerShell validation, then PACK-QUICK before full test batches.



## New audit governance gate — AUDIT-MASTER-001 — 2026-12-26

- Adopted `AUDIT/MASTER_DEEP_ENGINEERING_AUDIT.md` as the canonical layered deep-audit protocol.
- Next audit activity is Phase 0 only: read-only repository, branch, PR, commit, source-of-truth, migration, test, and governance inventory across Android and Backend, using Governance Hub as the record source.
- Phase 0 must produce exact-SHA repository maps, PR/branch dependency graph, module/migration/test/runtime-entrypoint inventory, documentation/source discrepancies, prior-finding dispositions, and a prioritized Phase 1 plan.
- No application implementation, test edits, CI, merge, deployment, production operation, or real WhatsApp sends are authorized by this roadmap entry.
- Phase 1 and later layers remain gated on the Phase 0 report and explicit owner direction to proceed.


## AUDIT-MASTER-001 — Phase 0 completed — 2026-12-26
- **Status: COMPLETE / READ-ONLY.** The fresh repository/evidence inventory was completed against live Android, Backend, and Governance Hub snapshots.
- Android baseline: `main` @ `1a73065e1c480bf416fd1041f95e023f4c814473`; candidate PR #3 @ `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- Backend baseline: `master` @ `2d0faa8c7a82b5f86ad0af72635d300bb37b7b3a`; preserved Gravity integration @ `7651def287e6d3d41fdab966d69f441c54a66dec`; candidate PR #7 @ `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Governance PR #3 remains Draft/open/unmerged. Test pack pins and stale test-register metadata were corrected on the Governance branch only.
- New findings: AUD-GOV-001 (verified governance correction), AUD-GOV-002 (diverged PR chains), AUD-GOV-003 (unlinked Android branch candidate), AUD-GOV-004 (stale PR descriptions). Existing product/runtime risks remain open.
- Tests/build/CI/PowerShell/Android schema/D1/Worker/Meta/deployment were NOT RUN. All test packs remain deferred to 2026-12-27.
- **Phase 1 is NOT STARTED.** It requires explicit owner direction after review of the Phase 0 report. No application code, tests, migrations, branches, PR metadata, or production resources were changed.


## AUDIT-MASTER-001 — Phase 1 authorized / in progress — 2026-12-26
- Owner explicitly authorized Phase 1 after Phase 0 completion.
- Status: **IN PROGRESS / READ-ONLY**. No application code, test, migration, branch, PR metadata, deployment, or production resource was changed.
- Current source pins: Android PR #3 `7955e4f404614825311d8173f2d07cc827ab6bdf`; Backend PR #7 `4a92c0f4b066a68b6a16e009a2f3691b853363bf`.
- Initial flow trace confirms Android local Room CRUD/import/backup remains disconnected from D1; customer conversation reaches CONFIRM but does not reserve/issue; outbound queue/provider modules are not wired to a Worker trigger; delivery callbacks update message rows only.
- Findings recorded: AUD-SYNC-001, AUD-AND-001, AUD-AND-002, AUD-SEC-001, AUD-BE-001. Existing Backend blockers and payment/plan-policy risks revalidated in RISKS.md.
- All tests remain NOT RUN / DEFERRED until 2026-12-27. No CI, build, D1, Worker, Meta or WhatsApp activity.
- Phase 1 exit is NOT YET MET. Continue read-only trace and independent review; Phase 2 remains gated.


## AUDIT-MASTER-001 — Phase 1 completed — 2026-12-26
- **Status: COMPLETE / READ-ONLY SOURCE TRACE.** Owner authorized Phase 1 after Phase 0.
- Traced Android local Room/import/backup/restore; Backend webhook/session/outbox; admin reservation/issuance; outbound queue/provider/status callbacks; and cross-system data ownership.
- Consolidated findings: AUD-SYNC-001, AUD-AND-001, AUD-AND-002, AUD-AND-003, AUD-SEC-001, AUD-BE-001, AUD-BE-002. Existing Backend release blockers remain open as recorded in RISKS.md.
- No Android/Backend source, tests, migrations, branches, PR metadata, deployment settings or production resources changed.
- No tests/build/CI/D1/Worker/Meta/WhatsApp send was run. All test packs remain deferred until 2026-12-27.
- **Phase 2 Android deep audit is NOT STARTED** and requires explicit owner direction. The Android backup/restore verification gate remains pending; no implementation begins from this report.


## AUDIT-MASTER-001 — Phase 2 Android deep audit completed — 2026-12-26
- **Status: COMPLETE / READ-ONLY SOURCE REVIEW.** Owner selected option 2 and authorized Android deep audit.
- Reviewed Room v2 schema/migration, card/category entities, DAO/repository operations, imports, backup v3 encryption/restore, document I/O, PIN gate, history/trash/export paths, manifest and build configuration at Android PR #3 SHA `7955e4f404614825311d8173f2d07cc827ab6bdf`.
- New findings: AUD-AND-004 (trash restore changes prior ISSUED to AVAILABLE), AUD-AND-005 (PIN gate does not relock on background and unlocked saved state can persist), AUD-AND-006 (unbounded text import), AUD-AND-007 (backup crypto/JSON processing on UI dispatcher), AUD-AND-008 (non-atomic full reset). Details in RISKS.md and EXECUTION_LOG.md.
- Positive source observations: non-destructive v1→v2 migration candidate; stable UUIDs; encrypted AES-256-GCM portable backup; transactional merge restore and replace import; no INTERNET permission in candidate.
- No application source/tests/migrations/branches/PR metadata changed. No Gradle/PowerShell/schema/test/device/SAF/Drive operation was run.
- Test packs remain NOT RUN / DEFERRED until 2026-12-27. No GitHub Actions/CircleCI, merge, deployment or real WhatsApp send.
- **Phase 3 is NOT STARTED** and requires explicit owner direction. No remediation is authorized by this audit report.

## AUDIT-MASTER-001 — Phase 3 detailed remediation plan — 2026-12-26
**Status: PLAN COMPLETE / IMPLEMENTATION NOT AUTHORIZED.** Owner selected option 3. This section defines the proposed sequence only; it does not start application changes.

### Planning baselines
- Android PR #3: 7955e4f404614825311d8173f2d07cc827ab6bdf (Draft/open/unmerged).
- Backend PR #7: 4a92c0f4b066a68b6a16e009a2f3691b853363bf (Draft/open/unmerged).
- Governance PR #3 head before this plan: b72417fa706c3fe6ce2f102b63edf5b33fd9ad41 (Draft/open/unmerged).
- DEC-0002, DEC-0007 and DEC-0008 remain binding: Android owns local Offline inventory; backend owns WhatsApp orders/reservation/issuance/delivery; customer fulfillment is WhatsApp-only; sync must be explicit, idempotent and non-destructive.
- Gravity integration branch remains protected under APR-0006/DEC-0006. No PR chain, branch or source pin is changed by this plan.

### Recommended remediation sequence

#### Gate 0 — Preserve evidence and reconcile source lineage (no code change)
- Freeze the exact Android PR #3 and Backend PR #7 source pins for each remediation task.
- Review divergent/parallel PR chains and preserve the Gravity-generated integration branch; do not delete, force-push, merge or rewrite history.
- Reconcile candidate diffs against the legacy app and current PR chain before selecting a single linear follow-on PR path per repository.
- Exit: one documented task-to-branch/PR/SHA map, with no unreviewed source replacement. This gate does not require merging existing PRs.

#### Wave 1 — Android inventory-state integrity (highest Android priority)
- AUD-AND-004: correct trash round-trip so a previously ISSUED card cannot become AVAILABLE; retain the prior state and issuedAt or constrain trash eligibility with a reviewed reversible model. Handle existing TRASH rows with unknown prior state conservatively; never infer AVAILABLE.
- AUD-AND-002 / RISK-0027: resolve the legacy Undo/local-issuance semantics under DEC-0008. Preserve history and legacy data; prevent Android from acting as a customer fulfillment channel. Do not silently delete old controls or rewrite historical ISSUED records.
- AUD-AND-003: define and enforce an administrative-only export/share boundary. Preserve legitimate backup/export and inventory administration; do not allow this path to become a substitute WhatsApp customer fulfillment route.
- Exit: no Android operation can turn a previously issued/centrally owned card into centrally eligible stock; existing history and export data remain recoverable.

#### Wave 2 — Android at-rest protection and recovery
- AUD-AND-001 / RISK-0001: choose a vetted Room-at-rest encryption design after compatibility, licensing, key-recovery and performance review. Use Android Keystore-backed key protection; define recovery before migration. Do not assume backup-file encryption protects Room.
- RISK-0036 / RISK-0034: verify Room v1→v2 migration, UUID uniqueness, legacy V2 backup limitations, V3 merge semantics and replay receipts. No destructive migration; no username/password/category-name heuristic deduplication.
- Require a verified pre-migration backup, transactional migration, row/relationship counts, rollback/recovery procedure and real restore drill before treating this gate as closed.
- AUD-AND-005: define PIN background/timeout policy, then implement lifecycle-aware relocking and safe saved-state behavior. PIN remains an additional UI gate, not a substitute for database encryption.
- Exit: old installs and backups remain recoverable; no credential loss; at-rest protection and PIN lifecycle are independently verified.

#### Wave 3 — Android reliability and bounded resource use
- AUD-AND-006: measure realistic inventory files, set owner-reviewed byte/row limits, enforce them during streaming, reject malformed UTF-8 and provide recoverable errors without changing accepted formats.
- AUD-AND-007: move JSON/crypto CPU work off Main while preserving Room and document I/O boundaries; maintain cancellation/error safety and never log plaintext or passphrases.
- AUD-AND-008: make full reset atomic while retaining explicit confirmation and existing user-visible behavior.
- Exit: bounded import, responsive backup/restore and all-or-nothing reset; legacy import/export/backup functions preserved.

#### Wave 4 — Backend security, webhook idempotency and recoverability
- AUD-SEC-001: enforce unsigned-webhook rejection at the actual Worker entry/config boundary; allow unsigned requests only in an explicitly isolated local development mode. Verify deployed configuration separately before any production claim.
- RISK-0016 / RISK-0020 / RISK-0027 / RISK-BE-WEBHOOK-RECOVERY-0001: retain unique provider-event identity, atomic claim/CAS, lease/token fencing and idempotent side effects; design bounded lease renewal/reclaim and an audited operator recovery path for quarantined legacy/FAILED rows. Never blindly replay partial side effects.
- RISK-0029: inventory every session writer before relying on revision fencing.
- Exit: duplicate webhook deliveries and worker crashes cannot repeat side effects; stale workers cannot commit; quarantined events have a controlled, auditable recovery process.

#### Wave 5 — Backend card ingestion, encryption and key lifecycle
- RISK-0026 / RISK-0031 / RISK-BE-CARD-ENCRYPTION-WIRING-0001 / RISK-BE-CARD-CRYPTO-WIRING-0001 / RISK-BE-CARD-KEY-LIFECYCLE-0001: inventory actual existing card rows, ciphertext formats, key IDs and key lineage without exposing plaintext. Define one approved ingestion boundary that encrypts before D1 persistence using AES-GCM with immutable card UUID as AAD.
- Define key provisioning, protected backup/escrow, rotation, historical-key retention, restore and emergency recovery. Define a reversible/forward-only migration for any legacy rows and verify each record before retiring old material.
- Do not connect customer issuance/decryption to unverified legacy ciphertext. Do not log credentials or return plaintext through admin APIs.
- Exit: every centrally eligible card has a known identity, accepted category/plan, verified ciphertext format and recoverable key lineage; failure cannot partially import or lose stock.

#### Wave 6 — Backend customer order and payment-policy gate
- RISK-BE-CUSTOMER-ORDER-FLOW-0001: design the WhatsApp CONFIRM-to-order handoff with stable idempotency identity, atomic reservation/issuance and explicit state transitions. Customer-facing flow must not depend on admin-only routes.
- RISK-BE-PAYMENT-SETTLEMENT-0001 / RISK-0033 / RISK-0040: owner decision is required before implementation. A payment-method declaration is not settlement evidence. Do not infer payment success.
- RISK-0039: only after verified ingestion and the owner-approved inventory/sync contract, implement canonical plan filtering and cryptographically secure random selection within category + plan + AVAILABLE. Include plan in idempotency comparison and retain conditional atomic reservation.
- Exit: duplicate customer confirmations cannot create duplicate orders or issue twice; plan isolation is exact; no issuance occurs under an unapproved payment policy.

#### Wave 7 — Backend outbound dispatch and delivery reconciliation
- RISK-BE-OUTBOUND-TRIGGER-0001 / RISK-0012 / RISK-0025 / RISK-0028: wire one bounded autonomous dispatcher trigger only after queue claim/result, lease, retry and uncertainty semantics pass review. Verify current free-tier limits/cost first; no paid service without approval.
- RISK-0023: network errors, timeouts and ambiguous 5xx outcomes must enter UNKNOWN/uncertain quarantine, never an ordinary retry. Retry only definitive provider rejection classes under documented policy.
- RISK-BE-WHATSAPP-WINDOW-0001: integrate service-window decision and approved template selection.
- RISK-0032: define image/media source and lifecycle; admin notifications require recipient allowlist and payload minimization. Do not include plaintext credentials unless the owner explicitly approves necessity and access controls.
- AUD-BE-001 / AUD-BE-002: reconcile provider callbacks to order/card delivery state and immutable delivery archive; handle callbacks arriving before provider_message_id persistence with a durable unmatched-callback/reconciliation path.
- Exit: queued messages have a demonstrated trigger, delivery outcomes are auditable, uncertain sends are quarantined, and status callbacks cannot be silently lost.

#### Wave 8 — Android-to-D1 synchronization (after Android recovery and Backend ingestion gates)
- AUD-SYNC-001 / RISK-0026: design versioned authenticated sync with stable UUIDs, per-record revisions, local outbox, idempotency keys, server acceptance acknowledgements, tombstones, retry/backoff and explicit conflict ownership.
- Android remains local source of truth while Offline. Backend/D1 alone owns central reservation/issuance/delivery state. Local ISSUED/Undo/Trash changes must never overwrite central state.
- Server validates identity/category/plan and encrypts credentials before persistence; a card becomes centrally AVAILABLE only after acceptance. Sync is replay-safe and cannot erase or overwrite local records on conflict.
- Do not add network permission or sync code until protocol, authentication, key handling, schema and conflict rules are reviewed and approved.
- Exit: repeat sync, interrupted sync, cross-device restore and conflicting updates cause no loss, duplication or central re-opening of issued stock.

#### Wave 9 — Integrated verification and staged release readiness
- Execute only after the owner separately authorizes testing, on exact recorded SHAs. First run static/fast checks, then Android migration/backup/restore and state-transition packs, Backend unit/contract/database/queue/webhook packs, and finally cross-system failure/concurrency tests.
- Distinguish SQLite harness evidence from actual Cloudflare D1 behavior; production D1 is not touched for tests without separate authorization.
- GitHub Actions remains prohibited due exhausted quota; CircleCI is not authorized. Use a reviewed local/free runner only after explicit test authorization; preserve evidence outside the source checkout.
- Staging uses synthetic inventory, test recipients and approved Meta test resources only. No production sends, deployment, paid service or production cutover without separate owner approval.
- Exit: all critical acceptance criteria pass with exact-SHA evidence; failures and blocked tests are visible; backup/restore, duplicate issue, ambiguous send, webhook replay and concurrency scenarios are demonstrated safe.

### Cross-wave hard gates
1. No sync before Android backup/migration and Backend encrypted-ingestion gates close.
2. No customer issuance before payment policy, card ciphertext/key lineage and atomic order flow are approved and verified.
3. No autonomous outbound trigger before unknown-outcome quarantine, lease fencing, provider policy and delivery reconciliation are complete.
4. No real customer send, production deployment, paid service, merge, destructive data change or branch deletion without separate explicit approval.
5. All existing tests are inventoried and reused before adding new ones; proposed IDs in TEST_REGISTER.md remain proposals until mapped to existing coverage.

### Owner decisions required before the relevant implementation waves
- Payment policy: is selecting a payment method sufficient to issue, or is separate admin/provider confirmation required?
- PIN lock: immediate relock on background, or a specified grace timeout?
- Administrative export: which roles/actions may export credentials, and may the OS share sheet target messaging apps?
- Card image: owner-approved media source and maintenance responsibility.
- Admin notification: approved recipient(s) and whether credentials are ever required.
- Import limits: confirm acceptable maximum inventory file size/row count after measuring current real-world files.
- Encryption recovery: owner-approved key backup/escrow and recovery authority.
- Test execution: explicit start authorization after the deferred date; no automatic run.

### Phase 3 exit
The remediation sequence, dependencies, acceptance gates and owner decisions are documented. **No implementation is started by Phase 3.** Phase 4 (first implementation wave) requires a separate explicit owner instruction identifying the authorized scope.


## AUDIT-MASTER-001 — Phase 4 first Android inventory-integrity wave — 2026-12-26
- Authorization: APR-0009, limited to the first Android inventory-integrity wave.
- Android branch: `android/room-v2-backup-v3`; implementation head: `2f3a7e6de5009d0dfe77d4c0f3ae4f7f4ce52b30`; PR #3 remains Draft/open/unmerged.
- AUD-AND-004: trash restore state-preservation code written; verification pending.
- AUD-AND-002: guarded local undo and explicit local-only confirmation written; verification pending.
- AUD-AND-003: export warning confirmation written; true admin-role authorization remains an owner decision.
- Added test source only. Tests/build/schema/device/CI NOT RUN.
- No application data changed; no schema migration; no merge or deployment.
- Next gate: independent source review and owner decision on actual admin export authorization. Test packs remain deferred and require explicit test-run authorization.

### APR-0010 — Android credential export PIN gate (2026-12-26)
- Owner-approved and coded on the existing Android implementation branch: require current administrator PIN before every category export and pre-purge export; fail closed when no PIN is configured; require current PIN before changing an existing PIN.
- This is an Android local export control only. Backend/WhatsApp autonomous customer delivery remains unchanged and requires no owner action.
- Status: CODED / NOT VERIFIED. Build, tests and device validation remain deferred; do not merge until evidence and independent review.

### APR-0011 implementation checkpoint — Android Room credential encryption
- Owner approved implementation of AUD-AND-001 / RISK-0001.
- Android source now contains a Keystore-backed AES-256-GCM field-encryption design with stable UUID AAD, Room v2→v3 transactional table rebuild, v1→v2→v3 migration path, and one-time SQLite secure-delete/WAL/VACUUM cleanup.
- Portable encrypted backup v3 remains unchanged; legacy v2 import is still explicitly confirmed and writes encrypted local rows.
- Implementation is CODED / VERIFICATION PENDING. Android source commit: 2a92f2b3c308d004fb870ae22780681fe532324a. Android PR #3 remains Draft/open/unmerged.
- No build, test, generated Room schema, CI, physical-device migration or restore drill has run. No user data was read or changed.
- Wave 2 is NOT COMPLETE. Before any release/update to existing stock, require a verified encrypted portable backup, exact-SHA migration and backup tests, generated schema review, physical-device upgrade/restore and independent security/DB review. Do not start Android→D1 sync before these gates close.
- Keystore recovery remains dependent on the owner-held encrypted portable backup/passphrase; key escrow/rotation is not implemented. No merge, deployment or production action is authorized.

### APR-0011 independent review checkpoint
- Source-only review performed against Android head 2a92f2b3c308d004fb870ae22780681fe532324a.
- Review found: first-open cleanup currently runs for fresh databases too (REV-AND-001); generated Room schema JSON is absent from branch (REV-AND-002); no test covers the 256-row migration batch boundary (REV-AND-003).
- These findings are open; no code was changed during review. All tests remain NOT RUN.
- Next: resolve or explicitly accept the cleanup behavior, add 257+ row and startup/failure coverage, then generate/review schema through an authorized Gradle/KSP build. Do not run tests or builds until separate owner authorization.

### APR-0011 review remediation checkpoint — Android 4d63aef786ef83c2ef2de03a64f867e3d2820cad
- Source update fixes unnecessary fresh-install VACUUM/checkpoint by marking a newly created DB as already clean; legacy migrated DB retains one-time cleanup.
- Added 257-row migration test crossing the 256-row batch boundary and a fresh database startup marker test. Both NOT RUN.
- Prepared an exact-SHA Windows script to run KSP schema generation, unit/Robolectric tests and debug build; script requires clean worktree and exact SHA. It is NOT executed or PowerShell-validated.
- Next gate: owner authorizes Windows verification batch; then inspect SUMMARY/logs/generated Room schema. Keep PR Draft/unmerged. No CI, merge, release, or device update.
- Outstanding: checkpoint-busy behavior test and generated Room schema JSON. Exact batch SHA: 4d63aef786ef83c2ef2de03a64f867e3d2820cad.


## 2026-12-27 — source remediation checkpoint under APR-0012
- Android Phase 4 follow-on source remediation written for AUD-AND-005/006/007/008: lifecycle PIN relock, bounded strict-UTF8 text import, background backup crypto/JSON, and atomic full reset. Latest Android PR #3 head: d0a4abdfe5bf42d99f95d927c8a07c56fe5af3dd. Status: CODED / VERIFICATION PENDING.
- Backend PR #7: fixed conversation session event-fence projection and connected runtime configuration validation to Worker request entry. Latest Backend head: 4cf69d543ca5f519d26f74f7d4a5dd2eccc3322c. Status: CODED / VERIFICATION PENDING.
- Next source-only priority: independent source review of the newly modified files; inspect and remediate remaining safe, unambiguous Android/Backend defects without crossing owner policy boundaries.
- Blocked pending prerequisites/decisions: customer order/payment authorization semantics; card ingestion encryption/key lifecycle; scheduled dispatcher and compliant template/media composition; delivery-status archive and unmatched callback recovery; Android↔D1 sync; production configuration/secret provisioning.
- Test execution remains explicitly excluded by APR-0012. No build, tests, CI, device run, D1 operation, real WhatsApp send, deployment, merge, or production activation.
