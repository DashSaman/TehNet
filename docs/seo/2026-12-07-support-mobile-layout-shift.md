# Network support page: repeated mobile layout shift

Page: https://tehnet.ir/services/network-support-tehran/
Date: 2026-12-07. Lab only; no field data or production change.

- [Run 1](https://pagespeed.web.dev/analysis/https-tehnet-ir-services-network-support-tehran/io1c7p4im8tlpj39rnz6kp?form_factor=mobile), 18:02 GMT+3.
- [Run 2](https://pagespeed.web.dev/analysis/https-tehnet-ir-services-network-support-tehran/4i7h9yq39kfs3nbj5zvrof?form_factor=mobile), 18:31 GMT+3.
- Both: Moto G Power / Slow 4G / Lighthouse 13.6.0; LCP 1.2 s, CLS 0.231. The top `p.tn-lead.wp-block-paragraph` accounts for 0.231 in both runs. The attribution table names Estedad.woff2. The public DOM had no font preload at inspection. This is a credible hypothesis, not proof of a search ranking or index effect.

Next controlled test, not yet executed: on an approved preview copy, compare baseline with only an early anonymous CORS preload for the exact existing Estedad WOFF2 URL on this page. Keep CSS and font rendering unchanged. Run at least three new cold mobile samples per variant; inspect median CLS, LCP and whether the same request was fetched only once. Reject if there is no consistent improvement or if LCP, visuals, navigation, or the support form regress. Rollback: remove only the added link. Do not edit the live theme, shared font-face, plugins or server in this experiment without appropriate authorization. Reference: https://web.dev/articles/optimize-cls/
