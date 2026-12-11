# TEH-CRO-322: existing fiber outage request route

Public target: https://tehnet.ir/interfloor-fiber-camera-guest-vlans/

Owner: Dot / TEHNET. Insert one native paragraph above related reading. Preserve all prior content and layout. The service form on the destination was observed with HTTP 200 and service-request ID on mobile. No submission. Acceptance: exact new text and href on public mobile and desktop, existing related links preserved. Rollback: remove only the inserted Gutenberg paragraph if unchanged, or restore the exact prior article content below, after checking no concurrent edits.

## Insert

```html
<!-- wp:paragraph -->
<p>اگر همین حالا دوربین‌ها یا وای‌فای مهمان فقط در یک طبقه قطع شده‌اند، در <a href="https://tehnet.ir/services/?tn_service_context=network-support#service-request">درخواست بررسی خرابی لینک بین طبقات</a> بنویسید کدام طبقه و کدام سرویس درگیر است و اختلال از چه زمانی شروع شده است.</p>
<!-- /wp:paragraph -->
```

## Before

```html
<!-- wp:paragraph -->
<p>برای حمل VLAN دوربین و مهمان بین طبقات، لینک فیبر را هم در سطح فیزیکی و هم در سطح جدول VLAN تحویل بگیرید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>VLAN دستگاه‌ها را روی یک شبکهٔ مشترک در گروه‌های جدا می‌گذارد. Trunk پیوندی است که ترافیک چند VLAN را روی یک کابل حمل می‌کند.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">روش بررسی</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>دو ماژول نوری، نوع فیبر و سمت‌های رابط را با جدول سازگاری تطبیق دهید. روی دو سوئیچ فهرست دقیق VLANهای لازم را روی Trunk ثبت کنید.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>برای هر VLAN یک دستگاه آزمایشی یا درخواست DHCP داشته باشید و خطاهای لینک را هنگام انتقال بخوانید.</p>
<!-- /wp:paragraph -->

<!-- wp:heading -->
<h2 class="wp-block-heading">چه چیزی را یادداشت کنیم؟</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>در پایان ببینید لینک پایدار است، هر سرویس در VLAN خودش کار می‌کند و ترافیک ناخواسته میان دو گروه راه ندارد.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p><a href="/learn/mikrotik/vlan-small-office/#vlan-routeros-result">درس و خروجی واقعی VLAN دفتر کوچک</a> · <a href="https://www.cisco.com/c/en/us/td/docs/interfaces_modules/transceiver_modules/installation/note/78_15160.pdf">راهنمای نصب و سازگاری SFP سیسکو</a></p>
<!-- /wp:paragraph -->

<!-- zz:related:start -->
<!-- wp:heading {"level":3} -->
<h3 class="wp-block-heading">مطالعهٔ بیشتر در تهران نتورک</h3>
<!-- /wp:heading -->

<!-- wp:list -->
<ul>
<li><a href="https://tehnet.ir/services/network-setup-tehran/">راه‌اندازی شبکه شرکت در تهران</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/mtcna/routeros-winbox/">شروع با RouterOS و Winbox؛ راهنمای نوشتاری</a></li>
<li><a href="https://tehnet.ir/learn/mikrotik/vlan-small-office/">آموزش VLAN برای دفتر کوچک با MikroTik</a></li>
</ul>
<!-- /wp:list -->
<!-- zz:related:end -->

```

## Live verification

2026-12-11, 06:01 Tehran. HTTP 200 on mobile and desktop. Exact support-link label and destination present in both public responses; earlier learning link preserved. Destination returned HTTP 200 with the service-request anchor. No form was submitted. An earlier desktop read showed the old content; a subsequent desktop read and a final mobile/desktop pair both showed the new paragraph. One live content change; conversion impact pending.
