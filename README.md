# C/C++ coverage delta fixture (TDL-77)

Minimal **CMake + CTest + gcovr** project for validating **gcovr → diff-cover → def-use** on Testable dev.

Derived from [twoLanguageRepos `PY_C_CPP`](https://github.com/automationqa-testing/twoLanguageRepos/tree/PY_C_CPP): root `CMakeLists.txt`, `cjson-ccpp-golden/`, and `integration/cpp/` only (no Python corpus).

## Scan this repo

| Field | Value |
|--------|--------|
| **Branch** | `C_CPP_Testing` |
| **Language** | C / C++ (CMake) |

No committed `.wb_baseline_sha` at repo root — baseline should come from the **platform** (`BASELINE_RESOLVING_TOOLS` / previous scan).

## PASS (after platform fix)

1. **gcovr** — completed (line/branch coverage from CTest).
2. **diff-cover** — completed with patch metrics (**not** `no_cobertura_report`, **not** `no_baseline`).
3. **def-use** — completed with `dataflow.dyn_measured = 1` and `dataflow.dyn_c_covered` present.

## FAIL (bug on dev)

- gcovr completed but diff-cover `no_cobertura_report` (runner looked for sibling `gcovr/cobertura.xml`).
- diff-cover `no_baseline` (handler did not write `.wb_baseline_sha` for diff-cover).
- def-use `dyn_measured = 0` (no `line_hits.json` from gcovr).

## Second scan

Commit a small change to a **tested** C file (e.g. `cjson-ccpp-golden/cJSON.c`), scan again on `C_CPP_Testing`. diff-cover should report **changed lines** vs the first scan commit.

## Local build (optional)

```bash
cmake -S . -B build-gcov -DCMAKE_BUILD_TYPE=Debug -DCMAKE_C_FLAGS=--coverage -DCMAKE_EXE_LINKER_FLAGS=--coverage
cmake --build build-gcov
ctest --test-dir build-gcov/tests --output-on-failure
```

Jira: [TDL-77](https://testable.atlassian.net/browse/TDL-77)