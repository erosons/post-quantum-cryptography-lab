# Enterprise PQC: high-level design

```mermaid
flowchart TD
  A[Applications, SSH, APIs and CI/CD] --> B[Protocol and cryptographic abstraction]
  B --> C{Approved cryptographic policy}
  C --> D[Classical RSA / ECC]
  C --> E[Hybrid classical plus PQC]
  C --> F[Post-quantum ML-KEM / ML-DSA]
  D --> G[PKI, KMS, HSM and lifecycle]
  E --> G
  F --> G
  G --> H[Audit, compliance and observability]
```

PQC **key establishment** is separate from PQC **digital signatures**. A hybrid SSH key exchange alone does not establish quantum-resistant host or user authentication.

This is a proposed architecture, not evidence of native PQC support by any specific cloud or managed service.

Prioritize inventory, confidentiality lifetime, interoperability, downgrade resistance, identity validation and cryptographic agility.
