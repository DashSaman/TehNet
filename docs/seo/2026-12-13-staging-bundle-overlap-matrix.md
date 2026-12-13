# SEO staging ownership: overlapping body packages

2026-12-13. Inspected manifest files at [PR99](https://github.com/DashSaman/TehNet/pull/99), [PR101](https://github.com/DashSaman/TehNet/pull/101), [PR102](https://github.com/DashSaman/TehNet/pull/102), [PR103](https://github.com/DashSaman/TehNet/pull/103) and [PR104](https://github.com/DashSaman/TehNet/pull/104). No package was applied.

PR104 contains two body packages. Four paths are common, and the branch-handoff package's **after** checksum matches the service-buyer package's **before** checksum exactly, on all four:

- `/services/network-setup-tehran/`
- `/services/network-support-tehran/`
- `/services/mikrotik-tehran/`
- `/interbranch-link-decision/`

This is an ordering dependency **in the old fixtures**, not evidence that the branch-handoff package was applied to the live site. The latest stored-content reconciliation held all 12 buyer pages for drift. Do not apply branch-handoff first merely to satisfy the old hashes; doing so could overwrite changes made after qualification.

| Route | Other package | Decision for staging reconciliation |
|---|---|---|
| /services/network-setup-tehran/ | PR99, manifest marked superseded | Compare the cited replacement as well as PR104. Keep one owner and one final scoped diff on a new current snapshot. |
| /services/remote-support/ | PR101 buyer and sync | Never replay the old sync into production. Preserve the current remote intake and reconcile at most one buyer addition. |
| /b2b/ | PR102 | No same body in the two PR104 packages examined. Separate form regression; resolve page identity per environment. |
| /support/ | PR103 | No same body in the two PR104 packages examined. Preserve order/ticket intake; do not turn it into the network fault form. |

Keep the WooCommerce sitemap edit separate from body edits. Before release, re-read each PR head, verify exact current source and rollback, preserve scoped destinations, and require staging/CI/approval. No production, approvals, or outcome claims.
