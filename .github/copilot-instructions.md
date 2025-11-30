# Copilot / AI guidance for the Lainisha AL codebase

This repository contains a large Dynamics 365 Business Central AL customization suite (MSACCO-style microfinance solution) with heavy HR/Payroll, Loans, Savings and integration features. Use this guidance to help AI-assisted code generation align with repository-specific conventions and workflow.

1) Big picture & architecture
- The project is a Business Central AL extension using an OnPrem model (see `.vscode/launch.json` -> `environmentType: OnPrem`). It's a monolith of AL objects: `Tables`, `Pages`, `PageExt`, `Codeunits`, `Reports`, `ReportLayouts`, `XMLports`, and more.
- Domain modules include HR/Leave, Payroll (PR_), Loans, Savings, Agent / Mobile Banking, CRB and DCS integrations, and many custom batch jobs.
- External integrations use `Http Web Request Mgt.`, DotNet helpers, and `TempBlob`/streams for files and report exports (e.g., `ImarikaAPI.Codeunit.al`, `codeunit_51532066_CRB_API_V2.al`).

2) Naming & structural conventions (follow these when generating code)
- All object IDs must fall within the ID ranges defined in `app.json`:
  - `idRanges` from 51522000 to 51533999 — use IDs in that range for any new object.
- Filenames typically follow `type_objectid_name.al` e.g., `table_51532000_For_Savings_Account.al` or `page_51532249_Savings_Account_Card.al`.
- Many existing AL objects preserve human-readable names (e.g., `Account_Transfer.al`)—when adding objects, match local style: either `prefix` + `number` or `name` depending on surrounding files.
- For reports, RDLC layouts are in `ReportLayouts/` and referenced in `.al` by `RDLCLayout = '.alpackages/ReportLayouts/<name>.rdl';`.

3) Build / debug / publish workflow (developer visible)
- Primary dev workflow is Visual Studio Code with the AL extension. Use `AL: Download Symbols`, `AL: Package`, and `AL: Publish` to deploy.
- Debugging is set up for On-Prem server in `.vscode/launch.json`. Example settings:
  - Server: `http://localhost:8080/BC260` (update your local BC instance to match launch.json)
  - `schemaUpdateMode` is `ForceSync` — be careful when syncing with production db.
- Many objects use `RunOnClient` attributes and DotNet interop (e.g., `ApiHelper`) — these will not work on SaaS. Use OnPrem servers for debugging.

4) Integration & communication patterns
- Outbound calls use `Http Web Request Mgt.` and helper DotNet codeunits. Verify the Base URL and token generation logic before testing (e.g., `ImarikaAPI`, `CRB API` codeunits).
- Files are handled using `TempBlob`, `FileManagement` and exported via `FileManagement.BLOBExport()`.
- XML imports/exports use `XMLports` and follow the `OnPostXmlPort()` triggers.
- Job scheduling: Some features run as job queue tasks; pages expose `Remove From Job Queue`/`JobQueueVisible` flags.

5) Project-specific patterns and gotchas
- ForNAV settings and `#pragma warning disable` are used across files. When editing, maintain those pragmas unless you're intentionally cleaning warnings.
- There are multiple naming styles and legacy naming conventions (e.g., `codeunit_...` and `Cod...`). Keep new files consistent with the nearby files.
- Several callouts and endpoints contain hard-coded credentials or tokens in code; treat these as secrets and never commit new plaintext secrets (use environment/config or secure store).
- DotNet and client-side code: Many helpers use `[RunOnClient]` and DotNet types; these require OnPrem client/server and will not run in cloud/SaaS environments.

6) Where to look for examples
- External API calls: `Codeunits/ImarikaAPI.Codeunit.al`, `Codeunits/codeunit_51532066_CRB_API_V2.al`.
- TempBlob / file handling: `codeunit_51532066_CRB_API_V2.al` (PDF download logic), `ImarikaAPI.Codeunit.al` (token and JSON payloads).
- RDLC Report layout references: `ReportLayouts/*.al` and `ReportLayouts/*.rdl`.
- Job Queue usage: `Pages/page_51532237_Dividend_Simulation_Header.al`.

7) Rules for Copilot / AI coding suggestions
- Use `app.json` ID range: always provide new objects with IDs inside 51522000 - 51533999.
- Follow local naming convention when adding new files; prefer `page_51532..._Name.al` or `table_...` style for consistency.
- Avoid introducing DotNet code or `[RunOnClient]` unless absolutely necessary — if adding DotNet helpers, note that they require OnPrem debugging.
- Do not add secrets or sensitive credentials in source; if a token or password is needed, use configuration or secure storage and clearly mark where to store them.
- If a new external HTTP integration is suggested, follow existing patterns with `Http Web Request Mgt.` and `TempBlob` for JSON payloads.
- When making report changes, add or update layout files under `ReportLayouts/` and update the `RDLCLayout` attribute in the corresponding report `.al` files.

8) Quick tasks & commands
- Debug/publish extension using VS Code (AL extension): go to Command Palette -> `AL: Publish` or press F5 (with `launch.json` configured).
- Package: `AL: Package` to create `.app` artifacts (or run `alc.exe` on local developer machine).

9) Ask for clarification and feedback
- If any patterns appear inconsistent (e.g., different naming styles for object files), ask the team whether there is a preferred standard to normalize.
- If a proposed change requires DotNet or OnPrem-only behavior, confirm the intended environment and provide fallbacks for cloud/SaaS if needed.

If you want, I will add a short CONTRIBUTING section and a template for new objects (filename, id range, and a minimal sample) to this document.

---
Please review and tell me if any sections should be expanded, or if you want me to add a CONTRIBUTING / templates section or example code snippets for common patterns.