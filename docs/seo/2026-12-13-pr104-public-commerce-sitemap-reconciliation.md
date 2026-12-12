# PR104: current public sitemap/commerce reconciliation

2026-12-13 03:01 Tehran. Read-only, no test customer action. [Open draft PR104](https://github.com/DashSaman/TehNet/pull/104) changes a WooCommerce sitemap role filter and service content. It is not a production deployment receipt.

| Role | Public response | HTML robots | In public WordPress page sitemap |
|---|---:|---|---|
| /cart-2/ | 200 | noindex, follow | absent |
| /tn-checkout/ (empty cart, page title is cart) | 200 final | noindex, follow | absent |
| /tn-account/ | 200 | noindex, follow | absent |
| /services/network-support-tehran/ (control) | 200 | no noindex observed in HTML in previous read | present |

Source: https://tehnet.ir/wp-sitemap-posts-page-1.xml (42 locs / 200), and external ordinary mobile page reads. Origin setting, actual Google index, authenticated checkout, sitemap behavior after role changes, validation with privileged account, and any PR deployment are UNKNOWN. No cart, order, checkout or account action was performed.

Decision: do not treat these three routes as an active sitemap leak or ship the filter on that assumption. First rebase/reconcile the separately scoped content and attribution work against the existing public paths, with dedicated review of its 12 changed content blocks. Keep noindex and the configured commerce process untouched. This verifies a current outcome, not the implementation, security or regression readiness.
