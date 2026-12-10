# procurement-api-v6 — Data flow and classification

## Personally identifiable information (PII)

**Vendor contacts.** Vendor records have `contactName`, `contactEmail`, `contactPhone` and `address` fields. A named contact’s work details and an address that identifies an individual are PII. Restrict these fields in vendor exports and contract or invoice reports joined to the vendor. [schema.prisma](../prisma/schema.prisma) · [vendors.controller.ts](../src/vendors/vendors.controller.ts)

**Free text.** Contract and invoice descriptions can contain identifying information entered by staff. Use a contract or invoice reference when investigating a discrepancy and redact contact details from examples. [schema.prisma](../prisma/schema.prisma)

## Data in motion

Validate the caller against the method's access metadata and validate the request DTO. Persist the vendor, contract, invoice or renewal change. A renewal stage transition changes the pipeline used by dashboard reads. Compare the underlying contract and renewal records when a dashboard disagrees with a recent update.

| Boundary | Data or operation | Handling |
| --- | --- | --- |
| Business data | Vendor contacts, contract amounts, invoice details and renewal terms | Confidential commercial and financial records. |
| Procurement PostgreSQL | Vendor, contract, invoice and renewal records | Restrict raw financial and contact data to the procurement workflow. |
| Staff dashboard | Aggregated values, renewal stages and invoice information | Aggregating amounts does not make commercial data public. |
| Diagnostic record | Time, operation, status and redacted correlation reference | Internal operational data. Restrict access to any identifier that can be joined back to a person. |
| Authentication boundary | Credentials, tokens and signed capabilities used by this workload | Restricted. Keep values out of URLs shared for support, exports and scan evidence. |

## Persistence and disclosure

Human callers require procurement-user or procurement-admin. Machine callers require procurement:read or procurement:write as declared on the handler. Write scope does not grant read scope.

Use the classifications above as engineering handling guidance. The data owner supplies the applicable retention period and deletion schedule for each production store and export.

## References and evidence

- [prisma/schema.prisma](../prisma/schema.prisma) · [src/renewals/renewals.controller.ts](../src/renewals/renewals.controller.ts) · [src/dashboard/dashboard.controller.ts](../src/dashboard/dashboard.controller.ts)
- [Architecture diagram](runbook-02-architecture.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
