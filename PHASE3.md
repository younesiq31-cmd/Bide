# AutoHub Iraq — Phase 3

## Admin
- Dashboard metrics
- Users and roles
- Dealer management and verification
- Car CRUD and approval workflow
- Auction status management
- Shipment status/event management

## Dealer
- Dealer dashboard
- Own inventory CRUD
- Own auction creation
- Pending/approved inventory visibility

## Security
All management endpoints require JWT and role authorization. Dealer queries are scoped to the dealer profile linked to `users.id`.

## Migrations
`npm run migrate` now applies all SQL files in lexical order, including `002_admin_dealer.sql`.
