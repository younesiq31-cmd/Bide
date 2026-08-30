# AutoHub Iraq API v1
Base URL: `/api/v1`

## Public
- `GET /health`
- `GET /cars?q=&make=&minPrice=&maxPrice=&year=`
- `GET /cars/:id`
- `GET /auctions/live`
- `GET /dealers`
- `GET /shipments/:trackingCode`
- `POST /calculator`
- `GET /vin/:vin`
- `POST /vin/:vin/analyze`
- `GET /ai/recommendations?budgetUsd=22000`

## Authentication
- `POST /auth/register`
- `POST /auth/login`
- `GET /me`

Protected endpoints use `Authorization: Bearer <JWT>`.
- `POST /auctions/:id/bids`
- `GET /favorites`
- `POST /favorites/:carId`
- `DELETE /favorites/:carId`

## Production integrations still required
The API intentionally does not fake third-party provider data. Real Copart/IAA/manheim data, commercial VIN providers, payment gateway, shipping provider and live vessel AIS require approved accounts/API credentials.
