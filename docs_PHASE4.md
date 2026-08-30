# AutoHub Iraq — Phase 4

## Commerce & Monetization

تمت إضافة طبقة التجارة والمدفوعات والإشعارات والإعلانات وسجل التدقيق.

### API
- `GET /api/v1/wallet`
- `POST /api/v1/wallet/deposit`
- `GET /api/v1/orders`
- `POST /api/v1/orders`
- `GET /api/v1/orders/:id`
- `POST /api/v1/orders/:id/pay`
- `GET /api/v1/notifications`
- `PATCH /api/v1/notifications/:id/read`
- `GET /api/v1/ads/active`
- `POST /api/v1/dealer/ads`
- `GET /api/v1/dealer/ads`
- `GET /api/v1/admin/orders`
- `PATCH /api/v1/admin/orders/:id/status`
- `GET /api/v1/admin/ads`
- `PATCH /api/v1/admin/ads/:id/status`
- `GET /api/v1/admin/audit`

## Database
Migration: `backend/sql/003_commerce.sql`

الجداول الجديدة: wallets, wallet_transactions, orders, payments, commissions, ads, notifications, audit_logs.

## Payments
المحفظة تعمل داخل النظام للتجربة/الإيداع اليدوي. بطاقة الدفع الخارجية تسجل كـ `pending` ولا تدّعي نجاحاً بدون مزود دفع حقيقي. في الإنتاج يجب ربط مزود دفع رسمي، Webhook، والتحقق من التوقيع قبل اعتماد الدفع.

## Security
- JWT للأعضاء.
- صلاحيات Admin على إدارة الطلبات والإعلانات والتدقيق.
- Dealer يمكنه إنشاء إعلاناته فقط.
- Audit log للعمليات التجارية الأساسية.
