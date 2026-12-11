# TEH-CRO-31: wrong link in the in-body incident paragraph

Public page: https://tehnet.ir/services/network-support-tehran/.

The paragraph beginning «شرح کوتاه و پاک‌سازی‌شدهٔ مشکل» still links readers with an active fault to /support/. The public destination explicitly limits that form to orders, quotes and equipment; it instructs new support customers to go to Services. The appropriate scope-specific service form returned 200 and contained the request anchor in mobile verification. The page already uses the same service destination elsewhere. This is separate from the earlier CTA-label correction; do not reapply the previous attempted edit blindly.

Replace only `<a href="/support/">سامانهٔ درخواست پشتیبانی</a>` with `<a href="/services/?tn_service_context=network-support#service-request">فرم بررسی خرابی یا پشتیبانی شبکه</a>` (exactly one match; inverse yields the original source). Preserve all other links, classes, layout and custom HTML. Target page has embedded custom blocks; do not replace the entire body unless preservation and rollback are confirmed. Acceptance: exact new href in the affected paragraph on desktop and mobile, public HTTP 200, existing links and layout preserved, destination form present, no submission. Rollback: exact inverse replacement. No publication yet.
