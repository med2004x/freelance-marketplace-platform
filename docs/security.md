# Security

## Access Model

- Clients and freelancers authenticate through participant identities with scoped actions.
- Finance and dispute operators use elevated internal roles with explicit audit events.
- Support impersonation requires approval workflow and session watermarking.

## Data Protection

- Financial event archives and evidence objects are encrypted at rest.
- Private messages are stored with retention policy separated from financial records.
- Sensitive dispute evidence is accessible only to the assigned case team and audit tooling.

## Control Points

- Escrow actions require dual-control approval for manual release or refund overrides.
- Reputation update consumers reject unsigned or schema-invalid domain events.
- Moderator and operator actions emit immutable audit logs for downstream review.
