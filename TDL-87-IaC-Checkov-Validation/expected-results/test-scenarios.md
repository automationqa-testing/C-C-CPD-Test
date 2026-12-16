# TDL-87 test scenarios

Static Terraform only — **do not** `terraform apply`. Checkov **3.4.15** was used to capture IDs in this folder.

## Scenario 1 — Open firewall (`terraform/firewall/`)

| Field | Value |
|--------|--------|
| TDL-87 bucket | `open_firewall` |
| Testable metric | `iac.open_firewall_score` |
| Intent | Security group + rule allow ingress from `0.0.0.0/0` on **22** and **3389** |

**Anchor failed check IDs (real):**

| check_id | check_name |
|----------|------------|
| `CKV_AWS_24` | Ensure no security groups allow ingress from 0.0.0.0/0 to port 22 |
| `CKV_AWS_25` | Ensure no security groups allow ingress from 0.0.0.0/0 to port 3389 |

Additional failures (count toward violations; bucket mapping depends on parser table / `check_name`): `CKV_AWS_23`, `CKV_AWS_382`, `CKV2_AWS_5`.

**Planted Testable expectation (after parser fix):** score **below 100**; reference planted repo used **10** for one failure set — this repo may differ by failure count.

Formula (unchanged): `max(0, 100 − open_port×30 − open_cidr×15)`.

---

## Scenario 2 — Unencrypted storage (`terraform/unencrypted-storage/`)

| Field | Value |
|--------|--------|
| TDL-87 bucket | `unencrypted_storage` |
| Testable metric | `iac.unencrypted_storage_score` |
| Intent | S3 bucket without SSE; EBS volume `encrypted = false` |

**Anchor failed check IDs (real):**

| check_id | check_name |
|----------|------------|
| `CKV_AWS_3` | Ensure all data stored in the EBS is securely encrypted |
| `CKV_AWS_189` | Ensure EBS Volume is encrypted by KMS using a customer managed Key (CMK) |
| `CKV_AWS_145` | Ensure that S3 buckets are encrypted with KMS by default |

**Planted reference score:** **25** (example with three bucketed unencrypted findings).

Formula: `max(0, 100 − unencrypted_storage×25)`.

---

## Scenario 3 — Public storage (`terraform/public-storage/`)

| Field | Value |
|--------|--------|
| TDL-87 bucket | `public_storage` |
| Testable metric | `iac.public_storage_score` |
| Intent | Public access block disabled; bucket policy allows `Principal: *` |

**Anchor failed check IDs (real):**

| check_id | check_name |
|----------|------------|
| `CKV_AWS_70` | Ensure S3 bucket does not allow an action with any Principal |
| `CKV_AWS_53` | Ensure S3 bucket has block public ACLS enabled |
| `CKV_AWS_54` | Ensure S3 bucket has block public policy enabled |
| `CKV_AWS_55` | Ensure S3 bucket has ignore public ACLs enabled |
| `CKV_AWS_56` | Ensure S3 bucket has restrict_public_buckets enabled |

**Planted reference score:** **20** (example with two bucketed public-storage findings).

Formula: `max(0, 100 − public_storage×40)`.

---

## Scenario 4 — CIS benchmark (`terraform/cis-benchmark/`)

| Field | Value |
|--------|--------|
| TDL-87 bucket | `cis_benchmark` (when parser recognises CIS) |
| Testable metric | `iac.cis_benchmark_score` |
| Intent | Weak IAM password policy; CloudTrail without log validation / KMS / multi-region |

**Sample failed check IDs (real):** `CKV_AWS_36`, `CKV_AWS_9`–`CKV_AWS_15`, `CKV_AWS_67`, `CKV_AWS_35`, `CKV_AWS_252`.

**Important:** In Checkov **3.4.15** JSON from this scan, `benchmarks` was **`null`** on these failures. `iac.cis_benchmark_score` may remain **100** until the parser maps CIS via `benchmarks`, check metadata, or `check_name`. Re-open `checkov-report-cis-benchmark.json` after your Checkov version pin.

CIS formula: `(passed_cis / total_cis) × 100`, or **100** when no CIS-tagged checks exist.

---

## Full tree scan

`expected-results/checkov-report-full.json` — all modules via root `terraform/main.tf` (**45** failed checks at generation time).

## KICS

Same Terraform is valid HCL for KICS. KICS emits violations; **Checkov** still owns the four `iac.*_score` metrics in Testable.