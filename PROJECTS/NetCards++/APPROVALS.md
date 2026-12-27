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


## APR-0006 — PR #7 reservation and test-harness repairs
- Date: 2026-12-27.
- الحالة: APPROVED (implementation scope only).
- النطاق: تعديل اختيار الكارت ليكون عشوائيًا على مستوى سجل الكارت الكامل؛ إصلاح Node/Python regression harness ليتوافق مع عقود lease/runtime/schema الحالية؛ إضافة assertions تغطي schema v6 وربط حقول الكارت.
- مكان التنفيذ: سلسلة PR #7 الحالية فقط، دون إنشاء فرع جديد.
- لا تشمل الموافقة تشغيل الاختبارات أو تثبيت الحزم أو CI أو الدمج أو النشر أو تشغيل D1 أو تفعيل Cron أو إرسال WhatsApp حقيقي. هذه الأعمال تحتاج تفويضًا مستقلًا عند الحاجة.


## APR-0007 — PR #7 follow-up regression fixes
- Date: 2026-12-27.
- الحالة: APPROVED (implementation only).
- النطاق: دعم D1 prepared statement methods بدون bind في test harness؛ تحويل أخطاء Webhook غير المتزامنة إلى HTTP 500 عبر catch boundary؛ إصلاح بيانات T06 لتتوافق مع unique index الخاص بـ(order_id, kind).
- التنفيذ: نفس فرع PR #7 الحالي، دون إنشاء فرع جديد.
- لا تشمل الموافقة تشغيل الاختبارات بعد الإصلاح أو تثبيت الحزم أو CI أو الدمج أو النشر أو عمليات D1 أو تفعيل Cron أو إرسال WhatsApp حقيقي.

## APR-0008 — PR #7 webhook test-fixture corrections
- Date: 2026-12-27.
- الحالة: APPROVED (implementation in test file only).
- النطاق: إصلاح اختبار فحص أحداث Webhook بإضافة Bearer authorization header للطلب الموثق، وتوحيد messages[0].from مع providerUserId في اختبار منع استعادة المحادثة بعد وجود حدث لاحق.
- مكان التنفيذ: نفس فرع PR #7 الحالي فقط.
- لا تشمل الموافقة تشغيل الاختبارات بعد التعديل أو تثبيت الحزم أو CI أو الدمج أو النشر أو D1 أو تفعيل Cron أو إرسال WhatsApp حقيقي.



## APR-0009 — PR #7 exact-SHA six-test batch
- Date: 2026-12-27.
- الحالة: APPROVED (test execution only).
- النطاق: تشغيل T01 npm run check وT02 npm test وT03 test:concurrency وT04 test:queue وT05 test:retry وT06 test:operations على SHA f81573eff820e256d79063d2da4820838cf29a7e فقط، في نسخة عمل مستقلة، دون تعديل ملفات أثناء الجولة.
- القيود: لا npm install/ci، لا GitHub Actions أو CircleCI، لا إصلاحات أثناء الاختبارات، لا Commit/Push/Merge/Deploy، لا عمليات إنتاج أو D1 أو Cron أو رسائل WhatsApp حقيقية.
- النتيجة: TEST-0012، PASS 5 / FAIL 1 / BLOCKED 0 / NOT RUN 0.


## APR-0010 — PR #7 admin invalid-status test fixture correction
- Date: 2026-12-27.
- الحالة: APPROVED (test-file implementation only).
- النطاق: إضافة Authorization: Bearer test-admin-secret إلى طلب status=UNKNOWN في backend/test/webhook_idempotency_integration.test.js، لأن مسار الإدارة يتحقق من المصادقة قبل التحقق من قيمة status.
- يجب الحفاظ على اختبار الطلب غير الموثق الذي يتوقع HTTP 401.
- مكان التنفيذ: فرع PR #7 الحالي فقط؛ دون إنشاء فرع جديد.
- لا تشمل الموافقة تعديل كود الإنتاج أو تشغيل الاختبارات أو تثبيت الحزم أو CI أو الدمج أو النشر أو D1 أو Cron أو إرسال WhatsApp حقيقي.


## APR-0011 — PR #7 exact-SHA six-test batch
- Date: 2026-12-27.
- الحالة: APPROVED (test execution only).
- النطاق: T01 npm run check؛ T02 npm test؛ T03 npm run test:concurrency؛ T04 npm run test:queue؛ T05 npm run test:retry؛ T06 npm run test:operations على SHA 2d66d329516f20a7df0492217629472955b7e865 فقط.
- القيود: بيئة عمل مستقلة وHEAD مطابق قبل/بعد؛ لا تعديل أثناء الجولة؛ لا npm install/ci؛ لا GitHub Actions أو CircleCI؛ لا Commit/Push/Merge/Deploy؛ لا D1 أو Cron أو رسائل WhatsApp حقيقية.
- حالة التنفيذ: BLOCKED / NOT RUN في جلسة ChatGPT الحالية لعدم توفر checkout أو جسر تنفيذ للأوامر على جهاز Windows. يلزم تنفيذها محليًا وتقديم سجل النتائج والأدلة.


