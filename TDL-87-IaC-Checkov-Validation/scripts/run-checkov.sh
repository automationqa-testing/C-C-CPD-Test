#!/usr/bin/env bash
# Run Checkov against TDL-87 Terraform scenarios (static scan — no AWS credentials).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TF_ROOT="${ROOT}/terraform"
OUT="${ROOT}/expected-results"
CHECKOV_VERSION_NOTE="Checkov 3.4.x (see README)"

mkdir -p "${OUT}"

if ! command -v checkov >/dev/null 2>&1; then
  echo "checkov not found. Install: pip install checkov" >&2
  exit 1
fi

echo "Using $(checkov --version 2>/dev/null || true)"
echo "Writing JSON reports to ${OUT}/"

SCENARIOS=(firewall unencrypted-storage public-storage cis-benchmark)
for scenario in "${SCENARIOS[@]}"; do
  echo "Scanning scenario: ${scenario}"
  checkov -d "${TF_ROOT}/${scenario}" -o json --compact --quiet \
    > "${OUT}/checkov-report-${scenario}.json" || true
done

echo "Scanning full terraform tree (modules aggregated)"
checkov -d "${TF_ROOT}" -o json --compact --quiet \
  > "${OUT}/checkov-report-full.json" || true

echo "Done. Review failed_checks in ${OUT}/checkov-report-*.json"
echo "${CHECKOV_VERSION_NOTE}"