# Site survey: identify devices that must stay powered

2026-12-09 • proposed only, not published.

Source: https://tehnet.ir/network-site-survey-deliverables/ under «از کجا شروع کنیم؟», WordPress post 396. Existing commercial setup page https://tehnet.ir/services/network-setup-tehran/ has a link to the UPS guide already; do not duplicate there. The site-survey article lacked that destination, confirmed in the extracted page and authenticated read-only text. This proposal is to improve the buyer's survey brief, not to assert an indexing outcome.

Before:
```html
<p>برای بازدید، فهرست اقلام، نقشهٔ اولیهٔ مسیر، نقاط ریسک، نیازهای برق و کابل و وابستگی سرویس‌ها را تعیین کنید. مشکلات مشاهده‌شده را از محدودیت اطلاعات و فرض‌های طرح جدا بنویسید.</p>
```
After:
```html
<p>برای بازدید، فهرست اقلام، نقشهٔ اولیهٔ مسیر، نقاط ریسک، نیازهای برق و کابل و وابستگی سرویس‌ها را تعیین کنید. مشکلات مشاهده‌شده را از محدودیت اطلاعات و فرض‌های طرح جدا بنویسید. اگر روتر، سوئیچ یا ذخیره‌ساز باید هنگام قطعی برق روشن بماند، در گزارش بازدید نام دستگاه‌ها و مدت کار موردنیاز را بنویسید. برای تخمین زمان، از <a href="/office-ups-router-switch-nas-runtime/">راهنمای برآورد زمان کار UPS با بار واقعی</a> استفاده کنید.</p>
```

Target: https://tehnet.ir/office-ups-router-switch-nas-runtime/ (public article, includes a measurement example and appears in the WordPress post sitemap). Explicitly keep all other article links, especially the service request. Change validated against one exact match and reversible against the entire 2686-character source. Before publishing, verify fresh page source, native editor, mobile rendering and both link paths. Rollback: remove only the appended two sentences including the link. No form submission or production change.
