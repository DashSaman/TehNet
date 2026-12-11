# Remote or on-site network support: guide to service request

2026-12-11. https://tehnet.ir/remote-network-support-vs-onsite/, WordPress post 395, source revision 2026-12-01T15:16:29. The public guide had a service sample and contract pricing guide but no scoped intake. Existing form returned 200, selected Network Support, and was not submitted. Insert only this paragraph before the existing sample and contract links:

```html
<!-- wp:paragraph -->
<p>اگر هنوز مشخص نیست مشکل از راه دور حل می‌شود یا به بازدید نیاز دارد، در <a href="/services/?tn_service_context=network-support#service-request">درخواست بررسی ریموت یا حضوری</a> بنویسید چه کاری متوقف شده، چند نفر یا شعبه درگیرند و آیا کسی در محل می‌تواند برق و کابل را بررسی کند. برای ثبت اولیه رمز یا دسترسی مدیریت نفرستید.</p>
<!-- /wp:paragraph -->
```

Rollback removes the exact insertion and its two trailing newlines; inverse check reproduced the untouched source byte-for-byte. Preserve both other links, block structure and metadata. No forms sent. Count only once verified on canonical mobile and desktop.

## Live QA, 22:01 Tehran

Public desktop and fresh mobile recheck returned 200, with the exact request anchor and both existing references present. Mobile initially showed an older copy; no global cache purge or unrelated site edit. The service form returned 200 and had Network Support selected. No submission. WordPress source matched the intended single insertion. Conversion impact is not yet measured.
