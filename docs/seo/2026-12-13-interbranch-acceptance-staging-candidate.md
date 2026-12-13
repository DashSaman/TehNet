# Branch-link decision guide: staging candidate

Date: 2026-12-13. Public target: https://tehnet.ir/interbranch-link-decision/. Status: locally verified insertion, not run in staging, not deployed. Consult [PR #104](https://github.com/DashSaman/TehNet/pull/104) before any rebase. No change to the original PR.

The public 200 page already asks readers to test service access but does not show how to isolate one failed service at acceptance. Add one illustrative paragraph immediately before the existing quote paragraph, preserving the link and all other blocks. Read-only source revision 2026-12-06T13:35:54 UTC; stop if the revision changed. Require exactly one existing block marker `<!-- wp:paragraph {"className":"tn-branch-estimate-link"} -->`, an unchanged scoped link, and no existing copy of the proposed block. Save an exact staging rollback version first.

```html
<!-- wp:paragraph -->
<p><strong>نمونهٔ تحویل اتصال دو شعبه:</strong> از شعبهٔ دوم، یک فایل آزمایشی روی سرور دفتر اصلی باز کنید، یک برگهٔ آزمایشی به چاپگر مقصد بفرستید و یک تماس داخلی بگیرید. برای هر مورد، ساعت، نتیجه و مسئول پیگیری را ثبت کنید. اگر فقط فایل باز نمی‌شود ولی چاپ و تماس کار می‌کنند، نتیجه را «اختلال دسترسی به فایل» ثبت کنید، نه «قطع ارتباط شعبه».</p>
<!-- /wp:paragraph -->
```

Six local assertions passed against the stored body: exact rollback, unchanged count of scoped links, refusal of duplicate insert, refusal of ambiguous anchor, refusal of missing anchor, refusal of missing intake link. This is not a WordPress render/CI pass. In staging, compare mobile and desktop, verify public-facing anchor and metadata, inspect the intake without submitting it, and obtain release approval.

Keep the PR's file-server and DHCP explanations out of this patch: the live pages already give the main diagnostic distinctions. Consider the separate voice failover example only after full content and overlap review. No GSC ranking or lead lift measured.
