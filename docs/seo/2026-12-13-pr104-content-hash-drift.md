# PR104 guarded-body reconciliation (first six)

2026-12-13 03:31 Tehran. The PR104 prepare script uses SHA-256 of exact UTF-8 WordPress body; checked checksum implementation against the standard empty-string and abc vectors. Comparison read the editor representation without writes. No source body or private data is published.

| Public path | Revision UTC | SHA prefix | PR manifest match | exact insertion marker matches |
|---|---|---|---|---:|
| /services/ | 2026-12-12T12:31:56 | 3446b5406f20 | neither before nor after | 1 |
| /services/network-support-tehran/ | 2026-12-12T02:30:20 | a6d16d58a9eb | neither before nor after | 1 |
| /services/mikrotik-tehran/ | 2026-12-12T05:30:24 | a97fd296cdf6 | neither before nor after | 1 |
| /services/remote-support/ | 2026-12-12T15:00:35 | c897a1084780 | neither before nor after | 1 |
| /network-support-contract-guide/ | 2026-12-12T07:02:09 | 5ca8020be59c | neither before nor after | 1 |
| /cabling-proposal-apples-to-apples/ | 2026-12-11T20:32:37 | 331e90e9f752 | neither before nor after | 1 |

Six of 12 guarded bodies checked. The other six are UNKNOWN in this pass. The compared pages still have the existing scoped service links. The support contract page also retains the recent renewal example. Marker uniqueness does not override the failed revision guard.

**Release decision:** keep package staged. Do not retry with a bypassed hash or generate a new expected hash blindly. For each page compare package copy against current public intent and scoped links; omit duplicates; reconcile distinct content on a staging copy; rerun native validation and existing form/destination tests and save rollback from the exact current revision. Retest the untouched six and the separate attribution/Sitemap acceptance independently. No production mutation, customer submission, or ranking claim.
