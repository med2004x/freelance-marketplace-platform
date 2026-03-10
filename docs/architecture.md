# Architecture

## Core Domains

- `Marketplace API`: job creation, job discovery, freelancer profiles, and proposal submission.
- `Ranking Service`: proposal scoring, spam suppression, and job-to-freelancer matching features.
- `Contract Service`: milestone scheduling, acceptance state, delivery state, and completion transitions.
- `Escrow and Ledger`: fund reservation, release, refund, and immutable financial events.
- `Dispute Service`: case handling, evidence intake, mediation workflow, and final resolution.
- `Reputation Service`: trust event processing and score publication.
- `Messaging Service`: conversation threads, notification fan-out, and presence.

## Storage Layout

- PostgreSQL for jobs, proposals, contracts, disputes, and ledger state.
- OpenSearch for job discovery and proposal search.
- Kafka for asynchronous domain events.
- Redis for realtime session fan-out and short-lived rate-limit windows.

## Ownership Boundaries

Financial operations never execute in the same transactional boundary as ranking or search. Reputation consumes domain events but does not authoritatively mutate contract or dispute state.
