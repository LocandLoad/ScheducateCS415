
# Scheducate Risk Register

This document identifies potential risks to the Scheducate application,
its deployment, and its ongoing maintenance.

## Risk Assessment

Risks are evaluated based on likelihood and impact.

- Likelihood: Low, Medium, High
- Impact: Low, Medium, High

| Risk | Likelihood | Impact | Mitigation | Contingency |
|---|---|---|---|---|
| Unauthorized access to user schedules or groups | Medium | High | Enforce authentication and authorization on protected controllers. Verify that users can only access their own schedules and permitted groups. | Investigate the affected accounts, correct authorization flaws, and deploy a fix. |
| Database credentials are exposed | Medium | High | Store production credentials in Azure configuration or GitHub Secrets. Never commit credentials to the repository. | Rotate exposed credentials and review repository history and deployment settings. |
| Application deployment fails | Medium | Medium | Run automated builds and tests before deployment. | Revert to the previous working deployment or deploy a corrected build. |
| Database migration causes data loss or downtime | Low | High | Review migrations before deployment and maintain database backups. | Restore from backup and correct the migration. |
| Bugs are introduced by future changes | Medium | Medium | Require pull requests and automated CI tests before merging into main. | Revert the change or submit a corrective pull request. |
| Dependencies contain security vulnerabilities | Medium | Medium | Periodically review and update NuGet dependencies. | Update affected packages and redeploy after testing. |
| Insufficient automated test coverage | Medium | Medium | Monitor coverage reports and add tests for important application behavior. | Prioritize tests for uncovered security-sensitive and business-critical functionality. |

## Risk Review

The team should review this register whenever significant application
changes are made and before major releases.