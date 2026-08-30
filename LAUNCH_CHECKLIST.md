# AutoHub Iraq — Launch Checklist

- [ ] VPS/domain/DNS/firewall
- [ ] Fill `.env.production`; never commit secrets
- [ ] Run migrations and create first admin securely
- [ ] Configure HTTPS certificate and redirect HTTP→HTTPS
- [ ] Configure production API URL in Flutter
- [ ] Replace all demo credentials/data
- [ ] Configure real VIN, auction, shipping, payment, FCM and maps providers
- [ ] Verify payment webhook signatures
- [ ] Enable rate limiting, strict CORS, validation and security headers
- [ ] Test backups and restore
- [ ] Run backend authorization/security tests
- [ ] Configure Android signing and build release AAB
- [ ] Prepare privacy policy, terms, data-safety and store assets
- [ ] Internal test → closed test → staged production rollout
- [ ] Monitor logs, errors and uptime after launch
