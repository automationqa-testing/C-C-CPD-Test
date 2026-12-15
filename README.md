# TypeScript coverage delta fixture (QA #4)

Minimal **vitest + `@vitest/coverage-istanbul`** checkout for **`vitest-coverage` → `ts-coverage-delta`** on Testable dev.

Derived from [Nandhini-Testable/TS_tooltriggering_fix](https://github.com/Nandhini-Testable/TS_tooltriggering_fix) branch **`TS_V22_ESBUILD_BUN_MICRO`** (domain package + vitest specs only).

## Scan this repo

| Field | Value |
|--------|--------|
| **Branch** | `Typescript_check` |
| **Language** | TypeScript (Node / vitest) |

No C/C++ CMake tree — gcovr / diff-cover / def-use are **out of scope** on this branch.

## PASS signals

1. **vitest-coverage** — completed; artifacts include `cobertura-coverage.xml` and `coverage-final.json`.
2. **ts-coverage-delta** — completed on a **second** scan of the same branch (not `no_cobertura_input`); first scan may skip with no baseline.

## Local smoke

```bash
npm ci
npm run test:vitest
```

## Second scan

Change a covered `.ts` file under `packages/domain/src/`, push, and scan again. `ts-coverage-delta` should report changed lines vs the first scan.