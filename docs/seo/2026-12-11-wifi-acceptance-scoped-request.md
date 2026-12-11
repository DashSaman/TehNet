# Office Wi-Fi acceptance checklist: follow-up request

2026-12-11, WordPress post 310, https://tehnet.ir/office-wifi-acceptance-checklist/ . Prior revision: 2026-12-01T15:15:31. Existing setup and Apple references stay unchanged. New paragraph goes immediately before that paragraph, only once.

```html
<!-- wp:paragraph -->
<p>اگر آزمون تحویل رد شد، در <a href="/services/?tn_service_context=wifi-branch-scoping#service-request">درخواست بررسی پوشش وای‌فای دفتر</a> نام اتاق یا مسیر، ساعت آزمون و کاری را که مختل شد بنویسید. مثلاً بگویید تماس هنگام عبور از راهرو به اتاق جلسه قطع می‌شود یا مشکل فقط در ساعت شلوغی رخ می‌دهد.</p>
<!-- /wp:paragraph -->
```

Rollback removes the exact inserted paragraph and its trailing blank line; in-memory inverse reproduced the original byte-for-byte. The existing public Wi-Fi/branch intake returned 200, contained service-request and showed the required category selected. No submission. Publication is not counted until the canonical public URL has been verified on mobile and desktop.

## Live QA, 20:31 Tehran

Public desktop and fresh mobile recheck returned 200, with the exact request anchor and both existing references present. Mobile initially showed an older copy; no global cache purge or unrelated site edit. The service form returned 200 and had the Wi-Fi and branch category selected. No submission. WordPress source matched the intended single insertion. Conversion impact is not yet measured.
