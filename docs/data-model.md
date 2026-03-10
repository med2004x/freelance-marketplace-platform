# Data Model

## Primary Entities

- `jobs`: client job posts with taxonomy, budget, timeline, and hiring constraints.
- `proposals`: freelancer bids with cover letters, pricing, availability, and ranking features.
- `contracts`: accepted proposals turned into executable agreements.
- `milestones`: contract payment and delivery checkpoints.
- `escrow_accounts`: reserved funds per contract and currency.
- `ledger_entries`: immutable financial events for reserve, release, refund, and fee capture.
- `disputes`: case records linked to contracts or milestones.
- `dispute_evidence`: structured files and metadata submitted by participants.
- `reputation_events`: normalized trust events feeding score calculation.
- `reputation_snapshots`: current published reputation score per actor.

## Indexing Strategy

- GIN indexes on proposal feature JSONB for ranking experiments.
- Composite indexes on `(job_id, rank_score DESC)` and `(freelancer_id, created_at DESC)`.
- Partial indexes on unresolved disputes and open milestones.
- Search projections into OpenSearch for marketplace discovery.

## Relationship Notes

Contracts are created from exactly one accepted proposal, but milestones and disputes are modeled as independent child entities to keep trust workflows explicit.
