# System Design

## Matching Flow

Jobs are indexed into OpenSearch with structured attributes such as budget, skill taxonomy, timezone overlap, and contract type. Proposal ranking uses both static features and dynamic features like response latency and prior milestone completion rate.

## Escrow Flow

Milestones are funded before work starts. Escrow release requires both delivery state and acceptance state, unless a dispute freezes the milestone. The ledger keeps append-only financial events to support reconciliation and audit.

## Dispute Flow

Disputes are case entities with their own SLA timers, evidence records, and resolution events. This keeps trust operations observable and prevents implicit side effects from ad hoc contract flags.

## Reputation Model

Reputation is event-sourced from contract completions, client feedback, refund ratios, late delivery penalties, and dispute outcomes. Scores decay over time to prevent stale marketplace dominance.

## Alternatives Considered

- A single relational schema for all marketplace concerns was rejected because trust-sensitive domains need tighter access controls.
- Fully synchronous ranking at proposal submission time was rejected because it couples bidder latency to all feature sources.
