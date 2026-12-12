# Cryptographic inventory template

| Asset ID | Environment / Owner | Protocol | Key exchange | Host/user signature or cert | Symmetric encryption | Library/version | Data confidentiality lifetime | PQC support verified? | Priority |
|---|---|---|---|---|---|---|---|---|---|
| LAB-SSH-01 | Lab / Platform | SSH | Inspect negotiated KEX | Inspect host and user auth separately | Inspect session cipher | OpenSSH version TBD | Example | No | Medium |
| LAB-API-01 | Lab / App team | TLS | Inspect handshake | Inspect certificate signature | Inspect cipher | OpenSSL version TBD | Example | No | High |

Record algorithms by inspection, not assumed product capabilities. Inventory key storage references but never the secrets themselves.
