#!/usr/bin/env bash
set -euo pipefail
umask 077
d="$(mktemp -d)"
trap 'rm -rf -- "$d"' EXIT
printf 'Approve deployment v1\n' > "$d/message.txt"
openssl genpkey -algorithm ML-DSA-65 -out "$d/private.pem"
openssl pkey -in "$d/private.pem" -pubout -out "$d/public.pem"
openssl pkeyutl -sign -inkey "$d/private.pem" -in "$d/message.txt" -out "$d/signature.bin"
openssl pkeyutl -verify -pubin -inkey "$d/public.pem" -in "$d/message.txt" -sigfile "$d/signature.bin"
echo "ML-DSA-65 signature bytes: $(wc -c < "$d/signature.bin" | tr -d ' ')"
echo "PASS: ML-DSA signature"
