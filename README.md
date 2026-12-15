# Java coverage delta fixture (TDL-77 QA #4)

Minimal **Maven + JaCoCo** checkout for **`jacoco` → `coverage_delta`** on Testable dev.

Derived from [singleLanguageRepo `JV_V11_MAVEN_THINJAR_MONO_2`](https://github.com/automationqa-testing/singleLanguageRepo/tree/JV_V11_MAVEN_THINJAR_MONO_2): `pom.xml`, `src/`, and jacoco tool trigger only.

## Scan this repo

| Field | Value |
|--------|--------|
| **Branch** | `Java_check` |
| **Language** | Java 11 (Maven) |

No TypeScript or C/C++ tree on this branch.

## PASS signals (S3 / artifacts)

1. **jacoco** — completed; **`jacoco.xml`** (JaCoCo report) present.
2. **coverage_delta** — completed or measured skip consistent with a **prior** dev run on this branch; **not** a new failure mode introduced by TDL-77. Compare `coverage_delta.json` to a **pre-fix** scan of the same corpus if possible.

## Local smoke

```bash
mvn -q verify
# report: target/site/jacoco/jacoco.xml
```

## Second scan

Change a covered `.java` under `src/main/java/`, push, scan again. `coverage_delta` should report patch/churn vs the first scan baseline.