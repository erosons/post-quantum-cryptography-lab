# Beyond RSA: Post-Quantum Cryptography Lab

Companion repository for **Beyond RSA: The Evolution of Post-Quantum Cryptography and Enterprise Security**.

Practical OpenSSL 3.5+ experiments demonstrating RSA signatures, ML-KEM-768 key encapsulation, ML-DSA-65 signatures, tamper detection, and manual hybrid OpenSSH interoperability.

## Requirements

- Bash, OpenSSL **3.5 or later**, Python **3.8+**, coreutils
- OpenSSH 9.9+ and an authorized lab server are optional for the manual SSH lab.

```bash
openssl version
openssl list -kem-algorithms | grep ML-KEM
openssl list -signature-algorithms | grep ML-DSA
git clone https://github.com/erosons/post-quantum-cryptography-lab.git
cd post-quantum-cryptography-lab
bash tests/validate.sh
```

## Labs

| Directory | Exercise | Validation |
|---|---|---|
| [01-rsa](labs/01-rsa) | Textbook RSA math and RSA-2048 signature | Signature verified |
| [02-ml-kem](labs/02-ml-kem) | ML-KEM-768 shared secret | Matching secrets, mutated ciphertext negative test |
| [03-ml-dsa](labs/03-ml-dsa) | ML-DSA-65 signature | Signature verified |
| [04-tamper-detection](labs/04-tamper-detection) | Modified signed message | Rejected |
| [05-hybrid-ssh](labs/05-hybrid-ssh) | Hybrid SSH key exchange and optional PQ authentication | Manual client/server validation required |

All four OpenSSL labs were executed with OpenSSL 3.5.5 in an isolated environment and passed. **SSH interoperability has not been executed** and needs a compatible client and server.

See [architecture](architecture/HLD.md), [migration roadmap](enterprise/migration-roadmap.md), [security controls](enterprise/security-controls.md), and [Medium-ready article](article/beyond-rsa.md).

**Security:** Educational proof-of-concepts, not a production crypto library or end-to-end security audit. The scripts generate disposable secrets in temporary directories and clean up on exit. Never commit secrets, weaken SSH host-key checking, or assume ML-KEM key exchange makes authentication quantum-resistant.

### References

[NIST FIPS 203](https://csrc.nist.gov/pubs/fips/203/final) · [FIPS 204](https://csrc.nist.gov/pubs/fips/204/final) · [FIPS 205](https://csrc.nist.gov/pubs/fips/205/final) · [OpenSSH PQC](https://www.openssh.org/pq.html) · [OpenSSL pkeyutl](https://docs.openssl.org/3.5/man1/openssl-pkeyutl/)

MIT License.
