# procurement-api-v6 — Authentication and authorization

## Trust decision

Human callers require procurement-user or procurement-admin. Machine callers require procurement:read or procurement:write as declared on the handler. Write scope does not grant read scope.

## Verification

For an authorized test identity, compare the requested operation, caller class and target resource with the policy in the linked implementation. Verify an allowed case and the corresponding denial in a controlled environment. Retain the policy revision and outcome. Omit credentials, raw claims and personal identifiers from audit evidence.

## References and evidence

- [src/auth/guards/procurement-access.guard.ts](../src/auth/guards/procurement-access.guard.ts) · [src/auth/guards/procurement-access.guard.spec.ts](../src/auth/guards/procurement-access.guard.spec.ts)
- [src/auth/guards/procurement-access.guard.spec.ts](../src/auth/guards/procurement-access.guard.spec.ts)
- [Data flow and classification](runbook-04-data-classification.md)
