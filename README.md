# ويري | Weiri

تطبيق موبايل تفاعلي تكريمي للفنان المصري الراحل **محمد منير (الكينج)** (1954 – 2026)، مبني باستخدام **Flutter** ويعمل على **Android** و **iOS**.

An interactive bilingual tribute mobile app for the late Egyptian icon **Mohamed Mounir ("The King")** (1954 – 2026), built with **Flutter** for **Android** and **iOS**.

## المميزات | Features
- **الكليبات بصورتها الحقيقية | Official Clips & Thumbnails:** أكثر من 30 كليبًا موثقًا مع صورته الحقيقية مباشرة من YouTube ومشغّل مدمج داخل التطبيق (`WebView`) مع خيار التبديل لصفحة يوتيوب أو الفتح في تطبيق يوتيوب الرسمي.
- **تجربة تفاعلية | Interactive Experience:** شريط **Mini-Player** ثابت، تشغيل عشوائي (`Shuffle`)، بحث فوري، فلاتر حسب الحقبة الزمنية (`70–80` / `التسعينيات` / `الألفية` / `الحديثة`)، وقائمة `التالي / Up Next` داخل المشغل.
- **بدون صور شخصية داخل الواجهة | Clean UI:** تمت إزالة صور منير الشخصية من داخل شاشات التطبيق واستبدالها بصورة كل كليب الحقيقية وهوية لونية موسيقية (ليالي النيل / رمال أسوان).
- **الألبومات والأغاني بالترتيب الزمني | Chronological Discography:** جميع ألبومات محمد منير وأشهر أعماله السينمائية والمنفردة مرتّبة زمنيًا من **1977** حتى **2025** مع تفاصيل كل أغنية ونسخ اسمها أو البحث عنها على يوتيوب.
- **قصة حياته ومحطاته | Life Story & Milestones:** سيرة كاملة من الميلاد في أسوان (1954) حتى الرحيل (21 ديسمبر 2026) مع خط زمني تفاعلي مفلتر حسب المراحل.
- **اللغة والثيم | Language & Theme:** تبديل فوري بين **العربية (`RTL`)** و**الإنجليزية (`LTR`)**، وبين **الوضع الداكن والفاتح**.

## تحميل التطبيق | Download APK
يمكنك تحميل ملف [`releases/manayra.apk`](releases/manayra.apk) مباشرة من داخل هذا المستودع.

You can download [`releases/manayra.apk`](releases/manayra.apk) directly from this repository.

## التشغيل والبناء | Run & Build
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

## ملاحظة حقوق الملكية | Copyright Note
يتم عرض صور الكليبات وتشغيل الفيديوهات مباشرة عبر YouTube من القنوات الرسمية دون تضمين أي ملفات صوتية أو مرئية داخل التطبيق.
