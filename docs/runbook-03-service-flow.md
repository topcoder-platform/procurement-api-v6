# procurement-api-v6 — Service flow

## Processing sequence

1. Validate the caller against the method's access metadata and validate the request DTO. Persist the vendor, contract, invoice or renewal change.
2. A renewal stage transition changes the pipeline used by dashboard reads. Compare the underlying contract and renewal records when a dashboard disagrees with a recent update.

## Failure at the boundary

A machine can successfully update a record and still lack permission to read it back. Check the operation-specific scope before declaring a persistence failure.

Check vendor, contract, invoice and renewal relationships when validating dashboard totals. Record a redacted reference and operation without the underlying commercial terms.

## References and evidence

- [src/renewals/renewals.controller.ts](../src/renewals/renewals.controller.ts) · [src/dashboard/dashboard.controller.ts](../src/dashboard/dashboard.controller.ts) · [prisma/schema.prisma](../prisma/schema.prisma)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
