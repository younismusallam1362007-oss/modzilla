# MODZILLA — Full-Stack Mobile App & Backend

تطبيق **MODZILLA** المتكامل لأصحاب السيارات الفريدة: سباقات وتجمعات دولية وأونلاين، بث مباشر مع نظام دعم مادي بعمولة منصة معقولة (25%)، ومتجر ذكاء اصطناعي (AI Store) يستورد قطع التعديل والغيار من Alibaba/AliExpress/Amazon بهامش ربح افتراضي (20%)، مع لغة وعملة تلقائية حسب الدولة.

## هيكل المشروع
- `database/schema.sql`: قاعدة بيانات PostgreSQL / Supabase كاملة.
- `backend/`: خادم Node.js + TypeScript + Express (إدارة الفعاليات، توكن Agora للبث، حساب عمولة الهدايا، وخدمة Gemini AI للمتجر).
- `mobile/`: تطبيق Flutter (أندرويد وiOS) جاهز للتشغيل مع تبديل تلقائي للغة (عربي/إنجليزي) والعملة حسب الدولة.

## خطوات التشغيل السريعة

### 1. قاعدة البيانات
نفّذ ملف `database/schema.sql` داخل Supabase SQL Editor أو PostgreSQL.

### 2. تشغيل الباك إند (Backend)
```bash
cd backend
cp .env.example .env
# ضع مفاتيح Agora و Gemini و AliExpress داخل .env
npm install
npm run dev
```

### 3. تشغيل تطبيق الموبايل (Flutter)
```bash
cd mobile
flutter pub get
flutter run
```
