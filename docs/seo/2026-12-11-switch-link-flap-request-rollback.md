# TEHNET — Recurring switch-link interruption intake

Public page: https://tehnet.ir/switch-crc-discard-link-flap/ (post 365). Prior modified_gmt: 2026-12-01T15:16:08. Scope: one Gutenberg text block, no template or form changes.
Rollback: remove only the added block if it still matches; reconcile any concurrent changes.
Acceptance: new scoped service link resolves with the intended form; previous handoff sample and standards link stay; normal mobile and desktop pages match. No form submission.

## Exact prior public post source

```html
<!-- wp:paragraph -->
<p>CRC معمولاً شمارندهٔ فریم آسیب‌دیده است. Discard ممکن است از ازدحام یا سیاست رابط بیاید و قطع‌ و وصل پیاپی لینک رفت‌وبرگشت وضعیت لینک را نشان می‌دهد.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>در شمارنده‌های شبکه، بالا رفتن CRC نشانه‌ای از دریافت فریم‌های آسیب‌دیده است.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">چطور دو حالت را کنار هم بگذاریم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>در شروع، شمارندهٔ هر دو سر لینک را ثبت کنید. پس از یک بازهٔ مشخص و بار مشابه، تغییر هر شمارنده و زمان آخرین قطع را بخوانید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>افزایش CRC روی یک سمت را با نوع کابل و خطاهای لینک مقایسه کنید. افزایش Discard بدون CRC را کنار صف و بار رابط ببینید.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">در گزارش چه بنویسیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>نتیجه‌های آزمون را به شمارهٔ رابط و بازهٔ زمانی وصل کنید. جمع کل خطاها از روز نصب برای تفسیر یک رخداد تازه کافی نیست.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p><a href="/services/network-support-tehran/#support-handoff-sample">نمونهٔ گزارش تحویل پشتیبانی شبکه</a> · <a href="https://www.rfc-editor.org/info/rfc2863/">RFC 2863 و شمارنده‌های رابط</a></p>
<!-- /wp:paragraph -->

<!-- zz:related:start -->
<!-- wp:heading {"level":3} -->
<h3 class="wp-block-heading">مطالعهٔ بیشتر در تهران نتورک</h3>
<!-- /wp:heading -->

<!-- wp:list -->
<ul>
<li><a href="https://tehnet.ir/learn/mikrotik/dhcp-dns-troubleshooting/">عیب‌یابی DHCP و DNS در MikroTik</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/mtcna/static-routing/">مسیریابی استاتیک در میکروتیک — MTCNA</a></li>
<li><a href="https://tehnet.ir/services/network-setup-tehran/">راه‌اندازی شبکه شرکت در تهران</a></li>
</ul>
<!-- /wp:list -->
<!-- zz:related:end -->

```

## Added block

```html
<!-- wp:paragraph -->
<p>اگر قطع و وصل شبکه تکرار می‌شود و به پنل سوئیچ دسترسی ندارید، برای <a href="/services/?tn_service_context=network-support#service-request">درخواست عیب‌یابی قطع و وصل شبکه</a> بنویسید چه کاری متوقف می‌شود، آخرین بار چه زمانی رخ داد و آیا دستگاه‌های دیگر هم درگیر بودند. برای ثبت درخواست نیازی به ارسال رمز یا گزارش خام تجهیزات نیست.</p>
<!-- /wp:paragraph -->

```

## Public verification — 2026-12-11

12:31 Tehran: authenticated raw matched the scoped patch. Normal public mobile and a fresh desktop retry each returned HTTP 200 and showed the new scoped request link; handoff sample and RFC link were preserved. The service form anchor was verified before the edit. No form submission; existing editor warning in the related list was not altered.
