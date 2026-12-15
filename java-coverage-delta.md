# Java coverage delta slice (TDL-77 QA #4)

## What to check after scan (S3 or tool output)

| Tool | Artifact | PASS |
|------|-----------|------|
| **jacoco** | `jacoco.xml` (+ summaries) | Task **completed**; XML has LINE counters |
| **coverage_delta** | `coverage_delta.json` | **Not** missing current JaCoCo; **`skip_reason`** (if any) matches **pre-TDL-77** behavior on `JV_V11_MAVEN_THINJAR_MONO_2` |

### `coverage_delta.json` fields (Java)

- **`current_report`** / JaCoCo discovery — should reference this run’s **jacoco** output when jacoco succeeded.
- **`baseline_report`** / **`.wb_baseline_jacoco.xml`** — may be absent on **first** successful jacoco scan (same idea as TS `baseline_status: missing`).
- **`coverage_diff`** / **`churn`** — populated after a **second** scan with a small Java change.
- **Regression FAIL for TDL-77:** jacoco completed but **coverage_delta** newly fails or skips with **no JaCoCo input** when it did not before.

## Omitted (non-delta)

PMD, Checkstyle, SpotBugs, PIT, OWASP, metrics-data, and other Tool Triggering blocks from the full singleLanguageRepo branch.