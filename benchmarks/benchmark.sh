#!/usr/bin/env bash
set -euo pipefail
openssl version
openssl speed -seconds 3 rsa2048
openssl speed -seconds 3 mldsa65
echo "Environment-specific measurements; these are not equivalent security comparisons."
