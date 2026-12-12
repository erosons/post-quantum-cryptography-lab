#!/usr/bin/env bash
set -euo pipefail
umask 077
d="$(mktemp -d)"
trap 'rm -rf -- "$d"' EXIT
printf 'Approve deployment v1\n' > "$d/message.txt"
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out "$d/key.pem" 2>/dev/null
openssl pkey -in "$d/key.pem" -pubout -out "$d/pub.pem"
openssl dgst -sha256 -sign "$d/key.pem" -out "$d/signature.bin" "$d/message.txt"
openssl dgst -sha256 -verify "$d/pub.pem" -signature "$d/signature.bin" "$d/message.txt"
python3 "$(dirname "$0")/rsa_math.py"
echo "PASS: RSA signature"
