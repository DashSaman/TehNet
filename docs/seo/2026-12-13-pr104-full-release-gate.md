# PR #104: full page-body release gate

2026-12-13 UTC. This is a read-only reconciliation, not a deployment approval. See [PR 104](https://github.com/DashSaman/TehNet/pull/104) and [the first six checks](./2026-12-13-pr104-content-hash-drift.md).

Compare exact stored WordPress content encoded as UTF-8 against both SHA-256 values in the PR manifest; require one matching canonical URL and one anchor, without rewriting HTML. The remaining six:

| Path | Matches before or after? | Anchor matches | Existing scoped intake |
|---|---|---:|---|
| `/services/network-tehran/` | Neither | 1 | general-network |
| `/services/network-setup-tehran/` | Neither | 1 | network-setup, wifi-branch-scoping, server-scoping |
| `/interbranch-link-decision/` | Neither | 1 | network-setup |
| `/services/voice-network-readiness/` | Neither | 1 | voice-network |
| `/fileserver-network-vs-storage-performance/` | Neither | 1 | server-scoping |
| `/learn/mikrotik/dhcp-dns-troubleshooting/` | Neither | 1 | None detected in stored body |

**Result: 12/12 diverge from both guarded states. HOLD the body package.** A unique insertion point is not a substitute for the precondition. Do not refresh the hashes to force an apply.

For a new staging package, review the open network-setup and remote-support work first. Then compare each fragment with the fresh page revision and keep only content with a distinct job. Capture rollback versions from that revision. Recompute the manifest for the reviewed result, fail closed on further drift, and compare before/after for scoped links, unrelated markup, canonical and robots. Smoke-test on mobile and desktop without submitting forms, run CI, and require release approval before touching production. No live change or ranking claim.
