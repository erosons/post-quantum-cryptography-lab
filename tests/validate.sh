#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
command -v python3 >/dev/null
openssl version
openssl list -kem-algorithms | grep -q ML-KEM-768
openssl list -signature-algorithms | grep -q ML-DSA-65
for lab in 01-rsa 02-ml-kem 03-ml-dsa 04-tamper-detection; do
  echo "=== $lab ==="
  bash "$root/labs/$lab/run.sh"
done
echo "PASS: all 4 cryptography lab suites"
