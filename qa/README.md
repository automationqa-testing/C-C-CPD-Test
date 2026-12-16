# TDL-87 — Checkov IaC validation (`qa/`)

Minimal Terraform fixtures for verifying **TDL-87** against the deployed Checkov parser fix ([PR #1305](https://github.com/automationqa-testing/ai-testable-platform/pull/1305), build `dff2a21ea`).

**Scope:** Scan **only** this directory. Do not run `terraform apply`. No AWS resources are deployed.

## Terraform input

Single file: [`main.tf`](main.tf) — three intentional misconfigurations:

| Scenario | Resource | Expected Checkov theme |
|----------|----------|------------------------|
| Open Firewall | `aws_security_group.qa` | Unrestricted inbound SSH (`0.0.0.0/0`) |
| Unencrypted Storage | `aws_ebs_volume.qa` | `encrypted = false` |
| Public Storage | `aws_s3_bucket.qa` | `acl = "public-read"` |

No other `.tf` files belong in `qa/`. The repository `main` branch has **no** other Terraform; older work on branch `TDL-87` used `TDL-87-IaC-Checkov-Validation/terraform/` and is **not** included here.

## Run Checkov locally

Requires [Checkov](https://www.checkov.io/) (captured with **3.4.15**).

**PowerShell (repo root):**

```powershell
checkov -d qa -o json --compact --quiet | Set-Content -Encoding utf8 qa\checkov-report.json
echo $LASTEXITCODE
```

**Git Bash / Linux / macOS:**

```bash
checkov -d qa -o json --compact --quiet > qa/checkov-report.json
echo $?
```

Exit code **1** is expected when failed checks exist.

Regenerate [`checkov-report.json`](checkov-report.json) after upgrading Checkov and refresh the finding tables in this README if IDs drift.

## Recorded Checkov findings (qa/ only)

See [`checkov-report.json`](checkov-report.json). Anchor failures for the three scenarios (Checkov 3.4.15):

| Scenario | Check ID | Check name | Result |
|----------|----------|------------|--------|
| Open Firewall | `CKV_AWS_24` | Ensure no security groups allow ingress from 0.0.0.0:0 to port 22 | **FAILED** |
| Unencrypted Storage | `CKV_AWS_3` | Ensure all data stored in the EBS is securely encrypted | **FAILED** |
| Public Storage | `CKV_AWS_20` | S3 Bucket has an ACL defined which allows public READ access | **FAILED** |

**Public storage note (Checkov 3.4.15):** With `acl = "public-read"` on `aws_s3_bucket`, Checkov raises **`CKV_AWS_20`** directly. Checks **`CKV_AWS_53`–`CKV_AWS_56`** (S3 Block Public Access) did **not** fail in this minimal module because there is no separate `aws_s3_bucket_public_access_block` resource to evaluate; Testable should still bucket **`CKV_AWS_20`** (and related public-S3 IDs if mapped) into `public_bucket` → `iac.public_storage_score`.

Additional failed checks on the same resources (same scan, 13 total): `CKV2_AWS_5`, `CKV2_AWS_6`, `CKV2_AWS_61`, `CKV2_AWS_62`, `CKV_AWS_18`, `CKV_AWS_21`, `CKV_AWS_23`, `CKV_AWS_145`, `CKV_AWS_189`, `CKV_AWS_144`. All must remain **`iac.violation`** rows; only mapped IDs affect bucket scores.

## Expected Testable metrics (dev, after fix)

Scores come from the **runner**, not this repo. After a fresh scan on Testable dev pointing at this branch:

| Taxonomy leaf (gate: IaC Security) | After fix (new scan) | Before fix |
|-----------------------------------|----------------------|------------|
| Open Firewall Rules → Open Network Access | **70** (one open port, −30) | **100** |
| Unencrypted Storage → Storage Encryption Gap | **Below 100** (−25 per unencrypted resource) | **100** |
| Public Storage Access → Public Exposure Risk | **Below 100** (−40 per public resource) | **100** |

Exact post-fix values depend on which Checkov checks the deployed runner raises and maps; use a **new scan** after the 16 Dec dev rollout (pre-rollout runs keep old values).

**Out of scope for this fix:** CIS Benchmark may stay “not measured”; Azure/GCP open-port findings may still score **100**.

## Evidence validation checklist

1. **Checkov JSON** — `failed_checks[]` in `qa/checkov-report.json`; count matches parser output.
2. **Real Checkov IDs** — IDs start with `CKV_AWS_` (not synthetic keyword IDs).
3. **`iac.violation`** — one row per failed check; none dropped.
4. **`iac.open_firewall_score`** — decreases when firewall checks (e.g. `CKV_AWS_24`) are bucketed.
5. **`iac.unencrypted_storage_score`** — decreases when encryption checks (e.g. `CKV_AWS_3`) are bucketed.
6. **`iac.public_storage_score`** — decreases when public-access checks (e.g. `CKV_AWS_53`+) are bucketed.
7. **`iac.cis_benchmark_score`** — only CIS-tagged benchmark results; may stay **100** if no CIS benchmark block is present in the scan.
8. **Taxonomy Gate HTML** — IaC Security leaves show completed execution with numeric scores (not synthetic 100 for repos with failures).

**Pass criteria:**

- Failed findings remain violations.
- Mapped checks land in the correct metric buckets.
- Unmapped checks stay under bucket `other` (still violations).
- Relevant scores drop from 100; do not hardcode scores in tests.
- Repositories with **no** IaC must **not** receive synthetic 100 IaC scores.

## Regression coverage (non-blocking for these three scenarios)

When validating on Testable dev, also spot-check:

- **TDL-47** — prior IaC score behavior unchanged for unrelated repos.
- **TDL-74** — prior behavior for combined tooling / scoring paths.
- **KICS + Checkov** — both runners execute where configured; violations merge without duplicate canonical paths.
- **CIS benchmark** — limited when `benchmarks` payload is empty.
- **Azure / GCP** — parser bucket maps may differ; AWS `qa/` fixtures are the primary gate for TDL-87.

## Testable dev — run this branch

1. Use branch **`BUG-TDL-87`** ([`automationqa-testing/C-C-CPD-Test`](https://github.com/automationqa-testing/C-C-CPD-Test)).
2. On **dev** ([dev-app.testable.cloud](https://dev-app.testable.cloud)), build **`dff2a21ea`** (PR #1305) — not QA (older Nov build).
3. Enable IaC / Checkov (and KICS if regression requires it).
4. Trigger a **fresh** scan (new commit or manual re-run).
5. Compare violations and `iac.*_score` metrics to the checklist above and Taxonomy Gate HTML.