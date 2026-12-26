# 2026-12-26 — P0 availability incident (public, nonconfidential)
**Current status: initial P0 recovery verified at 14:06 Asia/Tehran; stability monitoring remains required before editorial publication.** Earlier samples below were blocked. No live editorial changes, drafts, indexing requests or spend; the existing failed web service was started. Timed checks are not an uptime statistic or proof of historical ranking impact.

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

## Owner throughput update — 2026-12-26 11:30 Asia/Tehran
Four substantive, independent live actions per day for TehNet, not shared with MyTel (eight total between both sites). The daily automation prompt was updated; schedule unchanged. Do not count audit/report/draft/commit, the same change's image/link/QA, or indexing request alone as a live action. Single normal recheck at 11:29 returned 5/5 HTTP502 (WCDN upstream error); official WordPress access failed. No live publication, DNS/CDN/host changes, draft, index submission or costs: 0/4 verified this run, blocked at P0. No continuous outage or root cause claim. No new public Search Console data retained here.

Next four conditional service conversion priorities, subject to confirming the existing canonical URLs, exact source and actual gap: (1) TN18 current quote-request/service page: scoped intake and qualification/acceptance matrix; (2) TN16 existing network support service: onsite vs remote scope, escalation/handover, contract request CTA; (3) existing network installation/commissioning canonical: cable/equipment scope, cost drivers and acceptance deliverables (reuse TN05 if it is the matching existing source; no new parallel service URL); (4) existing branch-connectivity service: WAN failover/VPN acceptance and relevant contextual internal discovery link. If any overlaps or already delivered, select next distinctly eligible item in the preserved priority queue (TN01 fiber acceptance or other documented existing-page improvement), with actual proof of gap. Do not recreate the prepared 20+3 candidates; do not force four if authorization, capacity, quota or QA gates fail. For each actual change: raw backup, scoped draft/preview/publish, ordinary HTTP200/canonical/index-follow/body/sitemap/links verification, receipt and update queue. This is a public nonconfidential documentary handoff, not evidence of deployment.


## Authenticated CDN diagnosis — Dec 26 (public nonconfidential)
Owner-authorized panel read established that both domains use active proxied CDN records targeting a single shared configured origin. No origin address or private account details disclosed. Plan dashboard showed CDN service active, traffic below cap, but detailed logs unavailable without paid upgrade. No verified source-server access through this panel. Shared origin is a material dependency; not proof of exact root cause or confirmed constant downtime. No DNS/CDN/SSL/security changes, direct origin probing, cache purge, restart, costs or publication. Next verify owner-authorized origin management access and investigate exact web/reverse proxy/application/database health and logs before any rollback-safe scoped correction. Continue queue only after verified ordinary public HTTP200, JSON REST, XML sitemap and supported authenticated source read.

## P0 recovery receipt — 2026-12-26 14:06 Asia/Tehran (public, nonconfidential)
Owner-authorized origin diagnosis established that the shared Nginx web service had failed to start because an external download upstream hostname did not resolve during its startup configuration test. The next configuration test passed; only the existing failed Nginx service was started, and its active state was verified. No server-wide reboot, CDN/DNS change, origin-address exposure, security change, spend, or editorial publication.

One normal unauthenticated GET per endpoint beginning approximately 2026-12-26 10:36 UTC confirmed **4/4 HTTP 200** with unchanged final URLs:
- https://tehnet.ir/ — HTTP 200.
- https://tehnet.ir/services/network-support-tehran/ — HTML, correct self-canonical and page title.
- https://tehnet.ir/wp-json/wp/v2/posts?per_page=1 — JSON.
- https://tehnet.ir/wp-sitemap-posts-post-1.xml — XML sitemap URL set.

The supported authenticated WPWriter live status read also succeeded. This is an initial recovery pass at the sampled time, not evidence that all routes are healthy or that the underlying external DNS failure cannot recur. Monitor normal public availability and the targeted web service's stability, repeat the ordinary HTTP/REST/sitemap and authenticated-source gate before any editorial change, and preserve the existing distinct release queue. If 502 recurs, pause publishing, collect evidence, and address the confirmed cause through owner-authorized means; do not bypass the CDN, change DNS, or retry writes blindly. No editorial actions counted in this receipt.
