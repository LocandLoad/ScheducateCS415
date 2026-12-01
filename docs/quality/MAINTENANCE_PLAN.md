
# Scheducate Maintenance Plan

## 1. Overview

Scheducate is an ASP.NET Core MVC application that allows users to
manage schedules and coordinate availability through groups.

This document describes the recommended procedures for maintaining
the application after its initial development.

## 2. Application Maintenance

### Dependency Updates
- Periodically check NuGet packages for available updates and security vulnerabilities.
- Test dependency updates before merging them into the main branch.
- Avoid upgrading major framework versions without verifying compatibility.

### Database Maintenance
- Maintain regular backups of the production database.
- Review Entity Framework Core migrations before applying them.
- Test migrations in a development environment before production deployment.
- Verify that application functionality works after database changes.

### Security Maintenance
- Keep production credentials outside the source repository.
- Review authentication and authorization when adding new controllers or features.
- Validate user input and protect state-changing requests against CSRF attacks.
- Review dependency vulnerabilities and apply security updates.

## 3. Testing and Code Quality

- Run the automated test suite before merging changes.
- Require GitHub Actions CI checks to pass before merging pull requests.
- Review test coverage reports to identify important untested code.
- Add regression tests when fixing bugs.
- Run formatting checks before merging changes.

## 4. Deployment Maintenance

- Deploy changes through the configured GitHub Actions deployment workflow.
- Verify that the application starts successfully after deployment.
- Test important functionality after each production release.
- Investigate failed deployments and restore the previous working version when necessary.

Production URL:
https://scheducate-web-grcccgawb5bzgnae.chilecentral-01.azurewebsites.net/

## 5. Recommended Maintenance Schedule

| Frequency | Maintenance Activity |
|---|---|
| Every pull request | Run automated tests, build, and formatting checks |
| Every deployment | Verify application availability and core functionality |
| Monthly | Review dependencies and security vulnerabilities |
| Monthly | Review application errors and database health |
| Before major releases | Review database migrations, backups, and risk register |
| As needed | Fix reported bugs and add regression tests |

## 6. Support and Future Development

Future developers should:
- Review the README before modifying the application.
- Use feature branches and pull requests for changes.
- Follow the existing project architecture and coding conventions.
- Add tests for new functionality.
- Update documentation when application behavior or setup procedures change.
- Avoid committing credentials, database files, or other sensitive information.

## 7. Known Limitations

The project should be periodically reviewed for incomplete functionality,
insufficient test coverage, and deployment or database configuration issues.

Future maintainers should verify that the production environment,
database configuration, and automated deployment workflow remain operational.

The live public deployment has a quota for memory and cpu usage which will shut off the deployed app for a set ammount of time if they are exceeded.

The current live deployment will be shut off on 1/1/2027 as it is only being used for CS415 project requirements