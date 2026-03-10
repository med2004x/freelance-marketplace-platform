CREATE TABLE jobs (
    job_id UUID PRIMARY KEY,
    client_id UUID NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    budget_min NUMERIC(12,2),
    budget_max NUMERIC(12,2),
    skill_tags TEXT[] NOT NULL,
    timezone_overlap_required BOOLEAN NOT NULL DEFAULT FALSE,
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE proposals (
    proposal_id UUID PRIMARY KEY,
    job_id UUID NOT NULL REFERENCES jobs(job_id),
    freelancer_id UUID NOT NULL,
    proposed_amount NUMERIC(12,2) NOT NULL,
    availability_days INTEGER NOT NULL,
    cover_letter TEXT NOT NULL,
    ranking_features JSONB NOT NULL,
    rank_score NUMERIC(8,4),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX proposals_job_rank_idx
    ON proposals (job_id, rank_score DESC NULLS LAST, created_at DESC);

CREATE TABLE contracts (
    contract_id UUID PRIMARY KEY,
    proposal_id UUID NOT NULL UNIQUE REFERENCES proposals(proposal_id),
    client_id UUID NOT NULL,
    freelancer_id UUID NOT NULL,
    status TEXT NOT NULL,
    accepted_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ
);

CREATE TABLE milestones (
    milestone_id UUID PRIMARY KEY,
    contract_id UUID NOT NULL REFERENCES contracts(contract_id),
    title TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    due_at TIMESTAMPTZ,
    delivery_status TEXT NOT NULL,
    funding_status TEXT NOT NULL
);

CREATE TABLE escrow_accounts (
    escrow_account_id UUID PRIMARY KEY,
    contract_id UUID NOT NULL UNIQUE REFERENCES contracts(contract_id),
    currency_code TEXT NOT NULL,
    reserved_balance NUMERIC(12,2) NOT NULL DEFAULT 0,
    released_balance NUMERIC(12,2) NOT NULL DEFAULT 0,
    refunded_balance NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE ledger_entries (
    ledger_entry_id UUID PRIMARY KEY,
    escrow_account_id UUID NOT NULL REFERENCES escrow_accounts(escrow_account_id),
    milestone_id UUID REFERENCES milestones(milestone_id),
    entry_type TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE disputes (
    dispute_id UUID PRIMARY KEY,
    contract_id UUID NOT NULL REFERENCES contracts(contract_id),
    milestone_id UUID REFERENCES milestones(milestone_id),
    opened_by UUID NOT NULL,
    reason_code TEXT NOT NULL,
    status TEXT NOT NULL,
    opened_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    resolved_at TIMESTAMPTZ
);

CREATE INDEX disputes_open_idx
    ON disputes (status, opened_at)
    WHERE status IN ('open', 'under_review');

CREATE TABLE dispute_evidence (
    evidence_id UUID PRIMARY KEY,
    dispute_id UUID NOT NULL REFERENCES disputes(dispute_id),
    actor_id UUID NOT NULL,
    evidence_type TEXT NOT NULL,
    storage_uri TEXT NOT NULL,
    submitted_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE reputation_events (
    reputation_event_id UUID PRIMARY KEY,
    actor_id UUID NOT NULL,
    contract_id UUID REFERENCES contracts(contract_id),
    dispute_id UUID REFERENCES disputes(dispute_id),
    event_type TEXT NOT NULL,
    weight NUMERIC(8,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE reputation_snapshots (
    actor_id UUID PRIMARY KEY,
    numeric_score NUMERIC(8,4) NOT NULL,
    percentile_rank NUMERIC(5,2) NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
