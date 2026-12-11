# About page: unmatched link markup

2026-12-11. https://tehnet.ir/about/ · WordPress page 10 · revision 2026-12-04T02:33:57. The public editorial text claims a profile page without linking, and source contains one unmatched closing anchor. No current destination was verified. Remove only the orphan sentence and unmatched closing anchor; preserve the service, quote, contact and technical-methodology links, heading and styling.

Rollback: immediately after the opening paragraph tag for the final paragraph, before «برای طراحی، راه‌اندازی یا پشتیبانی»، restore this exact text (one trailing space):

```html
رزومه و فعالیت حرفه‌ای امیررضا گل‌آور</a> در صفحهٔ مستقل قابل مشاهده است.
```

Inverse restored byte-identical source before any edit. Check the original live links and matching anchors on mobile and desktop. No form submission.

## Final scoped patch before publication

Use the verified existing homepage founder section instead of deleting the author attribution. Public homepage contains H2 `id="tn-founder-title"` and identifies the page subject as brand owner. Final substitute (one trailing space):

```html
معرفی <a href="/#tn-founder-title">امیررضا گل‌آور</a> را در صفحهٔ اصلی بخوانید.
```

Rollback substitutes the original sentence above for this exact sentence. Inverse tested; preserve all other links, block structure and metadata.

## Live QA

Authenticated WordPress readback exactly matched the replacement. The canonical About page returned HTTP 200 on desktop and on a fresh mobile recheck; the correct introduction link and all four original service, quote, contact and technical-methodology links are present. Homepage founder section anchor was verified before publication. No form submission or other page change.
