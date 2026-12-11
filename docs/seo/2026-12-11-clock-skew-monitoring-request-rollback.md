# TEHNET — Recurring clock skew monitoring intake

Public page: https://tehnet.ir/network-log-clock-skew-ntp/ (WP post 389), prior modified 2026-12-01T15:16:25 UTC. Scope: one Gutenberg text block, no template or form changes. The destination selected monitoring in public HTML. Roll back by removing only the exact added block; reconcile if intervening changes exist. Verify the new link, existing sample and RFC links, and mobile/desktop without submitting the form.

## Exact prior public post source

```html
<!-- wp:paragraph -->
<p>وقتی ساعت دستگاه‌ها یکی نیست، هم‌زمانی رخدادها از ترتیب ظاهری لاگ قابل استنتاج نیست. از همین رو زمان‌سنجی بخشی از تحویل شبکه است.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>NTP ساعت دستگاه‌ها را با یک منبع زمان هماهنگ می‌کند.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">از کجا شروع کنیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>روی روتر، دوربین و فایل‌سرور، منطقهٔ زمانی و منبع زمان را ثبت کنید. یک اتفاق آزمایشی مشترک به وجود آورید و ساعت درج‌شده در سه سامانه را مقایسه کنید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>اگر اختلاف هنوز هست، وضعیت همگام‌سازی و دسترسی به منبع را بخوانید.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">چطور نتیجه را ببینیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>گزارش رخداد با یک منطقهٔ زمانی و میزان اختلاف شناخته‌شده نوشته شود. تاریخ و زمان آزمون را برای بازبینی بعدی نگه دارید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p><a href="/services/network-support-tehran/#support-handoff-sample">نمونهٔ گزارش تحویل پشتیبانی شبکه</a> · <a href="https://www.rfc-editor.org/info/rfc5905/">RFC 5905 و مبانی NTP</a></p>
<!-- /wp:paragraph -->

<!-- zz:related:start -->
<!-- wp:heading {"level":3} -->
<h3 class="wp-block-heading">مطالعهٔ بیشتر در تهران نتورک</h3>
<!-- /wp:heading -->

<!-- wp:list -->
<ul>
<li><a href="https://tehnet.ir/services/network-setup-tehran/">راه‌اندازی شبکه شرکت در تهران</a></li>
<li><a href="https://tehnet.ir/services/network-support-tehran/">پشتیبانی شبکه تهران</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/dhcp-dns-troubleshooting/">عیب‌یابی DHCP و DNS در MikroTik</a></li>
</ul>
<!-- /wp:list -->
<!-- zz:related:end -->

```

## Added block

```html
<!-- wp:paragraph -->
<p>اگر اختلاف ساعت دوباره برمی‌گردد و گزارش چند دستگاه را نمی‌شود کنار هم گذاشت، در <a href="/services/?tn_service_context=monitoring-scoping#service-request">درخواست بررسی پایش ساعت تجهیزات</a> نوع دستگاه‌ها و حدود اختلاف زمانی را بنویسید. برای بررسی اولیه نیازی به ارسال لاگ خام یا اطلاعات ورود نیست.</p>
<!-- /wp:paragraph -->


```

## Public verification — 2026-12-11

17:31 Tehran: authenticated raw matched the one-block change. Public mobile and a fresh desktop retry returned HTTP 200; both show the new scoped link and preserve the handoff sample and RFC link. Public destination selected the monitoring category. No form was submitted.
