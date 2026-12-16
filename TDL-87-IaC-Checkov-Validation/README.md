# TDL-87 IaC Checkov Validation

Terraform fixtures for **[TDL-87](https://testable.atlassian.net/browse/TDL-87)**: prove that real Checkov check IDs (`CKV_AWS_*`, etc.) map into Testable IaC **metric buckets** after the `checkov_parser` fix (TP-6679).

This tree lives on branch **`TDL-87`** in [`automationqa-testing/C-C-CPD-Test`](https://github.com/automationqa-testing/C-C-CPD-Test). It can be split into its own GitHub repo named `TDL-87-IaC-Checkov-Validation` if you prefer an isolated repository.

## What bug this validates

Checkov emits **violations** with opaque IDs such as `CKV_AWS_24`. The old parser tried to find words like `FIREWALL` **inside** the ID, so almost nothing was bucketed. Repository metrics stayed at **100**:

- `iac.open_firewall_score`
- `iac.unencrypted_storage_score`
- `iac.public_storage_score`
- `iac.cis_benchmark_score`

Violations still appeared; **taxonomy IaC Security scores did not move**.

## Layout

```text
TDL-87-IaC-Checkov-Validation/
├── README.md
├── terraform/               # static HCL — no AWS deploy
├── expected-results/        # Checkov JSON + expectations
└── scripts/run-checkov.sh
```

| Scenario | Path | Primary Checkov IDs |
|----------|------|-------------------|
| Open firewall | `terraform/firewall/` | `CKV_AWS_24`, `CKV_AWS_25` |
| Unencrypted storage | `terraform/unencrypted-storage/` | `CKV_AWS_3`, `CKV_AWS_145`, `CKV_AWS_189` |
| Public storage | `terraform/public-storage/` | `CKV_AWS_53`–`56`, `CKV_AWS_70` |
| CIS-oriented | `terraform/cis-benchmark/` | `CKV_AWS_9`–`15`, `CKV_AWS_36`, … (see JSON) |

Details: [`expected-results/test-scenarios.md`](expected-results/test-scenarios.md).

## Install Checkov

```bash
pip install checkov
checkov --version
```

Captured with **Checkov 3.4.15**. Re-run `scripts/run-checkov.sh` after upgrading and refresh `expected-results/*.json` if IDs drift.

## Run scans locally (no AWS credentials)

**Git Bash / Linux / macOS:**

```bash
cd TDL-87-IaC-Checkov-Validation
chmod +x scripts/run-checkov.sh
./scripts/run-checkov.sh
```

**Windows (PowerShell):**

```powershell
cd TDL-87-IaC-Checkov-Validation
checkov -d terraform\firewall -o json --compact --quiet > expected-results\checkov-report-firewall.json
checkov -d terraform\unencrypted-storage -o json --compact --quiet > expected-results\checkov-report-unencrypted-storage.json
checkov -d terraform\public-storage -o json --compact --quiet > expected-results\checkov-report-public-storage.json
checkov -d terraform\cis-benchmark -o json --compact --quiet > expected-results\checkov-report-cis-benchmark.json
checkov -d terraform -o json --compact --quiet > expected-results\checkov-report-full.json
```

Exit code **1** is normal when failures exist.

**Do not** run `terraform apply`. Provider blocks use dummy credentials for static analysis only.

## JSON reports

| Output | Description |
|--------|-------------|
| `expected-results/checkov-report-full.json` | All scenarios (root modules) |
| `expected-results/checkov-report-<scenario>.json` | Per-scenario scan |
| `expected-results/expected-buckets.json` | Anchor IDs + full failed-check lists |
| `expected-results/expected-findings.md` | Testable violation + metric expectations |

## Connect to Testable

1. Use repository **`automationqa-testing/C-C-CPD-Test`**, branch **`TDL-87`**.
2. Ensure the pipeline includes **IaC** (`checkov` task) and optionally **KICS** on the same run.
3. Point the IaC scanner at **`TDL-87-IaC-Checkov-Validation/terraform`** (or repo root if your wave includes nested paths).
4. Run a whitebox / confidence pipeline that produces a **taxonomy gate** export.

### Expected Testable outcomes (after parser fix)

| Metric | Expect |
|--------|--------|
| `iac.open_firewall_score` | **Below 100** |
| `iac.unencrypted_storage_score` | **Below 100** |
| `iac.public_storage_score` | **Below 100** |
| `iac.cis_benchmark_score` | Based on CIS-tagged checks only (may stay 100 — see scenario 4) |

Example reference scores from the planted Testable case: **10 / 25 / 20** — your counts may differ; formulas are not changed in this repo.

### Taxonomy gate

- **IaC Security** leaves should show numbers and completed execution (not “no infrastructure-as-code”).
- **IaC Security Scanning** (SCA) count leaves may rise for bucketed violations.
- KICS violations should still appear; **Checkov** remains the source of aggregated `iac.*_score` metrics.

## Push this branch to GitHub

From your clone of `C-C-CPD-Test`:

```bash
git checkout TDL-87
git add TDL-87-IaC-Checkov-Validation
git commit -m "Add TDL-87 Checkov IaC metric validation Terraform fixtures"
git push -u origin TDL-87
```

### Optional: standalone repository

```bash
git subtree split -P TDL-87-IaC-Checkov-Validation -b tdl87-standalone
# Create empty repo TDL-87-IaC-Checkov-Validation on GitHub, then:
git push git@github.com:automationqa-testing/TDL-87-IaC-Checkov-Validation.git tdl87-standalone:main
```

## KICS compatibility

Resources use standard AWS provider resources (security groups, S3, EBS, CloudTrail, IAM password policy) without exotic syntax. KICS should report query violations independently; do not expect KICS to populate Checkov score metrics.