## APR-0012 — PR #7 WhatsApp auto-issue random whole-card selection
- Date: 2026-12-27.
- الحالة: APPROVED (implementation and regression-test authoring only).
- النطاق: في نفس فرع PR #7 الحالي، تغيير اختيار الكارت داخل `backend/src/conversation_transaction.js::commitConversationEvent` من FIFO إلى `ORDER BY RANDOM()` مع الحفاظ على الحجز الذري وتحديث/ربط سجل واحد بواسطة card ID؛ وإضافة regression داخل `backend/test/webhook_idempotency_integration.test.js` لمسار WhatsApp auto-issue الفعلي للتحقق من عشوائية الاستعلام وترابط ID وusername وciphertext وplan والحالة والطلب.
- لا تشمل الموافقة تشغيل أي اختبار أو build أو تثبيت حزم أو CI أو عمليات D1 أو تفعيل Cron أو إرسال WhatsApp حقيقي أو merge أو deploy. أي اختبار لاحق يحتاج تفويضًا مستقلًا مربوطًا بـCommit SHA محدد.


## APR-0013 — PR #7 conversation session last-event CAS repair and organized regression
- Date: 2026-12-27.
- الحالة: APPROVED (bounded implementation and regression-test authoring only).
- النطاق: في نفس فرع PR #7 الحالي، إصلاح إرجاع `lastEventId` من `loadContext()` بحيث يطابق قيمة `conversation_sessions.last_event_id` الفعلية، وإضافة/توسيع regression لمسار WhatsApp auto-issue باستخدام جلسة قائمة لها previous non-NULL event ID، والتحقق من نجاح CAS وتحديث revision وlast_event_id مع اكتمال الصرف وربط سجل الكارت بالكامل.
- تنظيم الاختبار: تسجيله بمعرّف ثابت ضمن Backend Integration / Webhook Conversation Transaction / Auto-Issue، وإدراجه لاحقًا في حزمة الاختبارات المجمعة. لا يعني ذلك تشغيله الآن.
- لا تشمل الموافقة تشغيل الاختبارات أو syntax checks أو build أو تثبيت الحزم أو CI أو D1 أو Cron أو إرسال WhatsApp حقيقي أو merge أو deploy. أي تشغيل لاحق يحتاج موافقة منفصلة مرتبطة بـCommit SHA كامل.


## APR-0014 — إعداد حزمة Backend Integration على PR #7
- Date: 2026-12-27.
- الحالة: APPROVED (test-package organization and governance documentation only).
- النطاق: تنظيم حزمة Backend من ستة أوامر موجودة بالفعل في backend/package.json، وإدراج TEST-0015 ضمن تشغيل npm test عبر نمط test/*.test.js، وتثبيت خطة الحزمة على المرشح 21112a5a42c141529b4cf44024f6c2f79195bdf3 بانتظار إعادة التحقق من HEAD قبل أي تشغيل.
- لا تشمل الموافقة تشغيل أي اختبار أو syntax check أو build، ولا تثبيت الحزم أو CI أو D1 أو Worker أو Cron أو إرسال WhatsApp حقيقي أو commit/merge/deploy.
- أي تشغيل لاحق يتطلب موافقة مستقلة صريحة على SHA نهائي محدد ونطاق الأوامر والبيئة.

## APR-0015 — PR #7 NC-BE-BATCH-PR7-001 exact-SHA test execution
- Date: 2026-12-27.
- Status: APPROVED — execution completed as operator-reported.
- Scope: execute exactly T01 npm run check, T02 npm test, T03 npm run test:concurrency, T04 npm run test:queue, T05 npm run test:retry, and T06 npm run test:operations on Backend SHA 21112a5a42c141529b4cf44024f6c2f79195bdf3 only, in an isolated clean clone/worktree.
- Restrictions: no npm install/ci; no GitHub Actions/CircleCI; no source edits or mid-run repairs; no commit/push/merge/deploy; no production D1/Worker operations; no Cron activation; no real WhatsApp sends.
- Reported outcome: PASS 6 / FAIL 0 / BLOCKED 0 / NOT RUN 0; each command exit code 0; T02 reports 100/100 passing tests. Exact SHA and clean working tree reportedly unchanged before/after.
- Evidence boundary: operator supplied a detailed execution report and listed a local evidence directory with raw logs/metadata. The raw files have not yet been uploaded or independently inspected. Test status is therefore PASS — OPERATOR-REPORTED, not independently audited.
- No merge, production, staging activation, or deployment approval is granted.



## APR-0016 — Review uploaded evidence for NC-BE-BATCH-PR7-001
- Date: 2026-12-27.
- Status: COMPLETED — EVIDENCE REVIEW ONLY; not a new execution or merge approval.
- Scope performed: inspect the uploaded ZIP archive, validate its integrity and entry set, parse six test metadata files, compare raw stdout/stderr lengths and combined logs, verify the T02 TAP result and whole-card regression result, and compare pre/post snapshot claims.
- Outcome: archive integrity and internal consistency independently verified; six tests remain classified PASS — OPERATOR-EXECUTED / EVIDENCE-CORROBORATED for exact SHA `21112a5a42c141529b4cf44024f6c2f79195bdf3`.
- Limitation: no rerun or direct observation of the Windows host; no live D1, production Worker, Cron, WhatsApp send, deployment, or end-to-end production test.
- This record does not authorize PR merge, deployment, production activation, or any new test execution.
