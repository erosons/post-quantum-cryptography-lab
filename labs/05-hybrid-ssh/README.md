# Manual hybrid SSH interoperability lab

The SSH lab is **not run in CI**. You need a compatible client and an authorized, compatible SSH server.

Inspect algorithms:

```bash
ssh -V
ssh -Q kex | grep -E 'mlkem|sntrup' || true
ssh -Q key | grep -i mldsa || true
ssh -Q sig | grep -i mldsa || true
```

Force a hybrid post-quantum **key exchange** on a test system:

```bash
ssh -vv -o KexAlgorithms=mlkem768x25519-sha256 user@lab-server
```

Look for `kex: algorithm: mlkem768x25519-sha256`. This validates the negotiated key exchange, **not** the host-key or user-authentication signature. Assess those separately.

Recent OpenSSH builds may support composite ML-DSA-44/Ed25519 SSH identities. Check the key types supported by your installed version before generating keys. On a compatible version:

```bash
ssh-keygen -t mldsa44-ed25519 -f "$HOME/.ssh/id_pqc_lab" -C pqc-lab
```

Do not overwrite working credentials, disable host key verification or use a production server as a test target. Validate authentication support and rollback before migration.

Sources: https://www.openssh.org/pq.html and https://www.openssh.org/releasenotes.html
