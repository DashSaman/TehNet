# Network handover enquiry entry point

2026-12-11; post 400, https://tehnet.ir/network-takeover-previous-contractor/ . Base revision 2026-12-04T03:33:35. The public guide had a service sample and a contract guide, but no direct handover request. The public destination returned 200, contained service-request and selected Network Support; no submission.

Insert only this paragraph just before the existing sample-and-contract links. Do not edit the existing links or styles.

```html
<!-- wp:paragraph -->
<p>اگر قرار است پشتیبانی شبکه را از پیمانکار قبلی تحویل بگیرید، در <a href="/services/?tn_service_context=network-support#service-request">درخواست بررسی تحویل شبکه</a> تاریخ مدنظر، تعداد شعب و سرویس‌هایی را که نباید قطع شوند بنویسید. رمز یا فایل پشتیبان را در فرم نفرستید.</p>
<!-- /wp:paragraph -->
```

Rollback: remove only the above exact block and its two trailing newlines; tested to produce byte-identical pre-edit source. Preserve existing links and post metadata. Verify content on public mobile and desktop. Status before publish: verified preflight, not live.

## Public acceptance, 19:31 Tehran

Public mobile at the canonical article URL returned HTTP 200 with the new link and both previous references. Initial desktop extraction showed an older copy; a repeat fetch requesting no extractor cache returned 200 and contained the same exact new link plus the original sample and contract links. The scoped destination returned 200 and retained the form anchor and selected Network Support option. No form submission, global cache purge, or CSS change. WordPress readback matched the intended source byte-for-byte; the related-list warning was pre-existing and outside this change. Live path verified; leads and rankings not yet measured.
