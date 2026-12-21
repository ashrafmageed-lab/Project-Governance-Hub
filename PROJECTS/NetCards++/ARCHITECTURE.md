# NetCards++ Architecture

## NC-ANDROID
- Repository: https://github.com/ashrafmageed-lab/NetCards
- مسؤول عن تطبيق Android المحلي وإدارة المخزون وRoom والعمل Offline والنسخ والاستعادة.
- مصدر الحقيقة للبيانات المحلية أثناء Offline.

## NC-BACKEND
- Repository: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation
- مسؤول عن الطلبات وWhatsApp Webhooks والحجز والصرف والطوابير والإرسال الرسمي.
- مصدر الحقيقة لطلبات WhatsApp والحجز والصرف المركزي.

## حدود المزامنة
- هوية ثابتة وفريدة لكل كارت.
- لا يصبح الكارت متاحًا للصرف المركزي قبل مزامنته واعتماد حالته.
- المزامنة قابلة لإعادة التنفيذ دون فقد أو تكرار.
- هذه وثيقة حدود معمارية؛ لا تثبت اكتمال التكامل أو المزامنة.
