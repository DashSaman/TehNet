# Office move: voice network readiness intake

2026-12-12 Tehran · https://tehnet.ir/office-move-network-phone-plan/ · post 398, 2026-12-05T19:03:13

Adds a direct request for existing voice network readiness, not number transfer or PBX configuration. Destination selected voice-network. Leaves all existing links, style and metadata unchanged.

Before:
```html
این خدمت برای بررسی برق تلفن‌ها، سوئیچ و کیفیت ارتباط است، نه انتقال شماره یا تنظیم مرکز تلفن.</p>
```
After:
```html
این خدمت برای بررسی برق تلفن‌ها، سوئیچ و کیفیت ارتباط است، نه انتقال شماره یا تنظیم مرکز تلفن. <a href="/services/?tn_service_context=voice-network#service-request">درخواست بررسی شبکهٔ تلفن قبل از جابه‌جایی</a>.</p>
```
Rollback: replace after with before exactly once, verified inverse on exact source. Verify desktop + mobile and form without a submission.

Public acceptance at 01:31 Tehran: HTTP 200 on phone and desktop and exact live link targets the voice-network request. Original readiness link, scope clarification and handoff checklist kept. Destination selected voice-network. No form submitted.
