# AutoHub Iraq — Phase 5

## Added
- Advanced marketplace search/filter/sort endpoint.
- PostGIS shipment live-location history.
- Shipment live tracking API.
- Device-token registration and notification inbox API.
- Provider registry/event ingestion foundation for VIN, auction and shipping integrations.
- AI vehicle-advisor API with explainable match scores and stored query history.
- Flutter Phase5Service plus Search and Notifications screens.

## Production integrations
The project deliberately does not fake third-party data. To activate real VIN reports, Copart/IAA/other auction feeds, shipping carriers, maps and push delivery, put official provider credentials in environment/secret management and implement the corresponding adapter/webhook in `provider_events`.

## Migration
Run:
`npm run migrate`

The migration runner executes SQL files in lexical order, so `004_phase5.sql` follows phases 1–4.
