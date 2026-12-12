# MikroTik intake correction | 2026-12-10

Status: proposed, not published. Source: https://tehnet.ir/services/mikrotik-tehran/ returned 200 and its first service paragraph points “درخواست پشتیبانی” to /support/. That destination explicitly handles orders, quotes or item references, not network faults. The same paragraph also links to the actual service form.

Replace only that first paragraph with:

«اگر روتر میکروتیک قطع‌و‌وصل می‌شود، مدل دستگاه، نشانهٔ مشکل و زمان شروع را در [فرم بررسی میکروتیک](/services/?tn_service_context=mikrotik#service-request) بنویسید. برای پروژهٔ تازه هم از همین فرم استفاده کنید و بنویسید چه کاری باید انجام شود. اگر موضوع شما پیگیری سفارش یا پیش‌فاکتور تجهیزات است، از [فرم پیگیری سفارش](/support/) استفاده کنید. برای درخواست اولیه رمز یا فایل تنظیمات نفرستید.»

QA: destination HTTP 200 and #service-request found on mobile; check that the visible context selector reflects MikroTik in a real rendered session before release. Do not submit. Preserve heading, class, design and unrelated links. Before applying, match the paragraph once in authenticated WordPress and save the original exact block plus inverse patch. Then check desktop and mobile, both CTA destinations, and unchanged surrounding content. Roll back the single block if any target fails. Do not treat a prepared patch as a live change.

## 2026-12-11 narrow patch — tested offline, not published

Prefer one inline replacement, leaving the surrounding paragraph and existing organizational link intact. Source: WordPress page 35, `modified_gmt: 2026-12-06T20:34:18`. The organizational link differed between editor and public render; do not overwrite or refactor it as part of this fix. Stop if anything outside the intended link changes in preview or after publication.

```html
در <a href="/support/">درخواست پشتیبانی</a> بنویسید
```

Replace once with:

```html
در <a href="/services/?tn_service_context=mikrotik#service-request">فرم بررسی خرابی میکروتیک</a> بنویسید
```

Inverse replacement reconstructed the exact authenticated source in memory. Public mobile/desktop preview is still required before release. The service form returned 200, contained `service-request`, and showed MikroTik selected. No submission or WordPress write was made.

## Live acceptance · 2026-12-12 09:31 Tehran

Applied only the narrow inline patch above (page 35) after matching the native editor revision and testing the exact inverse on the full source. Save was confirmed at 09:01. The ordinary desktop and mobile routes both returned 200 and showed the new fault link. A second ordinary mobile request cleared the stale rendering, without a cache purge. The existing project and MikroTik links and the VoIP resources remained. The destination displayed MikroTik as the selected service, no form was submitted, and no search or lead impact was measured. Counts as one change.
