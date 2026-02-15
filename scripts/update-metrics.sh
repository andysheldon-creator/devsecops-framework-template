#!/usr/bin/env bash
set -euo pipefail

echo "=== Updating Metrics Dashboard ==="

METRICS_FILE="docs/METRICS.md"
TODAY=$(date +%Y-%m-%d)

# 1. Coverage metrics from Jest JSON summary
if [ -f "coverage/coverage-summary.json" ]; then
  echo "--- Extracting coverage data ---"
  STATEMENTS=$(python3 -c "
import json
with open('coverage/coverage-summary.json') as f:
    d = json.load(f)
t = d['total']
print(f\"{t['statements']['pct']}|{t['branches']['pct']}|{t['functions']['pct']}|{t['lines']['pct']}\")
" 2>/dev/null || echo "N/A|N/A|N/A|N/A")

  IFS='|' read -r STMT BRANCH FUNC LINE <<< "$STATEMENTS"
  COVERAGE_ROW="| $TODAY | $STMT% | $BRANCH% | $FUNC% | $LINE% |"
  echo ""
  echo "Coverage row for $METRICS_FILE (## Test Coverage):"
  echo "$COVERAGE_ROW"
else
  echo "No coverage data found. Run 'npm run test:coverage' first."
fi

# 2. Security findings from SAST results
if [ -f "sast-npm-audit-results.json" ]; then
  echo ""
  echo "--- Extracting security findings ---"

  CRIT=0; HIGH=0; MED=0; LOW=0

  AUDIT_DATA=$(python3 -c "
import json
with open('sast-npm-audit-results.json') as f:
    d = json.load(f)
v = d.get('metadata', {}).get('vulnerabilities', {})
print(f\"{v.get('critical', 0)}|{v.get('high', 0)}|{v.get('moderate', 0)}|{v.get('low', 0)}\")
" 2>/dev/null || echo "0|0|0|0")
  IFS='|' read -r CRIT HIGH MED LOW <<< "$AUDIT_DATA"

  SEC_ROW="| $TODAY | $CRIT | $HIGH | $MED | $LOW | npm-audit |"
  echo ""
  echo "Security row for $METRICS_FILE (## Security Findings):"
  echo "$SEC_ROW"
fi

echo ""
echo "=== Done. Copy the rows above into $METRICS_FILE ==="
