# TEHNET — Restore the malformed branch consultation link

Public page: https://tehnet.ir/services/ (WP page 8), prior modified 2026-12-09T17:12:25 UTC. The malformed source is also present in the public HTML. Scope: restore one anchor and the paragraph/card closures; do not change the form, destination, copy, templates or CSS.

Rollback: if the new snippet still matches once, replace it with the original fragment below. If intermediate edits exist, reconcile without overwriting them.

Before:
```html
<!-- wp:paragraph --><p><a href<a href="/services/?tn_service_context=wifi-branch-scoping#service-request">مشاورهٔ اتصال شعب ←</a>- /wp:paragraph --></div><!-- /wp:paragraph --></div><!-- /wp:group -->
```
After:
```html
<!-- wp:paragraph --><p><a href="/services/?tn_service_context=wifi-branch-scoping#service-request">مشاورهٔ اتصال شعب ←</a></p><!-- /wp:paragraph --></div><!-- /wp:group --></div><!-- /wp:group -->
```

Acceptance: branch card shows the original label as a valid link, other cards and decision section remain, and the destination preselects the branch/Wi-Fi category. No form submission.

Preflight: the replacement restores the branch card and enclosing grid's expected closing tags. A separate trailing unmatched `<!-- /wp:group -->` remains in the raw document. Do not write live until this is checked in a preview or the editor preserves unrelated markup. The destination preselected the Wi-Fi/branch category in its public HTML.
