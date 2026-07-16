# Oracle PL/SQL Package Wrapper

Automated Oracle PL/SQL package wrapping and release generation using GitHub Actions and a self-hosted runner.

## Problem Statement

Oracle package bodies contain proprietary business logic that should not be distributed in plain text during software releases.

Manually wrapping package bodies and creating release bundles can be repetitive, error-prone, and difficult to standardize across modules.

## Solution

This project automates the process of:

- Wrapping Oracle package bodies using Oracle's Wrap Utility
- Generating deployment-ready release artifacts
- Producing installation scripts
- Creating release manifests
- Publishing artifacts through GitHub Actions
- Executing builds from a self-hosted runner

## Features

- Oracle package body wrapping
- Module-based release generation
- Dynamic package discovery
- Automatic install.sql generation
- Automatic manifest.json generation
- GitHub Actions integration
- Self-hosted runner support
- Downloadable release artifacts

## Architecture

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

## Project Structure

PLSQL_Packages_Wrapped
│
├── modules
│   ├── HR
│   │   ├── employee_pkg.pks
│   │   ├── employee_pkg.pkb
│   │   ├── payroll_pkg.pks
│   │   └── payroll_pkg.pkb
│   │
│   └── DRIVERS
│       ├── driver_pkg.pks
│       ├── driver_pkg.pkb
│       ├── license_pkg.pks
│       └── license_pkg.pkb
│
├── scripts
│   └── wrap_packages.bat
│
├── release
│
└── .github
    └── workflows
      └── wrap.yml



## How It Works

When a workflow is triggered:

1. Source code is checked out from GitHub.
2. The selected module is scanned for package bodies (*.pkb).
3. Oracle Wrap Utility wraps each package body.
4. Package specifications (*.pks) are copied to the release directory.
5. install.sql is generated automatically.
6. manifest.json is generated automatically.
7. Release artifacts are uploaded to GitHub Actions.

## Self-Hosted Runner

The workflow executes on a self-hosted Windows runner with Oracle installed.

### Why Self-Hosted?

GitHub-hosted runners do not include:

- Oracle Database
- Oracle Client
- wrap.exe

The self-hosted runner provides access to Oracle's Wrap Utility, enabling actual package wrapping during workflow execution.

### Example

```cmd
where wrap
```

Output:

```text
C:\oracle19c\bin\wrap.exe


## Sample Release Artifact

HR
│
├── employee_pkg.pks
├── employee_pkg_wrapped.plb
├── payroll_pkg.pks
├── payroll_pkg_wrapped.plb
├── install.sql
├── manifest.json
└── release_info.txt


## Generated install.sql

```sql
PROMPT Installing HR Module

@employee_pkg.pks
@employee_pkg_wrapped.plb

@payroll_pkg.pks
@payroll_pkg_wrapped.plb

COMMIT;
EXIT;


## Generated manifest.json

```json
{
  "module": "HR",
  "wrapped_packages": [
    "employee_pkg",
    "payroll_pkg"
  ]
}


## Running the Workflow

1. Navigate to the Actions tab.
2. Select the Wrap Module workflow.
3. Click Run Workflow.
4. Choose the module to wrap.
5. Wait for the workflow to complete.
6. Download the generated artifact.


## Author

Faith Omobude
Date: Thursday, 16th July 2026