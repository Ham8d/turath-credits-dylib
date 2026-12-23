# TurathCredits.dylib

مكتبة **`.dylib`** خفيفة وأصلية لنظام iOS (معمارية `arm64`، متوافقة مع iOS 14 وما فوق بدون جلبريك وبدون الحاجة لـ CydiaSubstrate).

عند حقنها في تطبيقاتك (عبر **ESign** أو **Feather** أو **KSign** أو **Sideloadly**)، تعرض نافذة حقوق أنيقة لمرة واحدة عند فتح التطبيق تحتوي على:
- زر **قناة تليغرام** (`tg://resolve?domain=turath_st` مع تحويل تلقائي إلى `https://t.me/turath_st` في حال عدم توفر التطبيق).
- زر **كروب واتساب**.
- زر **متابعة للتطبيق** (مع إمكانية الإغلاق بالضغط خارج البطاقة).

## تعديل النصوص أو الروابط
يمكنك تعديل العنوان والوصف والروابط مباشرة من أعلى ملف [`src/TurathCredits.m`](src/TurathCredits.m).

## البناء عبر Codemagic
1. افتح [Codemagic](https://codemagic.io) وأضف هذا المستودع من GitHub.
2. اختر إعداد البناء عبر **`codemagic.yaml`**.
3. اضغط **Start new build** واختر **`Build TurathCredits iOS dylib`**.
4. بعد الانتهاء، حمّل **`TurathCredits-dylib.zip`** مباشرة إلى تطبيق الملفات في الآيفون وفك ضغطه لتحصل على ملف **`TurathCredits.dylib`** (أو حمّل `TurathCredits.dylib` مباشرة).
