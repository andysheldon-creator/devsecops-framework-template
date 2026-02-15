#!/usr/bin/env bash
set -euo pipefail

echo "=== SAST: Static Application Security Testing ==="
echo ""

FAIL=0

# 1. ESLint with security plugins
echo "--- [1/3] ESLint Security Scan ---"
if npx eslint . --config config/eslint-security.js --format json --output-file sast-eslint-results.json; then
  echo "ESLint: PASS"
else
  echo "ESLint: FINDINGS DETECTED (see sast-eslint-results.json)"
  FAIL=1
fi

# 2. Semgrep
echo ""
echo "--- [2/3] Semgrep Scan ---"
if command -v semgrep &> /dev/null; then
  if semgrep scan --config p/javascript --config p/typescript --json --output sast-semgrep-results.json .; then
    echo "Semgrep: PASS"
  else
    echo "Semgrep: FINDINGS DETECTED (see sast-semgrep-results.json)"
    FAIL=1
  fi
else
  echo "Semgrep not installed locally, skipping (will run in CI via Docker)"
fi

# 3. npm audit
echo ""
echo "--- [3/3] npm audit ---"
if npm audit --audit-level=high --json > sast-npm-audit-results.json 2>&1; then
  echo "npm audit: PASS"
else
  echo "npm audit: HIGH/CRITICAL vulnerabilities found (see sast-npm-audit-results.json)"
  FAIL=1
fi

echo ""
if [ "$FAIL" -ne 0 ]; then
  echo "=== SAST: FAILED - Review findings above ==="
  exit 1
else
  echo "=== SAST: ALL CHECKS PASSED ==="
fi
