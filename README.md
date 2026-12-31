# Relack PQC Readiness Toolkit

[![Website](https://img.shields.io/badge/Website-relack.com-10b981)](https://relack.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Lightweight, read-only utilities and templates for verifying **Post-Quantum Cryptography (PQC)** TLS readiness (`X25519MLKEM768` / `ML-KEM-1024`) and generating **CycloneDX 1.6 Cryptography Bill of Materials (CBOM)** inventories aligned with **NSA PP-26-4956** and **OMB M-26-15**.

> **Need a full external + internal posture audit?**
> Run a free website posture check or full 3-Axis Quantum & Server Audit at **[relack.com](https://relack.com)** (`https://relack.com/analyze`).

---

## Included Files

1. [`check-pqc-tls.sh`](check-pqc-tls.sh) — Read-only Bash script using standard `openssl s_client` to test whether a target TLS endpoint negotiates hybrid post-quantum key exchange (`X25519MLKEM768` / `SecP256r1MLKEM768`) or classical ECDHE.
2. [`cbom-template.cdx.json`](cbom-template.cdx.json) — Minimal CycloneDX 1.6 CBOM JSON starter template for documenting TLS cipher suites, X.509 certificates, and key-exchange algorithms.

---

## Quick Start

```bash
chmod +x check-pqc-tls.sh
./check-pqc-tls.sh relack.com 443
```

### Requirements
- `openssl` (OpenSSL **3.5+** recommended for native `X25519MLKEM768` testing)

---

## Links

- **Free Website Security & PQC Check:** https://relack.com
- **3-Axis Quantum & Server Audits:** https://relack.com/analyze
- **Engineering Guides & Research:** https://relack.com/articles
- **Pricing:** https://relack.com/pricing
- **Contact:** system@relack.com
