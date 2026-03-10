# ADR-001: PostgreSQL For Contracts, Escrow, And Disputes

## Status
Accepted

## Context

The marketplace needs transactional guarantees for contract state, milestone funding, dispute freezes, and financial audit history.

## Decision

Use PostgreSQL as the primary operational store for trust-sensitive and financial domains.

## Consequences

This gives strong consistency and rich relational modeling, but high-volume search must move to a separate index instead of overloading the primary database.
