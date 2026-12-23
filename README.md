# منايره | Manayra

تطبيق موبايل تكريمي بسيط للفنان المصري الراحل **محمد منير (الكينج)** (1954 – 2026)، مبني باستخدام **Flutter** ويعمل على **Android** و **iOS**.

A simple bilingual tribute mobile app for the late Egyptian icon **Mohamed Mounir ("The King")** (1954 – 2026), built with **Flutter** for **Android** and **iOS**.

## المميزات | Features
- **الاسم والأيقونة | Name & Icon:** `منايره` / `Manayra` مع أيقونة بصورة محمد منير (متكيفة لـ Android و iOS).
- **معرض الصور | Photo Gallery:** 3 صور محفوظة داخل التطبيق (تعمل بدون إنترنت) مع السحب للتنقل، والتكبير بالضغط مرتين أو بإصبعين، وفلتر أبيض وأسود.
- **الألبومات والأغاني | Albums & Songs:** دليل موثق يضم **20 ألبومًا ومجموعة** و **60 أغنية** (من *علموني عنيكي* 1977 حتى *باب الجمال* 2021 والأعمال السينمائية والتلفزيونية والمنفردة) مع البحث ونسخ اسم الأغنية والألبوم.
- **المفضلة | Favorites:** حفظ الأغاني المفضلة للوصول السريع إليها.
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

## ملاحظات ومصادر | Notes & Credits
- **حقوق الصوتيات:** لا يتضمن التطبيق أي ملفات صوتية محفوظة احترامًا لحقوق الملكية الفكرية.
- **مصادر الصور (Wikimedia Commons):**
  - Dortmund 2019 — Euku (CC BY-SA 3.0)
  - Cairo Concert 2016 — Alaa Helaly (CC BY-SA 4.0)
  - Hammamet International Festival 2017 — IssamBarhoumi (Wikimedia Commons)
