# Scaling

## Traffic Model

- 500,000 active jobs
- 3 to 8 million proposal submissions per month
- 100,000 concurrent realtime messaging connections during peak hours
- 1 million ledger events per month

## Horizontal Strategy

- Split read-heavy search and ranking from write-heavy contract and escrow domains.
- Partition messaging and notification streams by conversation shard.
- Scale dispute workers independently because case complexity is human-latency dominated.

## Vertical Strategy

- Escrow and ledger databases scale vertically first to preserve transactional integrity.
- OpenSearch clusters scale horizontally for browse and search traffic.

## Known Limits

- Proposal spam surges can create ranking backlog if anti-abuse heuristics are too slow.
- Dispute volume drives human operations cost faster than infrastructure cost.
- Ledger reconciliation becomes a batch pressure point if payout providers delay callbacks.
