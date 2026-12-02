-- Canonical Production Schema for Autonomous Website Redesign Studio
-- Unified across scout-service, capture-service, builder-service, and outreach-service

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS organizations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    place_id VARCHAR(128) UNIQUE,
    canonical_domain VARCHAR(255) UNIQUE NOT NULL,
    business_name VARCHAR(255) NOT NULL,
    phone_e164 VARCHAR(32),
    contact_email VARCHAR(255),
    address TEXT,
    metro_market VARCHAR(128) NOT NULL DEFAULT 'Austin, TX',
    category_vertical VARCHAR(64) NOT NULL DEFAULT 'contractor',
    source_provenance VARCHAR(64) NOT NULL DEFAULT 'apify',
    state VARCHAR(32) NOT NULL DEFAULT 'DISCOVERED'
        CHECK (state IN (
            'DISCOVERED', 'CAPTURE_SOURCE', 'BUILT', 'CAPTURE_PREVIEW',
            'READY_TO_SEND', 'SENT', 'REPLIED', 'FOLLOW_UP_DUE',
            'WON', 'SUPPRESSED', 'FAILED'
        )),
    deal_value_usd INTEGER NOT NULL DEFAULT 2000,
    apify_cost_usd NUMERIC(8, 4) NOT NULL DEFAULT 0.0000,
    last_error TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS audit_findings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    observed_friction_type VARCHAR(64) NOT NULL,
    observed_friction_summary TEXT NOT NULL,
    current_mobile_crop_path TEXT NOT NULL,
    facts_json JSONB NOT NULL DEFAULT '{}'::jsonb,
    captured_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id)
);

CREATE TABLE IF NOT EXISTS concept_artifacts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    template_id VARCHAR(64) NOT NULL,
    spec_json JSONB NOT NULL,
    artifact_hash VARCHAR(64) NOT NULL,
    dist_path TEXT NOT NULL,
    preview_crop_path TEXT,
    comparison_image_path TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id)
);

CREATE TABLE IF NOT EXISTS outreach_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    idempotency_key VARCHAR(128) UNIQUE NOT NULL,
    channel VARCHAR(32) NOT NULL DEFAULT 'email',
    recipient VARCHAR(255) NOT NULL,
    subject_line VARCHAR(255) NOT NULL,
    comparison_cid_path TEXT,
    status VARCHAR(32) NOT NULL DEFAULT 'PENDING_APPROVAL'
        CHECK (status IN ('PENDING_APPROVAL', 'QUEUED', 'SENT', 'REPLIED', 'FAILED', 'SKIPPED')),
    provider_message_id VARCHAR(255),
    reply_category VARCHAR(32) NOT NULL DEFAULT 'NONE'
        CHECK (reply_category IN ('NONE', 'POSITIVE', 'QUESTION', 'NEGATIVE', 'OOO')),
    reply_snippet TEXT,
    follow_up_due_at TIMESTAMPTZ,
    sent_at TIMESTAMPTZ,
    error TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS preview_grants (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    token VARCHAR(512) UNIQUE NOT NULL,
    slug VARCHAR(255) NOT NULL,
    release_path TEXT NOT NULL,
    view_count INTEGER NOT NULL DEFAULT 0,
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL DEFAULT (NOW() + INTERVAL '14 days')
);

-- 4-channel suppression ledger prevents re-contacting rebranded/re-listed businesses
CREATE TABLE IF NOT EXISTS global_suppression (
    channel VARCHAR(32) NOT NULL CHECK (channel IN ('domain', 'email', 'phone_e164', 'place_id')),
    normalized_value VARCHAR(255) NOT NULL,
    reason VARCHAR(128) NOT NULL,
    suppressed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (channel, normalized_value)
);

CREATE TABLE IF NOT EXISTS budget_ledger (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    provider VARCHAR(64) NOT NULL DEFAULT 'apify',
    month_key VARCHAR(7) NOT NULL, -- YYYY-MM
    amount_usd NUMERIC(8, 4) NOT NULL DEFAULT 0.0000,
    places_count INTEGER NOT NULL DEFAULT 0,
    run_id VARCHAR(128),
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_orgs_state ON organizations(state);
CREATE INDEX IF NOT EXISTS idx_orgs_vertical ON organizations(category_vertical);
CREATE INDEX IF NOT EXISTS idx_outreach_status ON outreach_messages(status);
CREATE INDEX IF NOT EXISTS idx_grants_token ON preview_grants(token);
