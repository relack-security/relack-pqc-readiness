#!/usr/bin/env bash
# Read-only Post-Quantum TLS handshake check using standard OpenSSL.
# Usage: ./check-pqc-tls.sh <hostname> [port]

set -euo pipefail

HOST="${1:-}"
PORT="${2:-443}"

if [[ -z "$HOST" ]]; then
  echo "Usage: $0 <hostname> [port]"
  exit 1
fi

echo "OpenSSL version: $(openssl version)"
echo "Testing PQC hybrid key exchange against ${HOST}:${PORT}..."

OUTPUT=$(echo | openssl s_client -connect "${HOST}:${PORT}" -servername "$HOST" -groups X25519MLKEM768:X25519:prime256v1 2>&1 || true)

echo "$OUTPUT" | grep -E "Protocol|Cipher|Server Temp Key|Negotiated|Peer signature|Verification" || true

if echo "$OUTPUT" | grep -qi "MLKEM"; then
  echo "PASS: Hybrid Post-Quantum key exchange negotiated."
else
  echo "INFO: Classical key exchange negotiated (or local OpenSSL < 3.5)."
fi
