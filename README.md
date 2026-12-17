# npm workspace — Node version from member package

**Jira:** [TP-6321](https://testable.atlassian.net/browse/TP-6321)  
**Branch:** `TP-6321-nested-node-workspace`  
**Repo:** [automationqa-testing/C-C-CPD-Test](https://github.com/automationqa-testing/C-C-CPD-Test)

## Coverage preview (dev)

Connect this branch in Execution Assistant → confirm repository → wait for **Coverage preview**.

### Expected
- **Repository structure** row: **`packages/web`** (workspace member with its own lockfile)
- **Language version:** Node/TypeScript **20** from `packages/web/package.json`
- Root `package.json` only declares `workspaces` (no lock at repo root)

## Layout

Fixture files for this scenario only. Manifests include lockfiles / build backends so **project type** is detected (coverage preview is not Blocked).
