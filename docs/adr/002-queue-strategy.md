# ADR-002: Kafka For Marketplace Event Propagation

## Status
Accepted

## Context

Ranking, notifications, reputation, and analytics all need domain events from jobs, proposals, contracts, and disputes without sharing one synchronous transaction path.

## Decision

Use Kafka as the cross-domain event bus for marketplace lifecycle events.

## Consequences

This improves decoupling and replayability, but requires explicit event versioning and backfill discipline across consumers.
