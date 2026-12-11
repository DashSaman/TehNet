# TEHNET — RouterOS backup recovery intake

Public page: https://tehnet.ir/multi-router-configuration-backup-inventory/ (post 378). Prior modified_gmt: 2026-12-01T15:16:17. Scope: one Gutenberg text block, no template or form changes.
Rollback: remove only the added block if it still matches; reconcile any concurrent changes.
Acceptance: new scoped service link resolves with the intended form; previous handoff sample and vendor documentation link stay; normal mobile and desktop pages match. No form submission.

## Exact prior public post source

```html
<!-- wp:paragraph -->
<p>برای چند روتر، فایل پشتیبان بدون هویت دستگاه و تاریخ کار بازیابی را سخت می‌کند. نگهداری منظم با فهرست قابل خواندن شروع می‌شود.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">چطور دو حالت را کنار هم بگذاریم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>برای هر تجهیز شناسه، نسخه، نوع فایل، زمان ساخت و محل امن را در فهرست نگه دارید. صحت اندازه یا هش را پس از کپی بخوانید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>یک نمونه را در محیط آزمایشی بازخوانی کنید تا فقط ساخت فایل تنها نشانهٔ سالم بودن نسخهٔ پشتیبان نباشد.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">در گزارش چه بنویسیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>در بازهٔ مشخص، موارد بدون نسخه و نمونه‌های آزمون‌نشده را پیگیری کنید. export دارای اطلاعات حساس و پشتیبان باینری تابع دسترسی و نگهداری امن باشند.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p><a href="/services/network-support-tehran/#support-handoff-sample">نمونهٔ گزارش تحویل پشتیبانی شبکه</a> · <a href="https://manual.mikrotik.com/docs/getting-started/configuration-management/backup/">مستند رسمی پشتیبان RouterOS</a></p>
<!-- /wp:paragraph -->

<!-- zz:related:start -->
<!-- wp:heading {"level":3} -->
<h3 class="wp-block-heading">مطالعهٔ بیشتر در تهران نتورک</h3>
<!-- /wp:heading -->

<!-- wp:list -->
<ul>
<li><a href="https://tehnet.ir/services/network-setup-tehran/">راه‌اندازی شبکه شرکت در تهران</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/mtcna/routeros-winbox/">شروع با RouterOS و Winbox؛ راهنمای نوشتاری</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/mtcna/ip-dhcp-dns/">آدرس‌دهی IP، DHCP و DNS در میکروتیک — MTCNA</a></li>
</ul>
<!-- /wp:list -->
<!-- zz:related:end -->

```

## Added block

```html
<!-- wp:paragraph -->
<p>اگر نسخهٔ پشتیبان دارید اما بازیابی آن را امتحان نکرده‌اید، برای <a href="/services/?tn_service_context=mikrotik#service-request">درخواست بررسی بازیابی پشتیبان میکروتیک</a> فقط مدل روتر، نسخهٔ RouterOS و تاریخ آخرین آزمون را بنویسید. فایل پشتیبان، خروجی تنظیمات و رمز را در فرم نفرستید.</p>
<!-- /wp:paragraph -->


```

## Public verification — 2026-12-11

14:01 Tehran: authenticated raw matched the scoped patch. Normal public desktop and a fresh mobile retry returned HTTP 200 and showed the scoped recovery link; handoff sample and vendor documentation remained. The destination form anchor was verified before editing; no form was submitted or dynamically prefilled in this test.
