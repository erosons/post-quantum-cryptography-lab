# Beyond RSA: The Evolution of Post-Quantum Cryptography and Enterprise Security

*Hands-on ML-KEM, ML-DSA, hybrid SSH and crypto agility for enterprise engineers.*

Traditional RSA uses prime factorization. Large prime multiplication is straightforward, but reversing the product is hard for known classical algorithms. Shor's algorithm threatens this assumption if sufficiently powerful fault-tolerant quantum computers become available.

Post-quantum cryptography is already executable on normal computers. In 2024 NIST standardized **ML-KEM** (FIPS 203) for encapsulating shared secrets, **ML-DSA** (FIPS 204) for digital signatures and **SLH-DSA** (FIPS 205) for hash-based signatures. A standardized primitive does not automatically make every protocol or managed service quantum-resistant.

## Hands-on experiments

This companion repository contains four reproducible OpenSSL 3.5+ labs plus an optional SSH integration exercise. The OpenSSL labs were executed and passed on OpenSSL 3.5.5; the SSH interoperability exercise is a manual reader test requiring a compatible client and server.

```bash
git clone https://github.com/erosons/post-quantum-cryptography-lab.git
cd post-quantum-cryptography-lab
bash tests/validate.sh
```

### RSA baseline

`bash labs/01-rsa/run.sh` verifies an RSA-2048 SHA-256 digital signature and demonstrates toy RSA modular arithmetic using p=61 and q=53. The toy numbers are educational and must never secure real information.

### ML-KEM-768 key establishment

`bash labs/02-ml-kem/run.sh` demonstrates encapsulation with a public key and decapsulation with the private key. Both participants obtain the same **32-byte shared secret**; the ciphertext is **1,088 bytes**. Altering the ciphertext must not reproduce the original shared secret. ML-KEM may use **implicit rejection**, so a decapsulation command can succeed even when ciphertext was changed; this alone does not imply successful authentication.

### ML-DSA-65 signature verification

`bash labs/03-ml-dsa/run.sh` produces and verifies a lattice-based signature. The expected signature size is **3,309 bytes**, versus **256 bytes** for RSA-2048. This compares storage sizes, not equal-security performance.

### Negative test: message tampering

`bash labs/04-tamper-detection/run.sh` signs "Approve deployment v1" and attempts to verify the signature against "Approve deployment v2". The original verifies; the modified message must be rejected.

## SSH: quantum-resistant key exchange is not quantum-resistant authentication

```bash
ssh -V
ssh -Q kex | grep -E 'mlkem|sntrup'
ssh -vv -o KexAlgorithms=mlkem768x25519-sha256 user@lab-server
```

Inspect the negotiated `kex: algorithm` line. Also check the **host key** and **user signature** separately. Hybrid key exchange does not make classical RSA or Ed25519 authentication post-quantum-resistant.

The optional [SSH lab](../labs/05-hybrid-ssh/README.md) provides newer composite signature guidance, but was not executed in this environment.

## Enterprise adoption

Inventory cryptographic assets, classify long-lived confidential information, validate library and vendor support, pilot hybrid cryptography, test downgrades and failures, establish rollback, and build crypto agility into application design. PKI, identity, artifact signing, SSH, TLS, KMS and HSM integrations need independent assessment.

The lesson is not to replace RSA everywhere immediately. It is to prepare systems that can replace mathematical foundations and algorithms without rearchitecting entire applications.

**Try the working labs:** https://github.com/erosons/post-quantum-cryptography-lab

### References

- https://csrc.nist.gov/pubs/fips/203/final
- https://csrc.nist.gov/pubs/fips/204/final
- https://csrc.nist.gov/pubs/fips/205/final
- https://docs.openssl.org/3.5/man1/openssl-pkeyutl/
- https://www.openssh.org/pq.html
