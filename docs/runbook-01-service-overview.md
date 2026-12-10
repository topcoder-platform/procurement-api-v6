# procurement-api-v6 — Service overview

Serves staff vendor, contract, invoice, renewal and dashboard workflows. Financial and contract records share a relational model.

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

Reviewed against [`develop@d9eca0f6`](https://github.com/topcoder-platform/procurement-api-v6/tree/d9eca0f63c760d752399b5697765e465d440a873) and [`master@5496a11a`](https://github.com/topcoder-platform/procurement-api-v6/tree/5496a11a8db6d83d0a2f20bc12516f51e9211d33) on 10 December 2026. The release job identifies the artifact deployed for a particular run.

## Runbook

- [Architecture diagram](runbook-02-architecture.md)
- [Service flow](runbook-03-service-flow.md)
- [Data flow and classification](runbook-04-data-classification.md)
- [API and Swagger reference](runbook-05-api-reference.md)
- [Authentication and authorization](runbook-06-authentication-authorization.md)
- [Secrets and certificate management](runbook-07-secrets-certificates.md)
- [Logging and monitoring](runbook-08-logging-monitoring.md)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
- [Deployment and rollback](runbook-10-deployment-rollback.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
- [Known risks and security exceptions](runbook-13-risks-exceptions.md)

## References and evidence

- [README.md](../README.md) · [.nvmrc](../.nvmrc)
- [Production workflow](https://github.com/topcoder-platform/procurement-api-v6/blob/5496a11a8db6d83d0a2f20bc12516f51e9211d33/.circleci/config.yml) · [Production target selection](https://github.com/topcoder-platform/procurement-api-v6/blob/5496a11a8db6d83d0a2f20bc12516f51e9211d33/deploy/prod.json) · [Production deployment job](https://app.circleci.com/workflow/bf245bb3-8837-46d5-8e5b-b5cb52572228/job/6f5f5b4a-19a6-4b14-81c3-c6c3bac790c1) · [Merged production PR](https://github.com/topcoder-platform/procurement-api-v6/pull/30)
