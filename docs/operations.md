# Operations

## SLO Targets

- Job search latency: p95 under 300 ms
- Proposal submission acceptance: p95 under 500 ms
- Milestone funding confirmation: p95 under 2 seconds
- Dispute case acknowledgement: under 15 minutes for premium accounts

## Operational Controls

- Proposal spam controls combine per-account rate limiting and ranking suppression.
- Escrow ledger writes are reconciled daily against payment processor settlement files.
- Dispute queues are priority-ranked by amount at risk, SLA breach risk, and account tier.
- Realtime messaging fan-out is isolated from contract and escrow domains.

## Runbooks

### Escrow Capture Mismatch

Freeze the affected milestone release path, reconcile ledger entries against provider capture logs, and backfill missing financial events before reopening settlement.

### Proposal Spam Wave

Raise anti-abuse thresholds, temporarily lower visibility of low-trust freelancers, and invalidate ranking features sourced from the compromised vector.

### Dispute Backlog Growth

Reprioritize queues by contract value and SLA breach risk, autoscale evidence-processing workers, and shift case-review staffing before widening alert thresholds.
