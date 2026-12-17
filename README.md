# Nested .NET under solution (.slnx)

**Jira:** [TP-6321](https://testable.atlassian.net/browse/TP-6321)  
**Branch:** `TP-6321-nested-dotnet-api`  
**Repo:** [automationqa-testing/C-C-CPD-Test](https://github.com/automationqa-testing/C-C-CPD-Test)

## Coverage preview (dev)

Connect this branch in Execution Assistant → confirm repository → wait for **Coverage preview**.

### Expected
- **Repository structure** row: **`api`** (nested `.csproj` under `api/api/` is a reporting scope, not a separate row)
- **Language version:** C# **10.0** (from `api/api/api.csproj`)
- **Project type:** MSBUILD · **Continue** enabled

## Layout

Fixture files for this scenario only. Manifests include lockfiles / build backends so **project type** is detected (coverage preview is not Blocked).
