# Low-level implementation design

| Lab | Implementation | Expected result |
|---|---|---|
| RSA | OpenSSL RSA-2048, SHA-256 signature | Verified OK |
| ML-KEM | ML-KEM-768 encapsulation and decapsulation | Matching 32-byte secrets |
| ML-DSA | ML-DSA-65 sign and verify | Signature Verified Successfully |
| Tamper | Verify changed document with original signature | Verification must fail |
| SSH | Hybrid ML-KEM + X25519 | Manual negotiated KEX inspection |

Scripts use `set -euo pipefail`, `umask 077`, a disposable temporary directory and exit cleanup. They do not preserve private keys or shared-secret artifacts.

ML-KEM supports implicit rejection: an altered ciphertext may produce a different shared secret without an explicit decapsulation error. The negative test checks that the original secret is not recovered.

For production, also implement authenticated protocol design, key derivation, certificate chain validation, cryptographic policy enforcement, rotation, monitoring and evidence capture.
