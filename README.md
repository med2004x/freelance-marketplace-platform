# Freelance Marketplace Platform

Freelance Marketplace Platform is a case study for a two-sided marketplace that manages job posting, proposal ranking, contract lifecycle, escrow-backed payments, disputes, and reputation scoring. The architecture is designed to keep trust-sensitive flows isolated while still allowing high-volume marketplace search and messaging.

## Problem Statement

Two-sided marketplaces fail when trust systems are bolted on after growth. Proposal spam, payment disputes, and reputation gaming all surface at the same time, and a monolithic job board cannot handle those concerns cleanly. This platform solves that by isolating matching, contract execution, escrow, dispute resolution, and reputation into explicit domains with auditable boundaries.

## Architecture

See [`docs/diagrams/system-overview.mmd`](docs/diagrams/system-overview.mmd).

## Documentation Index

- [`docs/architecture.md`](docs/architecture.md)
- [`docs/system-design.md`](docs/system-design.md)
- [`docs/data-model.md`](docs/data-model.md)
- [`docs/scaling.md`](docs/scaling.md)
- [`docs/operations.md`](docs/operations.md)
- [`docs/security.md`](docs/security.md)
- Diagram pack in [`docs/diagrams/`](docs/diagrams/)

## Key Design Decisions

- Proposal ranking is separated from contract execution so search latency does not inherit payment or escrow dependencies.
- Escrow and ledger writes are kept in a dedicated financial boundary with strong audit history.
- Dispute workflows are modeled as stateful cases rather than annotations on contracts, making SLAs and evidence handling explicit.
- Reputation scores are event-derived and time-decayed, which helps resist long-lived score inflation.
- Messaging and notifications are asynchronous to keep the primary transaction paths predictable under burst load.

## Tech Stack

- Public APIs: Go `1.25` and Python `3.12` services behind an API gateway
- Transactional storage: PostgreSQL `16`
- Search and ranking index: OpenSearch `2.x`
- Queue and workflow orchestration: Kafka `3.7`
- Realtime messaging: WebSocket gateway with Redis `7` fan-out
- Ledger and escrow event archive: immutable object storage

## How It Works

Clients post jobs through a marketplace API, which stores structured requirements and publishes events for indexing. Search and ranking services score proposals based on fit, price, response history, and freelancer trust signals. Once a proposal is accepted, a contract service opens milestones and calls into an escrow domain that reserves and releases funds. A dispute service can freeze milestone release, collect evidence, and hand a decision back to the ledger boundary. Reputation updates are derived from completed contracts, dispute outcomes, and delivery quality events.

## Scalability Model

Read-heavy marketplace search scales horizontally through OpenSearch and cached read models. Stateful financial and dispute boundaries scale more conservatively and prioritize consistency over throughput. The likely bottleneck is ranking and messaging fan-out during peak bidding windows, not contract writes.

## Running Locally

This repository is documentation-only and describes a production-grade marketplace architecture rather than a runnable implementation.

## Configuration

Primary configuration domains described in the docs:

- Ranking feature weights and anti-spam thresholds
- Escrow provider credentials and reserve policies
- Dispute SLA timers and evidence retention
- Reputation decay windows and trust event weighting

## API Reference or CLI Usage

Representative platform surfaces:

- `POST /jobs`
- `POST /jobs/{job_id}/proposals`
- `POST /contracts/{contract_id}/milestones/{milestone_id}/fund`
- `POST /disputes`

## Tests

No executable tests ship with this case study. Validation is architectural consistency across the docs, diagrams, ADRs, and SQL schema.

## License

MIT
