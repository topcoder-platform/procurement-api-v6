# procurement-api-v6 — Deployment and rollback

## Production promotion

1. Review the code and configuration promoted to master. Record the currently healthy task revision and image digest before promotion. Release approval in CircleCI occurs at approve-prod before deploy-prod.
2. The production workflow builds the candidate and the deployment identity uses repository-bound OIDC. The deployer evaluates the candidate image and promotes the approved digest to ECS.
3. Follow service events to steady state. Compare the running image digest with the approved candidate, verify the task probe and exercise a representative read or worker outcome.

## Rollback decision and verification

If the rollout fails, inspect ECS deployment events and circuit-breaker status. Confirm which revision is actually serving. If operator action is required, the release owner can restore the last healthy compatible task revision through the approved ECS release process. Recheck task health, digest and the affected business operation.

A task rollback changes executable code. Evaluate schema compatibility, secret versions and external side effects before rolling back a release that has already processed writes or events.

## References and evidence

- [Production workflow](https://github.com/topcoder-platform/procurement-api-v6/blob/5496a11a8db6d83d0a2f20bc12516f51e9211d33/.circleci/config.yml) · [Production target selection](https://github.com/topcoder-platform/procurement-api-v6/blob/5496a11a8db6d83d0a2f20bc12516f51e9211d33/deploy/prod.json) · [Production deployment job](https://app.circleci.com/workflow/bf245bb3-8837-46d5-8e5b-b5cb52572228/job/6f5f5b4a-19a6-4b14-81c3-c6c3bac790c1) · [Merged production PR](https://github.com/topcoder-platform/procurement-api-v6/pull/30)
- [deploy/release.py](../deploy/release.py) · [deploy/MIGRATION.md](../deploy/MIGRATION.md)
- [Production task probe](https://github.com/topcoder-platform/procurement-api-v6/blob/5496a11a8db6d83d0a2f20bc12516f51e9211d33/deploy/prod-healthcheck.json)
