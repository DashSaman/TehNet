# MikroTik intake correction | 2026-12-10

Status: proposed, not published. Source: https://tehnet.ir/services/mikrotik-tehran/ returned 200 and its first service paragraph points “درخواست پشتیبانی” to /support/. That destination explicitly handles orders, quotes or item references, not network faults. The same paragraph also links to the actual service form.

Replace only that first paragraph with:

«اگر روتر میکروتیک قطع‌و‌وصل می‌شود، مدل دستگاه، نشانهٔ مشکل و زمان شروع را در [فرم بررسی میکروتیک](/services/?tn_service_context=mikrotik#service-request) بنویسید. برای پروژهٔ تازه هم از همین فرم استفاده کنید و بنویسید چه کاری باید انجام شود. اگر موضوع شما پیگیری سفارش یا پیش‌فاکتور تجهیزات است، از [فرم پیگیری سفارش](/support/) استفاده کنید. برای درخواست اولیه رمز یا فایل تنظیمات نفرستید.»

QA: destination HTTP 200 and #service-request found on mobile; check that the visible context selector reflects MikroTik in a real rendered session before release. Do not submit. Preserve heading, class, design and unrelated links. Before applying, match the paragraph once in authenticated WordPress and save the original exact block plus inverse patch. Then check desktop and mobile, both CTA destinations, and unchanged surrounding content. Roll back the single block if any target fails. Do not treat a prepared patch as a live change.
