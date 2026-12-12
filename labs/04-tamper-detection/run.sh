#!/usr/bin/env bash
set -euo pipefail
umask 077
d="$(mktemp -d)"
trap 'rm -rf -- "$d"' EXIT
printf 'Approve deployment v1\n' > "$d/original.txt"
printf 'Approve deployment v2\n' > "$d/tampered.txt"
openssl genpkey -algorithm ML-DSA-65 -out "$d/private.pem"
openssl pkey -in "$d/private.pem" -pubout -out "$d/public.pem"
openssl pkeyutl -sign -inkey "$d/private.pem" -in "$d/original.txt" -out "$d/signature.bin"
openssl pkeyutl -verify -pubin -inkey "$d/public.pem" -in "$d/original.txt" -sigfile "$d/signature.bin"
if openssl pkeyutl -verify -pubin -inkey "$d/public.pem" -in "$d/tampered.txt" -sigfile "$d/signature.bin" >/dev/null 2>&1; then
 echo "FAIL: Tampering undetected"; exit 1
fi
echo "PASS: Tampered message rejected"
