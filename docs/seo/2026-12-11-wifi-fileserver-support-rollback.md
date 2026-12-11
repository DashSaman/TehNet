# TEH-CRO-352: route an active file-server issue to support

Public article: https://tehnet.ir/wifi-connected-fileserver-unreachable/

Replace only the inline network installation link. Keep the installation link in related reading. Acceptance: exact support link visible on public mobile and desktop, existing related link and learning link retained, destination HTTP 200 with service-request anchor. Owner: Dot / TEHNET. No form submission. Roll back by replacing only the new anchor with the old one; complete previous public article source below if needed and no concurrent edits.

Old: `<a href="/services/network-setup-tehran/">خدمت راه‌اندازی شبکه</a>`

New: `<a href="https://tehnet.ir/services/?tn_service_context=network-support#service-request">درخواست بررسی قطع دسترسی به فایل‌سرور</a>`

```html
<!-- wp:paragraph -->
<p>وصل بودن به SSID به معنی دسترسی به فایل‌سرور نیست. دستگاه ممکن است VLAN، DNS یا سیاست متفاوتی دریافت کرده باشد.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>SSID همان نام شبکهٔ Wi-Fi است که گوشی یا رایانه نشان می‌دهد. VLAN دستگاه‌ها را روی یک شبکهٔ مشترک در گروه‌های جدا می‌گذارد.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">چطور بررسی کنیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>SSID، IP و DNS دستگاه مشکل‌دار را با یک دستگاه سالم در همان محل مقایسه کنید. یک بار نام فایل‌سرور را حل کنید و بار دیگر به پورت سرویس روی مقصد معتبر دسترسی را بسنجید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>فایل‌سرور کابلی را جدا از اینترنت بررسی کنید.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">چه چیزی را ثبت کنیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>نتیجه باید معلوم کند افت دسترسی از تبدیل نام، مسیر شبکه، پورت سرویس یا وضعیت نرم‌افزار آمده است. تنظیمات شبکهٔ کاربر را در رسید داخلی نگه دارید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p><a href="/learn/mikrotik/dhcp-dns-troubleshooting/#dhcp-dns-routeros-result">درس عیب‌یابی DHCP و DNS</a> · <a href="/services/network-setup-tehran/">خدمت راه‌اندازی شبکه</a></p>
<!-- /wp:paragraph -->

<!-- zz:related:start -->
<!-- wp:heading {"level":3} -->
<h3 class="wp-block-heading">مطالعهٔ بیشتر در تهران نتورک</h3>
<!-- /wp:heading -->

<!-- wp:list -->
<ul>
<li><a href="https://tehnet.ir/services/network-setup-tehran/">راه‌اندازی شبکه شرکت در تهران</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/dhcp-dns-troubleshooting/">عیب‌یابی DHCP و DNS در MikroTik</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/mtcna/routeros-winbox/">شروع با RouterOS و Winbox؛ راهنمای نوشتاری</a></li>
</ul>
<!-- /wp:list -->
<!-- zz:related:end -->

```

## Live verification

2026-12-11 07:01 Tehran. HTTP 200 on final mobile and desktop checks. Both showed the exact contextual support link and preserved the original DHCP/DNS guide link. The destination returned HTTP 200 and contained the request-form anchor. An earlier mobile request showed the old content; the subsequent paired recheck matched. No form was submitted. Conversion impact pending.
