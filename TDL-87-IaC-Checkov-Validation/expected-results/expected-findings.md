# Expected findings (Checkov → Testable)

## Violations

Every `failed_checks[]` entry in the Checkov JSON should produce one **`iac.violation`** row in Testable (unchanged by TDL-87).

| Requirement | Pass |
|-------------|------|
| Failed check count in JSON | Matches violation count from Checkov parser |
| Bucket `b` in scope payload | `open_firewall`, `unencrypted_storage`, `public_bucket`, `cis`, or `other` |
| Unmapped IDs | Stay violations with `b: other` — must **not** disappear |

## Metrics (TDL-87 fix)

On **broken** dev parser, bucket counts stay **0** for real `CKV_AWS_*` IDs → all four scores stay **100**.

On **fixed** parser (TP-6679 / PR #1305), expect:

| metric_key | Expectation |
|------------|-------------|
| `iac.open_firewall_score` | **&lt; 100** when `CKV_AWS_24` / `CKV_AWS_25` (and other mapped firewall checks) fail |
| `iac.unencrypted_storage_score` | **&lt; 100** when `CKV_AWS_3`, `CKV_AWS_145`, `CKV_AWS_189` fail |
| `iac.public_storage_score` | **&lt; 100** when `CKV_AWS_53`–`56`, `CKV_AWS_70` fail |
| `iac.cis_benchmark_score` | Driven only by CIS-tagged pass/fail; may stay **100** if `benchmarks` is empty |

Reference planted scores (not guaranteed for this repo’s failure counts): firewall **10**, unencrypted **25**, public **20**.

## Taxonomy gate

After a Testable run on branch **`TDL-87`** with IaC enabled:

1. **IaC Security** — Open Network Access, Storage Encryption Gap, Public Exposure Risk show numeric values and execution **completed** (not “no IaC”).
2. **Static Code Analysis → IaC Security Scanning** — count leaves reflect bucketed violations where applicable.
3. Export HTML and compare to `expected-buckets.json` anchor IDs.

## Reports in this repo

| File | Purpose |
|------|---------|
| `checkov-report-full.json` | Full `terraform/` tree |
| `checkov-report-firewall.json` | Scenario 1 only |
| `checkov-report-unencrypted-storage.json` | Scenario 2 only |
| `checkov-report-public-storage.json` | Scenario 3 only |
| `checkov-report-cis-benchmark.json` | Scenario 4 only |