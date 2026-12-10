# procurement-api-v6 — Known risks and security exceptions

## Operational risk

A machine can successfully update a record and still lack permission to read it back. Check the operation-specific scope before declaring a persistence failure.

## Exception status

Formal acceptance requires the restricted Security exception register. No approval identifier, expiry or residual-risk sign-off for this scenario was established by this source review.

## Accountability

The service owner tracks mitigation and closure evidence. Security maintains any formal acceptance, affected environment and artifact, compensating control, review date and expiry. Confirm current status in that register for the audit period.

## References and evidence

- [src/renewals/renewals.controller.ts](../src/renewals/renewals.controller.ts) · [src/dashboard/dashboard.controller.ts](../src/dashboard/dashboard.controller.ts)
- [README.md](../README.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
