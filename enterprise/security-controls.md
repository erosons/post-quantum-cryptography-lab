# Security controls for PQC adoption

- **Secret custody:** Never commit private keys, symmetric shared secrets, secret session state or credentials.
- **Protocol binding:** ML-KEM provides key encapsulation, *not* peer authentication.
- **Trust:** Validate SSH host keys, identity signatures, certificate trust chains and revocation independently.
- **Downgrade prevention:** Evaluate negotiated algorithms, controlled fallback and compatibility before enforcing policy.
- **Supply chain:** Audit library builds and update dependencies, providers and container images.
- **Governance:** Maintain algorithm inventory, crypto policy, key rotation and deprecation roadmap.
- **Testing:** Re-run positive and negative cases, measure network overhead, track performance and verify rollback.
