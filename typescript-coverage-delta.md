# TypeScript coverage delta slice (QA #4)

Branch **`Typescript_check`** adds a minimal **vitest + `@vitest/coverage-istanbul`** layout copied from
[Nandhini-Testable/TS_tooltriggering_fix](https://github.com/Nandhini-Testable/TS_tooltriggering_fix) branch **`TS_V22_ESBUILD_BUN_MICRO`**.

## What was included (coverage-delta path only)

- `vitest.config.ts` — Istanbul provider, Cobertura + `coverage-final.json` under `coverage-vitest/`
- `packages/domain` — models, services, platform (no `analysis/` fixtures)
- `tests/*.spec.ts` — order/pricing/processor/integration specs (no analysis-only suite)
- `Tool Triggering (Synthetic Data)/vitest/trigger.yaml` — vitest command metadata

## What was omitted

Mocha, nyc, c8, esbuild, services microservices, analysis fixtures, and other non-delta tools.

## Local smoke

```bash
npm ci
npm run test:vitest
```

Committed **`package-lock.json`** so the worker can run reproducible **`npm ci`** (istanbul + vitest devDeps).

**No C/C++ tree** on this branch — use `C_CPP_Testing` / `basline_run_Test` for gcovr / diff-cover / def-use.

## Testable

Expect **`vitest-coverage`** (wave 1) then **`ts-coverage-delta`** (wave 2) on a TypeScript analysis unit.
Run twice on the same branch to exercise baseline + delta.