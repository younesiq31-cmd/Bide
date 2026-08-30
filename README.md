# AutoHub Iraq — Phase 2 Connected

نسخة Flutter + Node.js + PostgreSQL/PostGIS مرتبطة فعلياً عبر REST API.

## ما تم ربطه
- Flutter Home → `GET /api/v1/cars`
- تسجيل الدخول/التسجيل → `/auth/login` و `/auth/register` مع JWT
- المزادات المباشرة → `/auctions/live`
- تقديم المزايدات → `/auctions/:id/bids`
- حاسبة التكلفة → `/calculator`
- فحص VIN → `/vin/:vin/analyze`
- توصيات المستشار → `/ai/recommendations`
- التجار → `/dealers`
- تتبع الشحنات → `/shipments/:trackingCode`
- الجلسة محفوظة محلياً بواسطة SharedPreferences
- Fallback للسيارات فقط عند تعذر الخادم حتى لا تنهار الصفحة الرئيسية أثناء التطوير

## تشغيل Backend

```bash
cd backend
cp .env.example .env
# عدّل DATABASE_URL و JWT_SECRET عند الحاجة
docker compose up -d
npm install
npm run migrate
npm run seed
npm start
```

عنوان API الافتراضي:
`http://localhost:8080/api/v1`

## تشغيل Flutter

بعد إنشاء ملفات المنصة بواسطة Flutter إن لم تكن موجودة:

```bash
flutter create .
flutter pub get
```

محاكي Android:

```bash
flutter run --dart-define=AUTOHUB_API_URL=http://10.0.2.2:8080/api/v1
```

هاتف Android فعلي على نفس الشبكة:

```bash
flutter run --dart-define=AUTOHUB_API_URL=http://YOUR-LAN-IP:8080/api/v1
```

في الإنتاج استخدم HTTPS، مثال:
`https://api.your-domain.com/api/v1`

## الحساب التجريبي

بعد `npm run seed`:
- الهاتف: `07700000000`
- كلمة المرور: `AutoHub123!`

## ملاحظات الإنتاج

الـVIN والمزادات والشحن الموجودة هنا هي طبقة Demo/Integration Foundation وليست بيانات تجارية حقيقية. قبل البيع التجاري يجب ربط مزودي VIN والمزادات والشحن والدفع بعقود وAPIs رسمية، مع حماية مفاتيح API في الخادم وعدم وضعها داخل Flutter.

## Phase 3
Added role-based Admin/Dealer management: dashboards, inventory CRUD, approvals, dealer verification, auction management, shipment status/events, and Flutter management UI.

## Phase 5
See `docs_PHASE5.md` for advanced search, shipment live tracking/PostGIS, notification/device-token infrastructure, provider adapters/webhooks foundation, and AI vehicle advisor.
