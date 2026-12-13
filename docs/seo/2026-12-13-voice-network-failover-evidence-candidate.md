# Voice-network readiness: scoped outage evidence

2026-12-13. **Prepared for staging only**. Target: https://tehnet.ir/services/voice-network-readiness/. Read-only source revision 2026-12-06T15:04:24 UTC. No publication or endorsement of changing a live call path.

[PR 104](https://github.com/DashSaman/TehNet/pull/104) proposes a broader failover scenario. The public [MyTel branch VoIP guide](https://mytel.one/branch-voip/) already owns call handling and continuity; do not duplicate that portion. This narrower TehNet paragraph helps a customer report whether the problem affects a branch's network path or also the headquarters carrier line. It asks for observations, not disruptive testing. The existing network intake and PBX handoff remain unchanged. No new URL or title.

Insert immediately before this unique heading block. Stop on revision drift; confirm the form still selects Voice Network and check both viewports in staging without submitting.

```html
<!-- wp:heading --><h2 class="wp-block-heading">خروجی بررسی و بازگشت تغییر</h2><!-- /wp:heading -->
```

```html
<!-- wp:paragraph -->
<p><strong>نمونهٔ ثبت اختلال تلفن شعبه:</strong> اگر فقط تلفن‌های یک شعبه به مرکز تلفن نمی‌رسند، ساعت اختلال و وضعیت دسترسی آن شعبه تا دفتر اصلی را ثبت کنید. اگر تماس‌های شهری دفتر اصلی هم قطع شده‌اند، آن را جداگانه ثبت کنید تا وضعیت خط اپراتور هم بررسی شود. سالم‌بودن مسیر جایگزین یک شعبه، سلامت خط شهری دفتر اصلی را ثابت نمی‌کند.</p>
<!-- /wp:paragraph -->
```

Offline gate passed on the actual stored revision, including exact inverse, H1/H2 preservation, duplicate detection and rejection after drift. This does not certify WordPress rendering, production, or SEO impact. GSC performance UNKNOWN.
