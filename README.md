# Oracle PL/SQL Package Wrapper

Automated Oracle PL/SQL package wrapping and release generation using GitHub Actions and a self-hosted runner.

---

## Problem Statement

Oracle package bodies contain proprietary business logic that should not be distributed in plain text during software releases.

Manually wrapping package bodies and creating release bundles can be repetitive, error-prone, and difficult to standardize across modules.

---

## Solution

This project automates the process of:

- Wrapping Oracle package bodies using Oracle's Wrap Utility
- Generating deployment-ready release artifacts
- Producing installation scripts
- Creating release manifests
- Publishing artifacts through GitHub Actions
- Executing builds from a self-hosted runner

---

## Features

- Oracle package body wrapping
- Module-based release generation
- Dynamic package discovery
- Automatic install.sql generation
- Automatic manifest.json generation
- GitHub Actions integration
- Self-hosted runner support
- Downloadable release artifacts

---

## Architecture

```text
Developer
    ↓
GitHub Repository
    ↓
GitHub Actions
    ↓
Self-Hosted Runner
    ↓
Oracle Wrap Utility
    ↓
Release Artifact
```

---

## 🧰 Project Structure

```text
PLSQL_Packages_Wrapped/

├── modules/

│   ├── HR/

│   │   ├── employee_pkg.pks

│   │   ├── employee_pkg.pkb

│   │   ├── payroll_pkg.pks

│   │   └── payroll_pkg.pkb

│   │

│   └── DRIVERS/

│       ├── driver_pkg.pks

│       ├── driver_pkg.pkb

│       ├── license_pkg.pks

│       └── license_pkg.pkb

│

├── scripts/

│   └── wrap_packages.bat

│

├── release/

│

├── .github/

│   └── workflows/

│       └── wrap.yml

│

└── README.md
```

---

## How It Works

When a workflow is triggered:

1. Source code is checked out from GitHub.
2. The selected module is scanned for package bodies (`*.pkb`).
3. Oracle Wrap Utility wraps each package body.
4. Package specifications (`*.pks`) are copied to the release directory.
5. `install.sql` is generated automatically.
6. `manifest.json` is generated automatically.
7. Release artifacts are uploaded to GitHub Actions.

---

## Self-Hosted Runner

The workflow executes on a self-hosted Windows runner with Oracle installed.

### Why Self-Hosted?

GitHub-hosted runners do not include:

- Oracle Database
- Oracle Client
- Oracle Wrap Utility (`wrap.exe`)

The self-hosted runner provides access to Oracle's Wrap Utility, enabling actual package wrapping during workflow execution.

### Verify Oracle Wrap Utility

```cmd
where wrap
```

Expected output:

```text
C:\oracle19c\bin\wrap.exe
```

---

## Local Testing

Before using GitHub Actions, verify that package wrapping works locally.

### Wrap All Modules

```cmd
scripts\wrap_packages.bat ALL
```

### Wrap a Specific Module

```cmd
scripts\wrap_packages.bat DRIVERS
```

### Expected Output

```text
release/
└── DRIVERS/
    ├── driver_pkg.pks
    ├── driver_pkg_wrapped.plb
    ├── license_pkg.pks
    ├── license_pkg_wrapped.plb
    ├── install.sql
    └── manifest.json
```

### Verify Package Was Wrapped

Open a generated `.plb` file.

Example:

```text
driver_pkg_wrapped.plb
```

Expected content:

```sql
CREATE OR REPLACE PACKAGE BODY driver_pkg wrapped
a000000
1
abcd...
```

The original package body source code should no longer be readable.

---

## Setting Up a Self-Hosted Runner

### Prerequisites

- Windows machine
- Git installed
- Oracle Database or Oracle Client installed
- GitHub repository access

---

### Create Runner Directory

Open Powershell as Administrator:

```cmd
mkdir C:\GitHubRunner
cd C:\GitHubRunner
mkdir actions-runner
cd actions-runner
```

---

### Download Runner

Navigate to:


Repository
    ↓
Settings
    ↓
Actions
    ↓
Runners
    ↓
New Self-Hosted Runner
```

Choose:

```text
Operating System: Windows
Architecture: x64
```

Download and extract the runner package into:

```text
C:\GitHubRunner\actions-runner
```

---

### Configure Runner

Run the GitHub-generated command.

Example:

```cmd
config.cmd --url https://github.com/CloudFay002/PLSQL_Packages_Wrapped --token XXXXX
```

#### Runner Group

Press Enter to use:

```text
Default
```

#### Runner Name

Example:

```text
PLSQL-WRAP-RUNNER
```

#### Labels

Example:

```text
oracle,plsql,wrap
```

#### Work Folder

Press Enter to use:

```text
_work
```

---

### Start Runner

```cmd
run.cmd
```

Expected output:

```text
Listening for Jobs
```

Verify the runner appears online:

```text
Repository
→ Settings
→ Actions
→ Runners
```

---

## Testing the Workflow

### Push Changes

```cmd
git add .
git commit -m "Add DRIVERS module"
git push
```

---

### Trigger Workflow

Navigate to:

```text
Actions
→ Wrap Module
→ Run Workflow
```

Select:

```text
Module = DRIVERS
```

Click:

```text
Run Workflow
```

---

### Monitor Execution

The self-hosted runner should receive the job.

Example:

```text
Running job: Wrap Packages
```

Workflow stages:

```text
Checkout Repository
        ↓
Wrap Packages
        ↓
Generate install.sql
        ↓
Generate manifest.json
        ↓
Upload Artifact
```

---

### Download Artifact

After a successful workflow run:

```text
Actions  →  Workflow Run  →  Artifacts
```

Download the generated release package.

Example:

```text
DRIVERS/
├── driver_pkg.pks
├── driver_pkg_wrapped.plb
├── license_pkg.pks
├── license_pkg_wrapped.plb
├── install.sql
├── manifest.json
└── release_info.txt
```

---

## Sample Release Artifact

```text
HR/
├── employee_pkg.pks
├── employee_pkg_wrapped.plb
├── payroll_pkg.pks
├── payroll_pkg_wrapped.plb
├── install.sql
├── manifest.json
└── release_info.txt
```

---

## Generated install.sql

```sql
PROMPT Installing HR Module

@employee_pkg.pks
@employee_pkg_wrapped.plb

@payroll_pkg.pks
@payroll_pkg_wrapped.plb

COMMIT;
EXIT;
```

---

## Generated manifest.json

```json
{
  "module": "HR",
  "wrapped_packages": [
    "employee_pkg",
    "payroll_pkg"
  ]
}
```

---

## Demo Flow

```text
1. Create Module
        ↓
2. Test Wrapping Locally
        ↓
3. Commit Changes
        ↓
4. Push to GitHub
        ↓
5. Trigger Workflow
        ↓
6. Self-Hosted Runner Executes Wrap Utility
        ↓
7. Artifact Generated
        ↓
8. Download Release Package
```

---

## Security

Source package bodies (`*.pkb`) are never distributed as part of release artifacts.

Only the following files are included:

```text
*.pks
*_wrapped.plb
install.sql
manifest.json
release_info.txt
```

This ensures that proprietary PL/SQL implementation logic remains protected.

---

## Future Enhancements

- Admin-only workflow execution
- Environment approval gates
- Release versioning
- Automatic changelog generation
- Multi-module release packaging
- Automated deployment to Oracle databases
- Email/Teams/Slack notifications

---

## Author

**Faith Omobude**

Date: Thursday, 16th July 2026