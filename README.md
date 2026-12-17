# Python subpackage `requires-python` on root unit

**Jira:** [TP-6321](https://testable.atlassian.net/browse/TP-6321)  
**Branch:** `TP-6321-nested-python-subpackage`  
**Repo:** [automationqa-testing/C-C-CPD-Test](https://github.com/automationqa-testing/C-C-CPD-Test)

## Coverage preview (dev)

Connect this branch in Execution Assistant → confirm repository → wait for **Coverage preview**.

### Expected
- **Repository structure** row: **`pkg`**
- **Language version:** Python **3.11** from `pkg/pyproject.toml`
- (Engine pytest uses a root unit + member; this branch uses unit **`pkg`** so the path appears in coverage preview.)

## Layout

Fixture files for this scenario only. Manifests include lockfiles / build backends so **project type** is detected (coverage preview is not Blocked).
