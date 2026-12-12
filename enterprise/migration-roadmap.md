# Enterprise post-quantum migration roadmap

1. **Discover** — crypto bill of materials: protocols, SSH, TLS, signatures, certificate chains, libraries, HSMs and KMS.
2. **Prioritize** — long-lived confidentiality, harvest-now-decrypt-later, critical systems and exposure.
3. **Laboratory** — positive and negative tests, size and performance measurements, compatibility across clients.
4. **Pilot** — introduce hybrid mechanisms in non-production, preserving authentication trust and rollback.
5. **Rollout** — approved staged migration with owners, controls, incident response and key rotation.
6. **Operate** — observe negotiated algorithms, monitor deprecations and eliminate weak fallback after proving compatibility.

Each phase needs recorded exit criteria and evidence. Vendor PQC support must be individually verified.
