# Two .NET projects in one unit (8.0 and 10.0)

**Jira:** [TP-6321](https://testable.atlassian.net/browse/TP-6321)  
**Branch:** `TP-6321-multi-project-dotnet`  
**Repo:** [automationqa-testing/C-C-CPD-Test](https://github.com/automationqa-testing/C-C-CPD-Test)

## Coverage preview (dev)

Connect this branch in Execution Assistant → confirm repository → wait for **Coverage preview**.

### Expected
- Unit **`backend`** → summary **C# 10.0** (or 8.0); Assessment details include **both** service TFMs
- `runtime-pin` keeps coverage preview unblocked

## Layout

Fixture files for this scenario only. Manifests include lockfiles / build backends so **project type** is detected (coverage preview is not Blocked).
