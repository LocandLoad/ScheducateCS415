
# Scheducate Project Metrics

## 1. Overview

This document tracks the quality and delivery metrics of
the Scheducate application throughout the project.

Metrics are collected using automated testing, code
formatting checks, and GitHub Actions deployment history.

## 2. Test Coverage

Coverage is collected using Coverlet and ReportGenerator.

| Measurement | Initial | Final |
|---|---:|---:|
| Line coverage | 6.2% | 31.1% |
| Branch coverage | 31% | 17.9% |
| Lines covered | 258 | 153 |
| Lines not covered | 3841 | 338 |

## 3. Code Quality

Code quality is monitored through automated formatting
and compilation checks.

| Indicator | Result |
|---|---|
| Formatting violations | 0 |
| Compiler warnings | 0 |
| CI build status | operational |
| Automated test status | operational |

Formatting is checked using `dotnet format`.
Build and test failures prevent pull requests from
passing the required CI status check.

## 4. Deployment Frequency

Deployment frequency measures how frequently new
application versions are successfully deployed.

| Measurement | Value |
|---|---|
| Observation period | 8 |
| Successful deployments | 4 |
| Deployment frequency | .5 |

Formula:

Deployment frequency =
Successful deployments / Weeks observed

Deployment data is collected from GitHub Actions
and GitHub deployment history.

## 5. Tools Used

- Coverlet: Collects code coverage data.
- ReportGenerator: Generates readable coverage reports.
- dotnet format: Checks code formatting.
- GitHub Actions: Automates testing, builds, and reporting.
- Azure App Service: Hosts the deployed application.

## 6. Summary

These metrics provide an overview of Scheducate's
testing coverage, code quality, and delivery practices.

Coverage measurements help identify untested code,
formatting and compilation checks enforce consistency,
and deployment frequency demonstrates the project's
ability to deliver changes to production.