# Multi-target .csproj (SET)

**Jira:** [TP-6321](https://testable.atlassian.net/browse/TP-6321)  
**Branch:** `TP-6321-multi-target-dotnet`  
**Repo:** [automationqa-testing/C-C-CPD-Test](https://github.com/automationqa-testing/C-C-CPD-Test)

## Coverage preview (dev)

Connect this branch in Execution Assistant → confirm repository → wait for **Coverage preview**.

### Expected
- Unit **`svc`** → C# **10.0** on the summary row; Assessment details still show **8.0** and **10.0** on `lib.csproj` (multi-target SET)
- `runtime-pin` supplies an exact TFM so coverage preview is not Blocked

## Layout

Fixture files for this scenario only. Manifests include lockfiles / build backends so **project type** is detected (coverage preview is not Blocked).
