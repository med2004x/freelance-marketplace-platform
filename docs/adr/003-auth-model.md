# ADR-003: Separate Actor Identities For Clients, Freelancers, And Operations

## Status
Accepted

## Context

Clients, freelancers, finance staff, and dispute operators all need different permissions and audit semantics.

## Decision

Use actor-specific identity realms with shared tenant mapping but separate role and audit policies for marketplace participants and internal operators.

## Consequences

This tightens access control and improves auditability, but adds complexity to support tooling and cross-domain impersonation controls.
