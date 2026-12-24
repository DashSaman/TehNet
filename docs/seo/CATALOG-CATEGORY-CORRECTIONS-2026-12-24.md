# Catalog category corrections — 2026-12-24

## Production result

Six WooCommerce CAT6 products were explicitly titled “برند نیازمند تأیید” but incorrectly included a specific manufacturer category. The source manifest records the brand conflicts; these items do not have an established manufacturer identity. Removed only the unverified manufacturer category assignments. All six retain their original publication status, URL, SKU, generic categories, stock/inquiry configuration, existing images and descriptions.

| WooCommerce product ID | SKU | Removed category | Before / rollback category IDs | After category IDs |
| --- | --- | --- | --- | --- |
| 93 | TN-SN-17871 | Nexans (26) | 20,21,24,26 | 20,21,24 |
| 94 | TN-SN-17868 | Nexans (26) | 20,21,24,26 | 20,21,24 |
| 97 | TN-SN-17860 | Nexans (26) | 20,21,24,26 | 20,21,24 |
| 98 | TN-SN-17857 | Nexans (26) | 20,21,24,26 | 20,21,24 |
| 101 | TN-SN-17831 | Legrand (25) | 20,21,24,25 | 20,21,24 |
| 102 | TN-SN-17829 | Legrand (25) | 20,21,24,25 | 20,21,24 |

Authenticated product readback and WordPress REST readback verified all six category sets as 20,21,24 and published status. Unauthenticated public extraction of each product's original URL with a cache-busting query verified its SKU, brand-pending title and inquiry content, and confirmed the visible product category line contains only پسیو شبکه, پسیو شبکه (Passive Network), and کابل شبکه CAT6.

Public product URLs:
- https://tehnet.ir/product/tn-sn-17871/
- https://tehnet.ir/product/tn-sn-17868/
- https://tehnet.ir/product/tn-sn-17860/
- https://tehnet.ir/product/tn-sn-17857/
- https://tehnet.ir/product/tn-sn-17831/
- https://tehnet.ir/product/tn-sn-17829/

Rollback: only if required and after checking there have been no subsequent legitimate category changes, restore the exact prior category IDs above through the authorized product-category editor, then verify the public and authenticated readbacks. Do not automatically restore a manufacturer classification without supplier proof.

## Evidence and limits

- Source evidence in `content/catalog/saieedshabake-2026-10-15.json`.
- Exact product research in `docs/research/exact-product-models-2026-10-18.fa.md`.
- Media evidence in `content/media/exact-product-review-2026-10-18/manifest.json`.
- Current policy reference: Didban status/learning logs on the learning-log branch as reviewed on 2026-12-24.

25 published products were observed, all inquiry-only, stock zero, fixed price absent. The reviewed research did not establish exact manufacturer part numbers or licensed exact models for these 25 records. Similar titles/specifications alone do not prove duplicates. No entries were merged, unpublished, assigned invented MPNs/specs, or supplied replacement imagery.

The authorized product readback does not expose a supported per-product robots editor; the existing whole-site index policy is not suitable for a production per-product change without staging. No robots or sitemap settings were modified. Follow-up: obtain exact supplier identity/specification/authorized imagery; verify potential duplicates against physical identifiers; review any product-level noindex strategy on staging and confirm it preserves customer access, targeted canonicals and product URLs before any deployment.

This document records completed production category corrections; the documentation commit itself is not a deployment. No ranking improvement is claimed.
