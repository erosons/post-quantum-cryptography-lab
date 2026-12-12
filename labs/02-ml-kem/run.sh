#!/usr/bin/env bash
set -euo pipefail
umask 077
d="$(mktemp -d)"
trap 'rm -rf -- "$d"' EXIT
openssl genpkey -algorithm ML-KEM-768 -out "$d/private.pem"
openssl pkey -in "$d/private.pem" -pubout -out "$d/public.pem"
openssl pkeyutl -encap -pubin -inkey "$d/public.pem" -out "$d/ct.bin" -secret "$d/alice.bin"
openssl pkeyutl -decap -inkey "$d/private.pem" -in "$d/ct.bin" -secret "$d/bob.bin"
cmp "$d/alice.bin" "$d/bob.bin"
test "$(wc -c < "$d/alice.bin" | tr -d ' ')" = 32
test "$(wc -c < "$d/ct.bin" | tr -d ' ')" = 1088
echo "PASS: ML-KEM-768 matching 32-byte shared secret"
python3 - "$d/ct.bin" "$d/bad.bin" <<'PY'
import sys
b=bytearray(open(sys.argv[1],"rb").read()); b[0]^=1
open(sys.argv[2],"wb").write(b)
PY
if openssl pkeyutl -decap -inkey "$d/private.pem" -in "$d/bad.bin" -secret "$d/bad-secret.bin" >/dev/null 2>&1; then
  if cmp -s "$d/alice.bin" "$d/bad-secret.bin"; then
    echo "FAIL: altered ciphertext produced original secret"; exit 1
  fi
fi
echo "PASS: altered ciphertext did not recover original secret"
# ML-KEM implicit rejection may yield a different secret, not necessarily an error.
