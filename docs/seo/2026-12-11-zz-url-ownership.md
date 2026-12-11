# URL ownership — execution turn 2026-12-11 (17:40 Tehran)

Executor: the owner's ZCode SEO agent. The three change plans were read from this repository's
`docs/dot-seo-evidence-2026-12-07` branch. Dot keeps every other route, including the TehNet guides and
MyTel pages being edited in parallel today; this turn takes only the rows below.

| Site | URL | WP object | Change | Plan |
| --- | --- | --- | --- | --- |
| TehNet | `/services/` | post 8 | restore the malformed branch consultation anchor only | 930999c |
| MyTel | `/pricing/` | post 17 | add section «استعلام هزینهٔ پنل و ماژول‌ها» with id `mytel-software-prices` | b806dcb |
| MyTel | `/issabel-download-install/` | post 354 | R9.2 online command → official R9.6 release link; ISO link and hash untouched | c993d40 |

Rules for this turn:

- each write is guarded by the SHA-256 of the row read moments earlier; a row that changed in between is not written and is reported;
- no template, stylesheet, URL, index setting, form, DNS or server change; no form submission;
- the previous content and the exact rollback fragment are stored on the server next to the release backups;
- results, public checks and rollback are appended to this file after each change.

## Results

All four changes below are live. They were re-checked from the public URLs through the CDN at about 16:06 UTC,
after Dot's later commits (`3d42f09`, `60dda64`), which touch other pages (TehNet post 400; MyTel post 272, not
published). No form was submitted, nothing was installed, and no template, stylesheet, URL, index setting, DNS or
server setting was changed. Search Console figures are not copied here (owner's private data).

### 1. TehNet `/services/` — «مشاورهٔ اتصال شعب» (post 8) — live 14:22 UTC

- Before: `<a href<a href="/services/?tn_service_context=wifi-branch-scoping#service-request">مشاورهٔ اتصال شعب ←</a>- /wp:paragraph -->`, so the card showed stray text. The break came from this executor's 9 December release script (a byte offset applied to a character length). A precise scan of all 172 published items found this as the only damaged one.
- After: `<a href="/services/?tn_service_context=wifi-branch-scoping#service-request">مشاورهٔ اتصال شعب ←</a>`; the card text contains no `wp:` or `-->`.
- Checks: origin and CDN return 200; desktop 1249/1249 px and mobile 375/375 px, no horizontal overflow, no JavaScript error. The destination returns 200, has `#service-request` and selects «Wi-Fi سازمانی و ارتباط شعب» server-side.
- Rollback: restore `post_content` of post 8 from `post-8-before.json`, or replace the new anchor above by the broken string. Backup: `/srv/seo-staging-20261209/backups/tehnet-fix8-20261211T142140Z/`.
- `post_content` sha256 now: `d79ed2174c56d12a11287a14cd07870ae2afe274ddb1f92a3b19c539994e5379`.

### 2. MyTel `/pricing/` — section «استعلام هزینهٔ پنل و ماژول‌ها» (post 17) — live 14:57 UTC

- A fourth card in the group «برای کدام خدمت ویپ پیش‌فاکتور می‌خواهید؟», `<article id="mytel-software-prices">`, same markup as its neighbours, no price and no table. Its button opens `/contact/?mytel-request=panel&mytel-source=pricing#wpcf7-f9-p21-o1`.
- Both incoming links now land on the id: homepage «دیدن تعرفهٔ نرم‌افزار ←» and `/issabel-call-center-panel/` «تعرفهٔ پنل و ماژول‌ها».
- The page is rendered by Elementor from `_elementor_data`; the card was inserted there by one exact replacement and mirrored into `post_content`. Decoded proof: only that widget string changed; the JSON-LD block is unchanged.
- Checks: desktop 1249/1249 px, mobile 375/375 px, no JavaScript error; 4 cards on the page.
- Rollback: remove the `<article id="mytel-software-prices" …>…</article>` block from `_elementor_data` and from `post_content`, then delete `_elementor_element_cache` for post 17. Backup (posts row, `_elementor_data`, element cache): `/srv/seo-staging-20261209/backups/mytel-pricing-20261211T145654Z/`.
- Note for Dot (contact page, not this URL): the existing intake mapping for `mytel-request=panel` prefills the message with demo wording («درخواست دموی پنل مایتل روی ایزابل موجود») and the category «مشاوره عمومی». A quote-specific wording would be a change to the contact-page script.

### 3. MyTel `/issabel-download-install/#rocky-online` (post 354) — live 15:18 UTC

- The R9.2 paragraph and its command block (`install-mytellpbx-r9.2.txt` and its SHA-256) are replaced by one paragraph linking to the first-party release `https://github.com/mytel-one/mytelPBX/releases/tag/v7.7.0-r9.6` (published 2026-12-08, not a draft or pre-release). The text says the path is for a fresh install, not for upgrading a live PBX.
- Not touched: the ISO link `https://download.mytel.one/MytelPBX-7.7.0-R9-Asterisk20-x86_64.iso` (byte-identical), its hash, the offline image, the JSON-LD count. No installer was downloaded or run.
- Checks: desktop and mobile, no JavaScript error (the mobile article width is a pre-existing theme value, identical before and after).
- Rollback: restore `post_content` of post 354 from `post-354-before.json`. Backup: `/srv/seo-staging-20261209/backups/mytel-r96-20261211T151313Z/`.
- `post_content` sha256 now: `c4bf4bb22c5fff2bf6e0094ba24672854313e5fb046bb64bae9807ecdb6b0f79`.
- Open: at about 16:07 UTC the ISO link still answers 502 in public, while the origin host gets 403 for the same object; the download host root answers 404. The file was not verified and the link was not changed (per the brief).

### 4. MyTel `/pricing/` — direct answer on the page the owner's data puts first (post 17) — live 15:42 UTC

Chosen because the owner's Search Console data puts this page first for impressions and gives it the largest
commercial queries with no clicks (figures withheld here). One coherent text change, nothing else:

- First paragraph. Before: «هزینهٔ راه‌اندازی ویپ به تعداد داخلی‌ها، … تعرفه‌های جدول پایین را ببینید.» After: «تعرفه خدمات ویپ عدد ثابت ندارد؛ هر قیمت به‌صورت پیش‌فاکتور اختصاصی و پس از نیازسنجی اعلام می‌شود. …», the cost factors, and one primary technical source for the bandwidth factor: «هر کانال صوتی با کدک G.711 طبق توصیهٔ ITU-T G.711 ۶۴ کیلوبیت بر ثانیه دادهٔ صوت دارد، بدون سربار IP», linking to `https://www.itu.int/rec/T-REC-G.711`. Checked against the recommendation text itself (Blue Book, Fascicle III.4: 8000 samples per second, eight binary digits per sample).
- The two references to a «جدول تعرفه» that does not exist now point to the card «استعلام هزینهٔ پنل و ماژول‌ها».
- Meta description. Before: it promised prices «به تومان». Now: «تعرفه خدمات ویپ عدد ثابت ندارد: هزینهٔ راه‌اندازی، پشتیبانی و ماژول‌ها پس از نیازسنجی در پیش‌فاکتور اعلام می‌شود. عوامل قیمت و مسیر استعلام را ببینید.» (150 characters; also used as the Open Graph description).
- Left untouched on purpose: the title tag «تعرفه خدمات ویپ و مرکز تماس؛ هزینه راه‌اندازی VoIP چقدر است؟» and the H1. The stored H1 is rewritten on output by the owner-approved `mu-plugins/mytel-batch1-content.php` to «تعرفه خدمات ویپ و مرکز تماس / هزینه بر اساس پروژه شما مشخص می‌شود», so the live heading already carries the query wording.
- Checks: staging preview first, then production. Desktop 1249/1249 px, mobile 375/375 px, no horizontal overflow, no JavaScript error; the H1 box keeps its position and height; the JSON-LD block is identical; 4 cards; 0 forms. The clean URL served the new page on the CDN at 15:48 UTC.
- Rollback: apply the three inverse replacements (old paragraph, old closing sentence, old description are in the backup). Backup (posts row, `_elementor_data`, `rank_math_description`): `/srv/seo-staging-20261209/backups/mytel-pricing-answer-20261211T153739Z/`.
- sha256 now: `_elementor_data` `75f530bab00732a7694dd98cc3db64b77e2dbb846a78aa3c121550bfb2f09c46`, `post_content` `8468d8be02ca2b7732a6d7db5b2d7ceb9581b0b574999420b796cc82f8c31ba5`, description `c6c6a64d8c59d153ceabf44c50615075bf693eccd3b9386196fd4878ecd7b7b8`.

### One unbranded AI sample (a single observation, not a rank)

- Query: «تعرفه خدمات ویپ» (no brand). Asked 2026-12-11 15:58:51 UTC (19:28 Tehran).
- Tool: Duck.ai, not signed in, tool «Web Search» on, reasoning «Fast», model labelled «Luna».
- Answer: price-led. It said the tariff depends on the number of extensions, the PBX type and the features, then quoted a published 1405 rate list (hardware VoIP 34 million, software/Issabel 51 million, extra extension and IVR 850 thousand, queue 2.55 million Tomans).
- Cited source: one, `spaan.ir` — «تعرفه خدمات ویپ ۱۴۰۵؛ قیمت راه‌اندازی ویپ و ایزابل».
- `mytel.one` and `tehnet.ir` were not cited.
- Same query in Google web results (signed-in account, Persian interface, Tehran): no AI Overview was shown, and AI Mode answered «not yet available for your device or account». Six of the first ten organic results showed numeric prices in their snippets and three were cost-factor guides of the same type as MyTel's page; neither site was among them.
- Bing Copilot asked for a sign-in; Brave Search and Perplexity showed bot checks. Not sampled.
- Reading: on this query the AI answer quotes a page with a published rate list. MyTel's page has none by the owner's rule («عدد قیمت نساز»), so it cannot be quoted by such an answer until real, approved figures exist.

### Server finding behind the 10 December 502s (read-only investigation)

- 06:34 UTC: an unattended upgrade of libc6 restarted nginx. The restart failed because one vhost resolves a static object-storage hostname in its `upstream` at start-up and that lookup failed at that moment. nginx stayed down until 16:40 UTC (10 h 06 min); the CDN answered 502 for every site on the server.
- Evidence: `journalctl -u nginx`, `dpkg.log` and `apt/history.log` for 2026-12-10. The origin itself logged no 5xx that day; no container restarted.
- Recommended for the owner (not applied; shared server): resolve that upstream at request time (`resolver` with a variable) or give it a backup server, add `Restart=on-failure` to the unit, and add a health-check timer.

### Crawl evidence from the origin access log (read-only)

- The CDN passes Googlebot through and does not cache HTML pages (`wcdn-status: NFC` for `/pricing/` from an Iranian and from a foreign vantage point), so Googlebot page fetches reach the origin and are visible in `access.log`. The log has no host field: MyTel and TehNet are counted together.
- Googlebot fetches per day: 2 Dec 26 · 3 Dec 95 · 4 Dec 0 · 5 Dec 20 · 6 Dec 72 · 7 Dec 3 · 8 Dec 11 · 9 Dec 4 · 10 Dec 7 · 11 Dec 13 (by 16:08 UTC). From 7 to 10 December they were robots.txt and sitemaps only; the last page fetch before those quiet days was 7 Dec 02:38 UTC and the next one 11 Dec 12:44 UTC.
- This is the site's normal rhythm, not a crawl stop: the server's own aggregates for 16 Oct–28 Nov show bursts (614, 265, 655, 213, 134, 95 fetches) separated by two to four quiet days with 0–9 page fetches.
- No 5xx was served to Googlebot before 10 Dec. robots.txt, meta robots and canonicals are permissive and self-referencing. Applebot, Bing and SEO tools show no gap on 7–10 Dec, so neither the CDN nor the origin was blocking crawlers.
- The 246 extra Googlebot-shaped requests on 10 Dec came from one address and all ended in 308 or 404: a third-party scanner, not Google.
- Not visible here: what Googlebot received from the CDN during the outage, and impressions by day. Both need the owner's Search Console (crawl stats, performance by date).

### Not done, and next steps

- Live Search Console access: the account available to this executor has no property, so daily data, per-URL deltas, crawl stats and URL Inspection were not available. Needed from the owner: a Web-search export that covers the last complete days, and the crawl-stats screen.
- Measure after at least seven complete days: organic clicks on the changed URLs and real customer requests; compare complete weeks only.
- Still on staging, not released (owner decision under the one-small-change rule): the 9 December MyTel release (five mu-plugins, content, tool pages, hub, link engine).
- For Dot: TehNet page 10 has a stray `</a>` (present since 4 December, not part of this turn).
