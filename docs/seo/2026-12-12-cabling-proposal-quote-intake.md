# Cabling quote comparison: direct scoped request

2026-12-12 Tehran · https://tehnet.ir/cabling-proposal-apples-to-apples/ · WP post 397 · baseline revision timestamp 2026-12-01T15:16:30

Connect the buying guide to the existing network design/development intake. Preserve both service and handover links, title and layout. Request only; no form submission.

## Exact replacement
```html
<p><a href="/services/network-setup-tehran/">خدمت راه‌اندازی شبکه</a> · <a href="/network-project-proposal-checklist/">چک‌لیست تحویل پروژهٔ شبکه</a></p>
```
```html
<p><a href="/services/network-setup-tehran/">خدمت راه‌اندازی شبکه</a> · <a href="/network-project-proposal-checklist/">چک‌لیست تحویل پروژهٔ شبکه</a> · <a href="/services/?tn_service_context=network-setup#service-request">درخواست بررسی پیش‌فاکتور کابل‌کشی</a></p>
```

Rollback: exactly once replace the second snippet with the first in post 397, then verify both existing links and no new anchor. The inverse was tested against the entire source and is byte-exact. Public desktop/mobile verification passed at 00:31 Tehran. The rendered link is absolute but opens the same service form and selects «طراحی یا توسعه شبکه». The original handover and setup references remain. No form was submitted or cache globally purged.
