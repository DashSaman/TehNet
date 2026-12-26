# 2026-12-26 — P0 availability incident (public, nonconfidential)
**Status: BLOCKED — no live edits, drafts, indexing requests, spend, or infrastructure changes.** This is a timed public observation, not an uptime statistic, a root-cause finding, or a claim that the entire site was inaccessible to everyone.

Normal unauthenticated GET sample at 01:32:32–33 Asia/Tehran (2026-12-25 22:02:32–33 UTC):
- https://tehnet.ir/ → HTTP 502
- https://tehnet.ir/services/network-support-tehran/ → HTTP 502
- https://tehnet.ir/network-setup-tehran/ → HTTP 502
- https://tehnet.ir/wp-sitemap-posts-post-1.xml → HTTP 502 (HTML, not XML)
- https://tehnet.ir/wp-json/wp/v2/posts?per_page=1 → HTTP 502 (HTML, not JSON)

Each sample returned WCDN 3.9.97 Upstream Error / Bad Gateway. Official WPWriter live requests failed; account shows three free new-post credits remaining. Previous Dec25 ordinary support page and post sitemap returned HTTP200; present sample is broader failure. Public authoritative DNS is ParsPack; this does not establish server location or root cause.

Recovery is P0 before editorial publication:
1. Authenticate through the existing authorized current VPS/hosting panel only. Correlate timestamps with provider upstream events, web/reverse-proxy logs, actual PHP/WordPress/Docker process health, database and resource/disk ceilings. No speculation, no CDN bypass, no blind blanket restart, no firewall/DNS/credential change. If confirmed service is failed, make only scoped, backed-up, rollback-safe corrective action within owner authorization.
2. After actual recovery, verify ordinary home and service pages, REST real JSON, sitemap valid XML, supported authenticated WPWriter read and exact native content. Record timestamp/results. No repeated write attempts while blocked.
3. Resume existing [prioritized release queue](2026-12-25-priority-release-queue.json), TN18 quote-intake existing page matrix, TN16 onsite/remote-support existing page matrix, TN01 original fiber acceptance article. Check overlap, exact raw source, links, backup, ordinary 200/canonical/indexability/body/sitemap; obey real free quota, draft→publish only if safe. Do not remake the prior 20+3 candidates.

No historical search decline is proven by this one sampling interval. Google notes persistent 5xx can slow crawler access and eventually lead to indexing removal: https://developers.google.com/crawling/docs/troubleshooting/http-status-codes. Obtain actual, comparable settled Search Console data privately; avoid confusing impressions, clicks, ranking, conversion or indexability.

## Morning recheck — 2026-12-26 08:24 Asia/Tehran
One ordinary GET per same five public TehNet endpoints listed above, starting 2026-12-26T04:54:38Z, again returned **5/5 HTTP502**, unchanged final URLs, HTML, WCDN 3.9.97 and Upstream Error/Bad Gateway. REST was not JSON and sitemap was not XML. Official WPWriter status said every WordPress request failed or timed out; no live source/read status. Current authorized hosting management not established. No claim about uptime at untested locations, continuous duration, root cause or historic ranking impact. No write, publication, new draft, index request, quota consumption, cost, cache or infrastructure changes. Prior queue TN18→TN16→TN01 and 3 reserve candidates preserved; exact source/dedup/QA gate after recovery. No new native search data available; do not generate duplicate articles or replay saved edits.