# procurement-api-v6 — Architecture diagram

Serves staff vendor, contract, invoice, renewal and dashboard workflows. Financial and contract records share a relational model.

```mermaid
flowchart LR
    inputNode["Procurement staff application"] -->|"HTTPS"| serviceNode["procurement-api-v6 on ECS"]
    serviceNode -->|"read and write procurement records"| dep0["PostgreSQL"]
```

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

## References and evidence

- [src/renewals/renewals.controller.ts](../src/renewals/renewals.controller.ts) · [src/dashboard/dashboard.controller.ts](../src/dashboard/dashboard.controller.ts) · [prisma/schema.prisma](../prisma/schema.prisma)
- [Production target selection](https://github.com/topcoder-platform/procurement-api-v6/blob/5496a11a8db6d83d0a2f20bc12516f51e9211d33/deploy/prod.json)
- [Restricted infrastructure evidence](https://github.com/topcoder-platform/v6-services-iac/blob/dee28e8a34b08f5c049c863f49560f96f01b7ae7/services/procurement-api-v6/deploy/prod-baseline.json)
