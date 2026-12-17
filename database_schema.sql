-- Bangladesh Bank Cybersecurity Compliance Platform
-- Database Schema (PostgreSQL 15+)
-- Version: 1.0
-- Generated: 2026-12-17

-- ============================================================================
-- EXTENSIONS
-- ============================================================================
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "btree_gin";
CREATE EXTENSION IF NOT EXISTS "citext";

-- ============================================================================
-- ENUMS & TYPES
-- ============================================================================

-- Framework & Assessment Types
CREATE TYPE framework_code AS ENUM ('CSF_2026', 'ICT_V4', 'NIST_CSF', 'ISO_27001', 'PCI_DSS');
CREATE TYPE assessment_type AS ENUM ('SELF_ASSESSMENT', 'THIRD_PARTY', 'REGULATORY', 'INTERNAL_AUDIT', 'CONTINUOUS');
CREATE TYPE assessment_status AS ENUM ('DRAFT', 'IN_PROGRESS', 'UNDER_REVIEW', 'APPROVED', 'PUBLISHED', 'ARCHIVED');
CREATE TYPE maturity_tier AS ENUM ('TIER_1_PARTIAL', 'TIER_2_RISK_INFORMED', 'TIER_3_REPEATABLE', 'TIER_4_ADAPTIVE');
CREATE TYPE gap_severity AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW', 'INFORMATIONAL');
CREATE TYPE gap_status AS ENUM ('OPEN', 'IN_PROGRESS', 'PENDING_VERIFICATION', 'CLOSED', 'ACCEPTED_RISK', 'DISPENSATION_REQUESTED', 'DISPENSATION_APPROVED', 'DISPENSATION_REJECTED');

-- Asset Types
CREATE TYPE asset_type AS ENUM ('HARDWARE', 'SOFTWARE', 'DATA', 'FACILITY', 'PERSONNEL', 'SERVICE', 'NETWORK', 'CLOUD_RESOURCE');
CREATE TYPE asset_classification AS ENUM ('PUBLIC', 'INTERNAL', 'CONFIDENTIAL', 'RESTRICTED', 'TOP_SECRET');
CREATE TYPE asset_criticality AS ENUM ('MISSION_CRITICAL', 'HIGH', 'MEDIUM', 'LOW', 'NON_ESSENTIAL');
CREATE TYPE asset_status AS ENUM ('PLANNED', 'PROCURED', 'DEPLOYED', 'ACTIVE', 'MAINTENANCE', 'DECOMMISSIONED', 'DISPOSED');
CREATE TYPE license_type AS ENUM ('PERPETUAL', 'SUBSCRIPTION', 'OEM', 'VOLUME', 'CLOUD', 'OPEN_SOURCE', 'TRIAL');
CREATE TYPE dependency_type AS ENUM ('DEPENDS_ON', 'HOSTS', 'CONNECTS_TO', 'CONTAINS', 'BACKS_UP', 'REPLICATES_TO', 'MONITORS');

-- Risk Types
CREATE TYPE risk_category AS ENUM ('STRATEGIC', 'OPERATIONAL', 'COMPLIANCE', 'FINANCIAL', 'REPUTATIONAL', 'TECHNOLOGICAL', 'THIRD_PARTY');
CREATE TYPE risk_status AS ENUM ('IDENTIFIED', 'ASSESSED', 'TREATMENT_PLANNED', 'TREATMENT_IN_PROGRESS', 'MONITORING', 'CLOSED', 'ACCEPTED');
CREATE TYPE treatment_strategy AS ENUM ('AVOID', 'MITIGATE', 'TRANSFER', 'ACCEPT');
CREATE TYPE risk_rating AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW', 'NEGLIGIBLE');
CREATE TYPE kri_status AS ENUM ('GREEN', 'YELLOW', 'RED', 'UNKNOWN');

-- Incident Types
CREATE TYPE incident_severity AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW');
CREATE TYPE incident_status AS ENUM ('NEW', 'TRIAGED', 'INVESTIGATING', 'CONTAINED', 'ERADICATED', 'RECOVERING', 'RESOLVED', 'CLOSED', 'FALSE_POSITIVE');
CREATE TYPE incident_source AS ENUM ('SIEM_ALERT', 'EMAIL', 'PHONE', 'PORTAL', 'USER_REPORT', 'VENDOR', 'THREAT_INTEL', 'INTERNAL_AUDIT', 'REGULATORY', 'MEDIA');
CREATE TYPE timeline_event_type AS ENUM ('DETECTED', 'TRIAGED', 'ASSIGNED', 'CONTAINMENT_STARTED', 'CONTAINED', 'ERADICATION_STARTED', 'ERADICATED', 'RECOVERY_STARTED', 'RECOVERED', 'COMMUNICATION_SENT', 'EVIDENCE_COLLECTED', 'ESCALATED', 'DEESCALATED', 'NOTE', 'PIR_SCHEDULED', 'PIR_COMPLETED', 'CLOSED');
CREATE TYPE communication_channel AS ENUM ('EMAIL', 'SMS', 'PHONE', 'PORTAL', 'TEAMS', 'SLACK', 'FAX', 'COURIER', 'IN_PERSON');
CREATE TYPE communication_recipient_type AS ENUM ('CIML', 'CIMC', 'CIRTL', 'IRTM', 'BOARD', 'MANAGEMENT', 'STAFF', 'CUSTOMER', 'REGULATOR', 'LAW_ENFORCEMENT', 'MEDIA', 'VENDOR', 'PARTNER');

-- Vendor Types
CREATE TYPE vendor_tier AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW');
CREATE TYPE vendor_status AS ENUM ('PROSPECT', 'ONBOARDING', 'ACTIVE', 'SUSPENDED', 'OFFBOARDING', 'TERMINATED', 'ARCHIVED');
CREATE TYPE assessment_status_vendor AS ENUM ('NOT_STARTED', 'SENT', 'IN_PROGRESS', 'SUBMITTED', 'UNDER_REVIEW', 'APPROVED', 'REJECTED', 'EXPIRED');
CREATE TYPE sla_status AS ENUM ('MET', 'AT_RISK', 'BREACHED', 'NOT_MEASURED');

-- Compliance Types
CREATE TYPE compliance_status AS ENUM ('COMPLIANT', 'PARTIAL', 'NON_COMPLIANT', 'NOT_APPLICABLE', 'NOT_ASSESSED');
CREATE TYPE non_compliance_severity AS ENUM ('CRITICAL', 'MAJOR', 'MINOR', 'OBSERVATION');
CREATE TYPE audit_type AS ENUM ('INTERNAL', 'EXTERNAL', 'REGULATORY', 'CERTIFICATION', 'VENDOR', 'SPECIAL');
CREATE TYPE audit_status AS ENUM ('PLANNED', 'IN_PROGRESS', 'FIELDWORK_COMPLETE', 'REPORT_DRAFT', 'REPORT_FINAL', 'CLOSED');
CREATE TYPE finding_severity AS ENUM ('CRITICAL', 'HIGH', 'MEDIUM', 'LOW', 'BEST_PRACTICE');

-- Workflow Types
CREATE TYPE workflow_status AS ENUM ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'REJECTED', 'CANCELLED', 'ESCALATED');
CREATE TYPE task_status AS ENUM ('PENDING', 'ASSIGNED', 'IN_PROGRESS', 'COMPLETED', 'OVERDUE', 'CANCELLED', 'DELEGATED');
CREATE TYPE notification_priority AS ENUM ('LOW', 'NORMAL', 'HIGH', 'URGENT', 'CRITICAL');
CREATE TYPE document_type AS ENUM ('POLICY', 'PROCEDURE', 'STANDARD', 'GUIDELINE', 'EVIDENCE', 'REPORT', 'CERTIFICATE', 'CONTRACT', 'AGREEMENT', 'ATTTESTATION');
CREATE TYPE document_status AS ENUM ('DRAFT', 'UNDER_REVIEW', 'APPROVED', 'PUBLISHED', 'SUPERSEDED', 'ARCHIVED', 'EXPIRED');
CREATE TYPE training_status AS ENUM ('NOT_STARTED', 'IN_PROGRESS', 'COMPLETED', 'EXPIRED', 'OVERDUE', 'WAIVED');

-- User & RBAC Types
CREATE TYPE user_status AS ENUM ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'TERMINATED', 'PENDING_VERIFICATION');
CREATE TYPE line_of_defense AS ENUM ('FIRST', 'SECOND', 'THIRD');
CREATE TYPE entity_type AS ENUM ('BANK', 'NBFI', 'MFSP', 'PSP', 'PSO', 'WLAMA', 'HOLDING_COMPANY', 'SUBSIDIARY', 'BRANCH', 'REGULATOR');

-- ============================================================================
-- CORE TABLES: ENTITIES & USERS
-- ============================================================================

CREATE TABLE entities (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    parent_id UUID REFERENCES entities(id),
    entity_code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    short_name VARCHAR(100),
    type entity_type NOT NULL,
    regulator VARCHAR(100) DEFAULT 'Bangladesh Bank',
    license_number VARCHAR(100),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100) DEFAULT 'Bangladesh',
    timezone VARCHAR(50) DEFAULT 'Asia/Dhaka',
    logo_url VARCHAR(500),
    settings JSONB DEFAULT '{}',
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID
);

CREATE INDEX idx_entities_parent ON entities(parent_id);
CREATE INDEX idx_entities_type ON entities(type);
CREATE INDEX idx_entities_active ON entities(is_active);

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    employee_id VARCHAR(50) UNIQUE,
    email CITEXT UNIQUE NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    department VARCHAR(100),
    designation VARCHAR(100),
    manager_id UUID REFERENCES users(id),
    status user_status DEFAULT 'ACTIVE',
    mfa_enabled BOOLEAN DEFAULT false,
    mfa_secret VARCHAR(255),
    last_login_at TIMESTAMPTZ,
    failed_login_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMPTZ,
    password_hash VARCHAR(255),
    password_changed_at TIMESTAMPTZ,
    force_password_change BOOLEAN DEFAULT false,
    preferences JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID
);

CREATE INDEX idx_users_entity ON users(entity_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_status ON users(status);
CREATE INDEX idx_users_manager ON users(manager_id);

CREATE TABLE roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    line_of_defense line_of_defense,
    is_system BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE permissions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    resource VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    scope VARCHAR(50) DEFAULT 'ENTITY',
    description TEXT,
    UNIQUE(resource, action, scope)
);

CREATE TABLE role_permissions (
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id UUID NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE user_roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    entity_id UUID NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
    granted_by UUID REFERENCES users(id),
    granted_at TIMESTAMPTZ DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    is_active BOOLEAN DEFAULT true,
    UNIQUE(user_id, role_id, entity_id)
);

CREATE INDEX idx_user_roles_user ON user_roles(user_id);
CREATE INDEX idx_user_roles_entity ON user_roles(entity_id);
CREATE INDEX idx_user_roles_active ON user_roles(is_active);

-- ============================================================================
-- FRAMEWORK STRUCTURE TABLES
-- ============================================================================

CREATE TABLE frameworks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    code framework_code NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    version VARCHAR(50) NOT NULL,
    regulator VARCHAR(100),
    effective_date DATE,
    expiry_date DATE,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE functions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    framework_id UUID NOT NULL REFERENCES frameworks(id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    UNIQUE(framework_id, code)
);

CREATE INDEX idx_functions_framework ON functions(framework_id);

CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    function_id UUID NOT NULL REFERENCES functions(id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    UNIQUE(function_id, code)
);

CREATE INDEX idx_categories_function ON categories(function_id);

CREATE TABLE subcategories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    category_id UUID NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    code VARCHAR(30) NOT NULL,
    statement TEXT NOT NULL,
    informative_references JSONB DEFAULT '[]',
    maturity_criteria JSONB DEFAULT '{}',
    display_order INTEGER DEFAULT 0,
    is_mandatory BOOLEAN DEFAULT true,
    weight DECIMAL(5,2) DEFAULT 1.00,
    UNIQUE(category_id, code)
);

CREATE INDEX idx_subcategories_category ON subcategories(category_id);

CREATE TABLE controls (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    source_framework framework_code NOT NULL,
    source_chapter VARCHAR(50),
    source_section VARCHAR(50),
    control_id VARCHAR(50) NOT NULL,
    statement TEXT NOT NULL,
    description TEXT,
    criticality VARCHAR(20) DEFAULT 'MEDIUM',
    control_type VARCHAR(50),
    testing_frequency VARCHAR(20),
    evidence_requirements JSONB DEFAULT '[]',
    mapping_refs JSONB DEFAULT '[]',
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(source_framework, control_id)
);

CREATE INDEX idx_controls_framework ON controls(source_framework);
CREATE INDEX idx_controls_chapter ON controls(source_chapter);

-- Cross-framework mappings
CREATE TABLE control_mappings (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    source_control_id UUID NOT NULL REFERENCES controls(id) ON DELETE CASCADE,
    target_control_id UUID NOT NULL REFERENCES controls(id) ON DELETE CASCADE,
    mapping_type VARCHAR(30) DEFAULT 'EQUIVALENT',
    confidence_score DECIMAL(3,2) DEFAULT 1.00,
    notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(source_control_id, target_control_id)
);

CREATE INDEX idx_mappings_source ON control_mappings(source_control_id);
CREATE INDEX idx_mappings_target ON control_mappings(target_control_id);

-- Subcategory to Control mappings
CREATE TABLE subcategory_controls (
    subcategory_id UUID NOT NULL REFERENCES subcategories(id) ON DELETE CASCADE,
    control_id UUID NOT NULL REFERENCES controls(id) ON DELETE CASCADE,
    relationship_type VARCHAR(30) DEFAULT 'IMPLEMENTS',
    PRIMARY KEY (subcategory_id, control_id)
);

-- ============================================================================
-- ASSESSMENT TABLES
-- ============================================================================

CREATE TABLE assessments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    framework_id UUID NOT NULL REFERENCES frameworks(id),
    type assessment_type NOT NULL,
    status assessment_status DEFAULT 'DRAFT',
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    assessor_id UUID REFERENCES users(id),
    reviewer_id UUID REFERENCES users(id),
    approver_id UUID REFERENCES users(id),
    submitted_at TIMESTAMPTZ,
    reviewed_at TIMESTAMPTZ,
    approved_at TIMESTAMPTZ,
    published_at TIMESTAMPTZ,
    overall_score DECIMAL(5,2),
    maturity_level VARCHAR(30),
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID
);

CREATE INDEX idx_assessments_entity ON assessments(entity_id);
CREATE INDEX idx_assessments_framework ON assessments(framework_id);
CREATE INDEX idx_assessments_status ON assessments(status);
CREATE INDEX idx_assessments_period ON assessments(period_start, period_end);

CREATE TABLE assessment_responses (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    assessment_id UUID NOT NULL REFERENCES assessments(id) ON DELETE CASCADE,
    subcategory_id UUID NOT NULL REFERENCES subcategories(id) ON DELETE CASCADE,
    current_tier maturity_tier,
    target_tier maturity_tier,
    previous_tier maturity_tier,
    evidence_references JSONB DEFAULT '[]',
    notes TEXT,
    assessed_by UUID REFERENCES users(id),
    reviewed_by UUID REFERENCES users(id),
    assessed_at TIMESTAMPTZ DEFAULT NOW(),
    reviewed_at TIMESTAMPTZ,
    is_applicable BOOLEAN DEFAULT true,
    justification TEXT,
    UNIQUE(assessment_id, subcategory_id)
);

CREATE INDEX idx_responses_assessment ON assessment_responses(assessment_id);
CREATE INDEX idx_responses_subcategory ON assessment_responses(subcategory_id);

CREATE TABLE assessment_evidence (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    assessment_id UUID NOT NULL REFERENCES assessments(id) ON DELETE CASCADE,
    subcategory_id UUID REFERENCES subcategories(id) ON DELETE SET NULL,
    response_id UUID REFERENCES assessment_responses(id) ON DELETE SET NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    file_path VARCHAR(500),
    file_hash VARCHAR(128),
    file_size BIGINT,
    mime_type VARCHAR(100),
    classification asset_classification DEFAULT 'INTERNAL',
    uploaded_by UUID REFERENCES users(id),
    uploaded_at TIMESTAMPTZ DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    is_validated BOOLEAN DEFAULT false,
    validated_by UUID REFERENCES users(id),
    validated_at TIMESTAMPTZ,
    validation_notes TEXT
);

CREATE INDEX idx_evidence_assessment ON assessment_evidence(assessment_id);
CREATE INDEX idx_evidence_subcategory ON assessment_evidence(subcategory_id);

CREATE TABLE gaps (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    assessment_id UUID NOT NULL REFERENCES assessments(id) ON DELETE CASCADE,
    subcategory_id UUID NOT NULL REFERENCES subcategories(id) ON DELETE CASCADE,
    severity gap_severity NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    root_cause TEXT,
    remediation_plan TEXT,
    remediation_owner_id UUID REFERENCES users(id),
    remediation_due_date DATE,
    status gap_status DEFAULT 'OPEN',
    estimated_effort_hours INTEGER,
    actual_effort_hours INTEGER,
    cost_estimate DECIMAL(15,2),
    risk_if_not_remediated TEXT,
    compensating_controls TEXT,
    dispensation_requested BOOLEAN DEFAULT false,
    dispensation_requested_at TIMESTAMPTZ,
    dispensation_requested_by UUID REFERENCES users(id),
    dispensation_approved BOOLEAN,
    dispensation_approved_at TIMESTAMPTZ,
    dispensation_approved_by UUID REFERENCES users(id),
    dispensation_expiry_date DATE,
    closed_at TIMESTAMPTZ,
    closed_by UUID REFERENCES users(id),
    closure_evidence JSONB DEFAULT '[]',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_gaps_assessment ON gaps(assessment_id);
CREATE INDEX idx_gaps_status ON gaps(status);
CREATE INDEX idx_gaps_severity ON gaps(severity);
CREATE INDEX idx_gaps_owner ON gaps(remediation_owner_id);
CREATE INDEX idx_gaps_due_date ON gaps(remediation_due_date);

-- ============================================================================
-- ASSET MANAGEMENT TABLES
-- ============================================================================

CREATE TABLE assets (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    asset_tag VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    type asset_type NOT NULL,
    sub_type VARCHAR(100),
    classification asset_classification DEFAULT 'INTERNAL',
    criticality asset_criticality DEFAULT 'MEDIUM',
    status asset_status DEFAULT 'PLANNED',
    location VARCHAR(255),
    rack_location VARCHAR(100),
    datacenter VARCHAR(100),
    cloud_provider VARCHAR(50),
    cloud_region VARCHAR(50),
    cloud_account_id VARCHAR(100),
    cloud_resource_id VARCHAR(255),
    owner_id UUID REFERENCES users(id),
    custodian_id UUID REFERENCES users(id),
    business_owner_id UUID REFERENCES users(id),
    technical_contact_id UUID REFERENCES users(id),
    vendor_id UUID,
    model VARCHAR(100),
    serial_number VARCHAR(100),
    mac_address VARCHAR(17),
    ip_address INET,
    hostname VARCHAR(255),
    operating_system VARCHAR(100),
    os_version VARCHAR(50),
    purchase_date DATE,
    warranty_expiry DATE,
    eol_date DATE,
    eos_date DATE,
    depreciation_value DECIMAL(15,2),
    current_value DECIMAL(15,2),
    business_impact TEXT,
    recovery_time_objective INTERVAL,
    recovery_point_objective INTERVAL,
    tags JSONB DEFAULT '[]',
    custom_fields JSONB DEFAULT '{}',
    discovered_by VARCHAR(50),
    last_scanned_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID,
    UNIQUE(entity_id, asset_tag)
);

CREATE INDEX idx_assets_entity ON assets(entity_id);
CREATE INDEX idx_assets_type ON assets(type);
CREATE INDEX idx_assets_classification ON assets(classification);
CREATE INDEX idx_assets_criticality ON assets(criticality);
CREATE INDEX idx_assets_status ON assets(status);
CREATE INDEX idx_assets_owner ON assets(owner_id);
CREATE INDEX idx_assets_custodian ON assets(custodian_id);
CREATE INDEX idx_assets_cloud ON assets(cloud_provider, cloud_account_id);
CREATE INDEX idx_assets_eol ON assets(eol_date);
CREATE INDEX idx_assets_tags ON assets USING GIN(tags);

CREATE TABLE asset_dependencies (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    source_asset_id UUID NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
    target_asset_id UUID NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
    dependency_type dependency_type NOT NULL,
    description TEXT,
    is_critical BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(source_asset_id, target_asset_id, dependency_type)
);

CREATE INDEX idx_asset_deps_source ON asset_dependencies(source_asset_id);
CREATE INDEX idx_asset_deps_target ON asset_dependencies(target_asset_id);

CREATE TABLE software_assets (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    asset_id UUID NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
    vendor VARCHAR(255) NOT NULL,
    product VARCHAR(255) NOT NULL,
    version VARCHAR(100),
    edition VARCHAR(100),
    license_type license_type NOT NULL,
    license_metric VARCHAR(50),
    license_count INTEGER DEFAULT 1,
    license_key_hash VARCHAR(255),
    license_start_date DATE,
    license_end_date DATE,
    maintenance_end_date DATE,
    eos_date DATE,
    eol_date DATE,
    is_saas BOOLEAN DEFAULT false,
    saas_url VARCHAR(500),
    installed_on_assets UUID[],
    compliance_status VARCHAR(30),
    last_audit_date DATE,
    next_audit_date DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_sw_assets_asset ON software_assets(asset_id);
CREATE INDEX idx_sw_assets_vendor ON software_assets(vendor);
CREATE INDEX idx_sw_assets_eos ON software_assets(eos_date);

CREATE TABLE data_assets (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    asset_id UUID NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
    data_classification asset_classification NOT NULL,
    contains_pii BOOLEAN DEFAULT false,
    contains_chd BOOLEAN DEFAULT false,
    contains_phi BOOLEAN DEFAULT false,
    pii_fields TEXT[],
    data_subjects VARCHAR(50),
    retention_period INTERVAL,
    retention_legal_basis TEXT,
    data_owner_id UUID REFERENCES users(id),
    data_processor_id UUID REFERENCES users(id),
    storage_location VARCHAR(255),
    encryption_at_rest BOOLEAN DEFAULT false,
    encryption_in_transit BOOLEAN DEFAULT false,
    backup_frequency VARCHAR(50),
    last_backup_verified_at TIMESTAMPTZ,
    dpia_completed BOOLEAN DEFAULT false,
    dpia_date DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_data_assets_asset ON data_assets(asset_id);
CREATE INDEX idx_data_assets_classification ON data_assets(data_classification);
CREATE INDEX idx_data_assets_pii ON data_assets(contains_pii);

CREATE TABLE asset_inventory_reviews (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    name VARCHAR(255) NOT NULL,
    scope JSONB DEFAULT '{}',
    status assessment_status DEFAULT 'DRAFT',
    reviewer_id UUID REFERENCES users(id),
    approved_by UUID REFERENCES users(id),
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    next_review_due DATE,
    findings_count INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE asset_review_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    review_id UUID NOT NULL REFERENCES asset_inventory_reviews(id) ON DELETE CASCADE,
    asset_id UUID NOT NULL REFERENCES assets(id) ON DELETE CASCADE,
    expected_classification asset_classification,
    actual_classification asset_classification,
    expected_criticality asset_criticality,
    actual_criticality asset_criticality,
    expected_location VARCHAR(255),
    actual_location VARCHAR(255),
    discrepancy_found BOOLEAN DEFAULT false,
    discrepancy_details TEXT,
    resolution TEXT,
    resolved_by UUID REFERENCES users(id),
    resolved_at TIMESTAMPTZ,
    UNIQUE(review_id, asset_id)
);

-- ============================================================================
-- RISK MANAGEMENT TABLES
-- ============================================================================

CREATE TABLE risk_appetite (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    version INTEGER NOT NULL,
    statement TEXT NOT NULL,
    financial_threshold DECIMAL(15,2),
    reputation_threshold VARCHAR(100),
    operational_threshold VARCHAR(100),
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    effective_from DATE NOT NULL,
    effective_to DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(entity_id, version)
);

CREATE TABLE risk_tolerance_matrix (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    risk_appetite_id UUID NOT NULL REFERENCES risk_appetite(id) ON DELETE CASCADE,
    impact_level VARCHAR(20) NOT NULL,
    likelihood_level VARCHAR(20) NOT NULL,
    risk_rating risk_rating NOT NULL,
    action_required TEXT,
    escalation_required BOOLEAN DEFAULT false,
    UNIQUE(risk_appetite_id, impact_level, likelihood_level)
);

CREATE TABLE risks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    asset_id UUID REFERENCES assets(id) ON DELETE SET NULL,
    risk_code VARCHAR(50) UNIQUE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    category risk_category NOT NULL,
    sub_category VARCHAR(100),
    threat_source VARCHAR(255),
    threat_actor VARCHAR(100),
    attack_vector VARCHAR(100),
    vulnerability TEXT,
    cve_ids TEXT[],
    mitre_attack_ids TEXT[],
    inherent_impact VARCHAR(20),
    inherent_likelihood VARCHAR(20),
    inherent_rating risk_rating,
    residual_impact VARCHAR(20),
    residual_likelihood VARCHAR(20),
    residual_rating risk_rating,
    target_rating risk_rating,
    status risk_status DEFAULT 'IDENTIFIED',
    owner_id UUID REFERENCES users(id),
    treatment_strategy treatment_strategy,
    treatment_description TEXT,
    risk_appetite_aligned BOOLEAN DEFAULT true,
    identified_at TIMESTAMPTZ DEFAULT NOW(),
    assessed_at TIMESTAMPTZ,
    last_reviewed_at TIMESTAMPTZ,
    next_review_due DATE,
    closed_at TIMESTAMPTZ,
    closed_by UUID REFERENCES users(id),
    closure_reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID
);

CREATE INDEX idx_risks_entity ON risks(entity_id);
CREATE INDEX idx_risks_asset ON risks(asset_id);
CREATE INDEX idx_risks_category ON risks(category);
CREATE INDEX idx_risks_status ON risks(status);
CREATE INDEX idx_risks_owner ON risks(owner_id);
CREATE INDEX idx_risks_residual ON risks(residual_rating);
CREATE INDEX idx_risks_review ON risks(next_review_due);

CREATE TABLE risk_treatments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    risk_id UUID NOT NULL REFERENCES risks(id) ON DELETE CASCADE,
    action TEXT NOT NULL,
    description TEXT,
    owner_id UUID REFERENCES users(id),
    due_date DATE NOT NULL,
    start_date DATE,
    completed_date DATE,
    status VARCHAR(30) DEFAULT 'PLANNED',
    evidence_references JSONB DEFAULT '[]',
    effectiveness_rating VARCHAR(20),
    cost_estimate DECIMAL(15,2),
    actual_cost DECIMAL(15,2),
    residual_risk_after TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_treatments_risk ON risk_treatments(risk_id);
CREATE INDEX idx_treatments_owner ON risk_treatments(owner_id);
CREATE INDEX idx_treatments_due ON risk_treatments(due_date);

CREATE TABLE key_risk_indicators (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    risk_id UUID REFERENCES risks(id) ON DELETE SET NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    metric_type VARCHAR(50),
    measurement_method TEXT,
    threshold_green DECIMAL(15,4),
    threshold_yellow DECIMAL(15,4),
    threshold_red DECIMAL(15,4),
    current_value DECIMAL(15,4),
    previous_value DECIMAL(15,4),
    trend VARCHAR(20),
    unit VARCHAR(50),
    frequency VARCHAR(30),
    last_measured_at TIMESTAMPTZ,
    next_measurement_due TIMESTAMPTZ,
    data_source VARCHAR(100),
    status kri_status DEFAULT 'UNKNOWN',
    owner_id UUID REFERENCES users(id),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_kris_entity ON key_risk_indicators(entity_id);
CREATE INDEX idx_kris_risk ON key_risk_indicators(risk_id);
CREATE INDEX idx_kris_status ON key_risk_indicators(status);
CREATE INDEX idx_kris_due ON key_risk_indicators(next_measurement_due);

CREATE TABLE risk_scenarios (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    threat_actor VARCHAR(100),
    attack_vector VARCHAR(100),
    mitre_attack_techniques TEXT[],
    assets_affected UUID[],
    impact_description TEXT,
    likelihood_rating VARCHAR(20),
    impact_rating VARCHAR(20),
    risk_rating risk_rating,
    existing_controls TEXT[],
    control_gaps TEXT[],
    recommended_actions TEXT[],
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_scenarios_entity ON risk_scenarios(entity_id);

CREATE TABLE risk_events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    risk_id UUID REFERENCES risks(id) ON DELETE SET NULL,
    incident_id UUID,
    event_type VARCHAR(50),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    impact_actual TEXT,
    financial_loss DECIMAL(15,2),
    operational_impact TEXT,
    reputational_impact TEXT,
    detected_at TIMESTAMPTZ,
    occurred_at TIMESTAMPTZ,
    reported_by UUID REFERENCES users(id),
    status VARCHAR(30) DEFAULT 'RECORDED',
    lessons_learned TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_risk_events_entity ON risk_events(entity_id);
CREATE INDEX idx_risk_events_risk ON risk_events(risk_id);

-- ============================================================================
-- INCIDENT RESPONSE TABLES
-- ============================================================================

CREATE TABLE cirt_members (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    role VARCHAR(50) NOT NULL,
    user_id UUID NOT NULL REFERENCES users(id),
    is_primary BOOLEAN DEFAULT true,
    contact_priority INTEGER DEFAULT 1,
    phone_primary VARCHAR(50),
    phone_secondary VARCHAR(50),
    email_primary VARCHAR(255),
    email_secondary VARCHAR(255),
    is_active BOOLEAN DEFAULT true,
    appointed_at TIMESTAMPTZ DEFAULT NOW(),
    removed_at TIMESTAMPTZ,
    UNIQUE(entity_id, role, user_id)
);

CREATE INDEX idx_cirt_entity ON cirt_members(entity_id);
CREATE INDEX idx_cirt_user ON cirt_members(user_id);

CREATE TABLE incident_playbooks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    trigger_conditions JSONB DEFAULT '{}',
    applicable_severities incident_severity[],
    attack_types TEXT[],
    steps JSONB NOT NULL,
    version INTEGER DEFAULT 1,
    owner_id UUID REFERENCES users(id),
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    effective_from DATE,
    effective_to DATE,
    is_active BOOLEAN DEFAULT true,
    last_tested_at TIMESTAMPTZ,
    next_test_due DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_playbooks_entity ON incident_playbooks(entity_id);
CREATE INDEX idx_playbooks_active ON incident_playbooks(is_active);

CREATE TABLE incidents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    incident_number VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    severity incident_severity NOT NULL,
    status incident_status DEFAULT 'NEW',
    source incident_source,
    source_reference VARCHAR(255),
    detected_at TIMESTAMPTZ NOT NULL,
    reported_at TIMESTAMPTZ,
    triaged_at TIMESTAMPTZ,
    contained_at TIMESTAMPTZ,
    eradicated_at TIMESTAMPTZ,
    recovered_at TIMESTAMPTZ,
    resolved_at TIMESTAMPTZ,
    closed_at TIMESTAMPTZ,
    reporter_id UUID REFERENCES users(id),
    assignee_id UUID REFERENCES users(id),
    cirt_lead_id UUID REFERENCES users(id),
    playbook_id UUID REFERENCES incident_playbooks(id),
    sla_response_due TIMESTAMPTZ,
    sla_resolution_due TIMESTAMPTZ,
    sla_breached BOOLEAN DEFAULT false,
    business_impact TEXT,
    customer_impact TEXT,
    financial_impact DECIMAL(15,2),
    regulatory_notification_required BOOLEAN DEFAULT false,
    regulatory_notified_at TIMESTAMPTZ,
    media_inquiry BOOLEAN DEFAULT false,
    root_cause TEXT,
    lessons_learned TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID,
    UNIQUE(entity_id, incident_number)
);

CREATE INDEX idx_incidents_entity ON incidents(entity_id);
CREATE INDEX idx_incidents_status ON incidents(status);
CREATE INDEX idx_incidents_severity ON incidents(severity);
CREATE INDEX idx_incidents_assignee ON incidents(assignee_id);
CREATE INDEX idx_incidents_detected ON incidents(detected_at);
CREATE INDEX idx_incidents_sla ON incidents(sla_response_due, sla_resolution_due);

CREATE TABLE incident_timeline (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    incident_id UUID NOT NULL REFERENCES incidents(id) ON DELETE CASCADE,
    event_time TIMESTAMPTZ NOT NULL,
    event_type timeline_event_type NOT NULL,
    description TEXT NOT NULL,
    actor_id UUID REFERENCES users(id),
    automated BOOLEAN DEFAULT false,
    evidence_references JSONB DEFAULT '[]',
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_timeline_incident ON incident_timeline(incident_id);
CREATE INDEX idx_timeline_time ON incident_timeline(event_time);

CREATE TABLE incident_communications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    incident_id UUID NOT NULL REFERENCES incidents(id) ON DELETE CASCADE,
    recipient_type communication_recipient_type NOT NULL,
    recipient_id UUID,
    recipient_name VARCHAR(255),
    recipient_contact VARCHAR(255),
    channel communication_channel NOT NULL,
    subject VARCHAR(500),
    body TEXT,
    template_id UUID,
    sent_by UUID REFERENCES users(id),
    sent_at TIMESTAMPTZ,
    delivery_status VARCHAR(30),
    delivery_confirmed_at TIMESTAMPTZ,
    is_automated BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_comms_incident ON incident_communications(incident_id);
CREATE INDEX idx_comms_sent ON incident_communications(sent_at);

CREATE TABLE incident_evidence (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    incident_id UUID NOT NULL REFERENCES incidents(id) ON DELETE CASCADE,
    evidence_number VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    evidence_type VARCHAR(50),
    file_path VARCHAR(500),
    file_hash VARCHAR(128),
    file_size BIGINT,
    collected_by UUID REFERENCES users(id),
    collected_at TIMESTAMPTZ NOT NULL,
    chain_of_custody JSONB DEFAULT '[]',
    storage_location VARCHAR(255),
    classification asset_classification DEFAULT 'CONFIDENTIAL',
    retention_until DATE,
    is_forensic_image BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(incident_id, evidence_number)
);

CREATE INDEX idx_evidence_incident ON incident_evidence(incident_id);

CREATE TABLE post_incident_reviews (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    incident_id UUID NOT NULL REFERENCES incidents(id) ON DELETE CASCADE,
    scheduled_at TIMESTAMPTZ,
    conducted_at TIMESTAMPTZ,
    facilitator_id UUID REFERENCES users(id),
    attendees UUID[],
    root_cause_analysis TEXT,
    contributing_factors TEXT[],
    what_went_well TEXT[],
    what_went_poorly TEXT[],
    lessons_learned TEXT,
    corrective_actions JSONB DEFAULT '[]',
    preventive_actions JSONB DEFAULT '[]',
    control_improvements JSONB DEFAULT '[]',
    training_needs TEXT[],
    report_document_id UUID,
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_pir_incident ON post_incident_reviews(incident_id);

-- ============================================================================
-- VENDOR / THIRD-PARTY RISK TABLES
-- ============================================================================

CREATE TABLE vendors (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    vendor_code VARCHAR(50) NOT NULL,
    name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(255),
    tier vendor_tier NOT NULL,
    status vendor_status DEFAULT 'PROSPECT',
    vendor_type VARCHAR(50),
    industry VARCHAR(100),
    website VARCHAR(500),
    primary_contact_name VARCHAR(255),
    primary_contact_email VARCHAR(255),
    primary_contact_phone VARCHAR(50),
    secondary_contact_name VARCHAR(255),
    secondary_contact_email VARCHAR(255),
    secondary_contact_phone VARCHAR(50),
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100),
    data_access_level VARCHAR(50),
    data_processing_agreement BOOLEAN DEFAULT false,
    business_criticality VARCHAR(30),
    contract_start_date DATE,
    contract_end_date DATE,
    contract_value DECIMAL(15,2),
    currency VARCHAR(3) DEFAULT 'BDT',
    auto_renewal BOOLEAN DEFAULT false,
    notice_period_days INTEGER,
    right_to_audit BOOLEAN DEFAULT false,
    security_clauses JSONB DEFAULT '{}',
    certifications JSONB DEFAULT '[]',
    insurance_coverage JSONB DEFAULT '{}',
    parent_vendor_id UUID REFERENCES vendors(id),
    risk_score DECIMAL(5,2),
    last_assessed_at TIMESTAMPTZ,
    next_assessment_due DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID,
    UNIQUE(entity_id, vendor_code)
);

CREATE INDEX idx_vendors_entity ON vendors(entity_id);
CREATE INDEX idx_vendors_tier ON vendors(tier);
CREATE INDEX idx_vendors_status ON vendors(status);
CREATE INDEX idx_vendors_contract_end ON vendors(contract_end_date);
CREATE INDEX idx_vendors_assessment_due ON vendors(next_assessment_due);

CREATE TABLE vendor_questionnaires (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    version VARCHAR(20) DEFAULT '1.0',
    framework_mapping JSONB DEFAULT '{}',
    questions JSONB NOT NULL,
    scoring_model JSONB DEFAULT '{}',
    is_template BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE vendor_assessments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE CASCADE,
    questionnaire_id UUID NOT NULL REFERENCES vendor_questionnaires(id),
    status assessment_status_vendor DEFAULT 'NOT_STARTED',
    assessor_id UUID REFERENCES users(id),
    sent_at TIMESTAMPTZ,
    submitted_at TIMESTAMPTZ,
    reviewed_at TIMESTAMPTZ,
    approved_at TIMESTAMPTZ,
    overall_score DECIMAL(5,2),
    risk_rating risk_rating,
    responses JSONB DEFAULT '{}',
    findings JSONB DEFAULT '[]',
    remediation_plan TEXT,
    next_assessment_due DATE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_vendor_assess_vendor ON vendor_assessments(vendor_id);
CREATE INDEX idx_vendor_assess_status ON vendor_assessments(status);
CREATE INDEX idx_vendor_assess_due ON vendor_assessments(next_assessment_due);

CREATE TABLE vendor_slas (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE CASCADE,
    metric_name VARCHAR(255) NOT NULL,
    metric_category VARCHAR(50),
    target_value DECIMAL(15,4),
    target_unit VARCHAR(50),
    measurement_frequency VARCHAR(30),
    calculation_method TEXT,
    current_value DECIMAL(15,4),
    status sla_status DEFAULT 'NOT_MEASURED',
    last_measured_at TIMESTAMPTZ,
    next_measurement_due TIMESTAMPTZ,
    breach_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_vendor_slas_vendor ON vendor_slas(vendor_id);

CREATE TABLE vendor_incidents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE CASCADE,
    incident_id UUID REFERENCES incidents(id) ON DELETE SET NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    severity incident_severity,
    impact_assessment TEXT,
    detected_at TIMESTAMPTZ,
    vendor_notified_at TIMESTAMPTZ,
    resolved_at TIMESTAMPTZ,
    root_cause TEXT,
    lessons_learned TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_vendor_incidents_vendor ON vendor_incidents(vendor_id);

-- ============================================================================
-- COMPLIANCE & AUDIT TABLES
-- ============================================================================

CREATE TABLE compliance_controls (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    framework_id UUID NOT NULL REFERENCES frameworks(id),
    control_ref VARCHAR(50) NOT NULL,
    chapter VARCHAR(50),
    section VARCHAR(50),
    statement TEXT NOT NULL,
    description TEXT,
    criticality VARCHAR(20) DEFAULT 'MEDIUM',
    control_type VARCHAR(50),
    testing_frequency VARCHAR(30),
    automation_possible BOOLEAN DEFAULT false,
    evidence_requirements JSONB DEFAULT '[]',
    status compliance_status DEFAULT 'NOT_ASSESSED',
    evidence_references JSONB DEFAULT '[]',
    last_tested_at TIMESTAMPTZ,
    last_tested_by UUID REFERENCES users(id),
    next_test_due DATE,
    owner_id UUID REFERENCES users(id),
    reviewer_id UUID REFERENCES users(id),
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    test_results JSONB DEFAULT '{}',
    notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(entity_id, framework_id, control_ref)
);

CREATE INDEX idx_compliance_entity ON compliance_controls(entity_id);
CREATE INDEX idx_compliance_framework ON compliance_controls(framework_id);
CREATE INDEX idx_compliance_status ON compliance_controls(status);
CREATE INDEX idx_compliance_owner ON compliance_controls(owner_id);
CREATE INDEX idx_compliance_due ON compliance_controls(next_test_due);

CREATE TABLE non_compliances (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    compliance_control_id UUID NOT NULL REFERENCES compliance_controls(id) ON DELETE CASCADE,
    finding_reference VARCHAR(50),
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    severity non_compliance_severity NOT NULL,
    root_cause TEXT,
    remediation_plan TEXT,
    remediation_owner_id UUID REFERENCES users(id),
    remediation_due_date DATE,
    status gap_status DEFAULT 'OPEN',
    compensating_controls TEXT,
    risk_acceptance_justification TEXT,
    dispensation_requested BOOLEAN DEFAULT false,
    dispensation_requested_at TIMESTAMPTZ,
    dispensation_requested_by UUID REFERENCES users(id),
    dispensation_approved BOOLEAN,
    dispensation_approved_at TIMESTAMPTZ,
    dispensation_approved_by UUID REFERENCES users(id),
    dispensation_expiry_date DATE,
    closed_at TIMESTAMPTZ,
    closed_by UUID REFERENCES users(id),
    closure_evidence JSONB DEFAULT '[]',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_noncomp_entity ON non_compliances(entity_id);
CREATE INDEX idx_noncomp_control ON non_compliances(compliance_control_id);
CREATE INDEX idx_noncomp_status ON non_compliances(status);
CREATE INDEX idx_noncomp_severity ON non_compliances(severity);
CREATE INDEX idx_noncomp_owner ON non_compliances(remediation_owner_id);
CREATE INDEX idx_noncomp_due ON non_compliances(remediation_due_date);

CREATE TABLE audits (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    audit_number VARCHAR(50) NOT NULL,
    type audit_type NOT NULL,
    scope TEXT,
    framework_ids UUID[],
    auditor_name VARCHAR(255),
    auditor_organization VARCHAR(255),
    lead_auditor_id UUID REFERENCES users(id),
    planned_start DATE,
    planned_end DATE,
    actual_start DATE,
    actual_end DATE,
    status audit_status DEFAULT 'PLANNED',
    report_reference VARCHAR(255),
    report_document_id UUID,
    findings_summary JSONB DEFAULT '{}',
    overall_rating VARCHAR(50),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(entity_id, audit_number)
);

CREATE INDEX idx_audits_entity ON audits(entity_id);
CREATE INDEX idx_audits_status ON audits(status);
CREATE INDEX idx_audits_type ON audits(type);

CREATE TABLE audit_findings (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    audit_id UUID NOT NULL REFERENCES audits(id) ON DELETE CASCADE,
    compliance_control_id UUID REFERENCES compliance_controls(id) ON DELETE SET NULL,
    finding_reference VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    severity finding_severity NOT NULL,
    recommendation TEXT,
    management_response TEXT,
    target_date DATE,
    actual_date DATE,
    status gap_status DEFAULT 'OPEN',
    evidence_references JSONB DEFAULT '[]',
    assigned_to UUID REFERENCES users(id),
    verified_by UUID REFERENCES users(id),
    verified_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_audit_findings_audit ON audit_findings(audit_id);
CREATE INDEX idx_audit_findings_control ON audit_findings(compliance_control_id);
CREATE INDEX idx_audit_findings_status ON audit_findings(status);
CREATE INDEX idx_audit_findings_severity ON audit_findings(severity);

-- ============================================================================
-- WORKFLOW & ADMINISTRATION TABLES
-- ============================================================================

CREATE TABLE workflow_definitions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID REFERENCES entities(id),
    code VARCHAR(50) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    steps JSONB NOT NULL,
    roles JSONB DEFAULT '[]',
    sla_hours INTEGER,
    is_system BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    version INTEGER DEFAULT 1,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(entity_id, code)
);

CREATE TABLE workflow_instances (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    workflow_def_id UUID NOT NULL REFERENCES workflow_definitions(id),
    entity_id UUID NOT NULL REFERENCES entities(id),
    subject_id UUID NOT NULL,
    subject_type VARCHAR(50) NOT NULL,
    status workflow_status DEFAULT 'PENDING',
    current_step INTEGER DEFAULT 0,
    context JSONB DEFAULT '{}',
    initiated_by UUID REFERENCES users(id),
    initiated_at TIMESTAMPTZ DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    cancelled_by UUID REFERENCES users(id),
    cancellation_reason TEXT
);

CREATE INDEX idx_wf_instance_def ON workflow_instances(workflow_def_id);
CREATE INDEX idx_wf_instance_entity ON workflow_instances(entity_id);
CREATE INDEX idx_wf_instance_subject ON workflow_instances(subject_id, subject_type);
CREATE INDEX idx_wf_instance_status ON workflow_instances(status);

CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    workflow_instance_id UUID NOT NULL REFERENCES workflow_instances(id) ON DELETE CASCADE,
    step_index INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    assignee_id UUID REFERENCES users(id),
    role VARCHAR(50),
    status task_status DEFAULT 'PENDING',
    priority VARCHAR(20) DEFAULT 'NORMAL',
    due_date TIMESTAMPTZ,
    sla_breach_at TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    completed_by UUID REFERENCES users(id),
    outcome JSONB DEFAULT '{}',
    delegated_to UUID REFERENCES users(id),
    delegated_at TIMESTAMPTZ,
    delegation_reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_tasks_wf_instance ON tasks(workflow_instance_id);
CREATE INDEX idx_tasks_assignee ON tasks(assignee_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_tasks_sla ON tasks(sla_breach_at);

CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    recipient_id UUID NOT NULL REFERENCES users(id),
    channel VARCHAR(30) NOT NULL,
    subject VARCHAR(500),
    body TEXT,
    template_id UUID,
    template_data JSONB DEFAULT '{}',
    priority notification_priority DEFAULT 'NORMAL',
    related_type VARCHAR(50),
    related_id UUID,
    sent_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    read_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    failure_reason TEXT,
    retry_count INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_notifications_recipient ON notifications(recipient_id);
CREATE INDEX idx_notifications_entity ON notifications(entity_id);
CREATE INDEX idx_notifications_sent ON notifications(sent_at);
CREATE INDEX idx_notifications_related ON notifications(related_type, related_id);

CREATE TABLE documents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    title VARCHAR(255) NOT NULL,
    document_type document_type NOT NULL,
    classification asset_classification DEFAULT 'INTERNAL',
    version VARCHAR(30) DEFAULT '1.0',
    content_hash VARCHAR(128),
    storage_path VARCHAR(500),
    file_size BIGINT,
    mime_type VARCHAR(100),
    status document_status DEFAULT 'DRAFT',
    description TEXT,
    tags JSONB DEFAULT '[]',
    applicable_frameworks UUID[],
    effective_date DATE,
    expiry_date DATE,
    review_frequency_months INTEGER,
    owner_id UUID REFERENCES users(id),
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    published_at TIMESTAMPTZ,
    last_reviewed_at TIMESTAMPTZ,
    next_review_due DATE,
    acknowledgement_required BOOLEAN DEFAULT false,
    acknowledgement_count INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    created_by UUID,
    updated_by UUID
);

CREATE INDEX idx_documents_entity ON documents(entity_id);
CREATE INDEX idx_documents_type ON documents(document_type);
CREATE INDEX idx_documents_status ON documents(status);
CREATE INDEX idx_documents_owner ON documents(owner_id);
CREATE INDEX idx_documents_expiry ON documents(expiry_date);
CREATE INDEX idx_documents_review_due ON documents(next_review_due);

CREATE TABLE document_acknowledgements (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    acknowledged_at TIMESTAMPTZ DEFAULT NOW(),
    version_acknowledged VARCHAR(30),
    ip_address INET,
    user_agent TEXT,
    UNIQUE(document_id, user_id, version_acknowledged)
);

CREATE TABLE training_courses (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID REFERENCES entities(id),
    code VARCHAR(50) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    target_roles UUID[],
    duration_hours DECIMAL(5,2),
    delivery_method VARCHAR(30),
    content_url VARCHAR(500),
    certification VARCHAR(100),
    validity_months INTEGER,
    passing_score INTEGER,
    is_mandatory BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE training_records (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    course_id UUID NOT NULL REFERENCES training_courses(id) ON DELETE CASCADE,
    status training_status DEFAULT 'NOT_STARTED',
    enrollment_date TIMESTAMPTZ DEFAULT NOW(),
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    expiry_date DATE,
    score INTEGER,
    certificate_reference VARCHAR(255),
    certificate_document_id UUID,
    attempts INTEGER DEFAULT 0,
    assigned_by UUID REFERENCES users(id),
    waived_by UUID REFERENCES users(id),
    waived_at TIMESTAMPTZ,
    waiver_reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_training_user ON training_records(user_id);
CREATE INDEX idx_training_course ON training_records(course_id);
CREATE INDEX idx_training_status ON training_records(status);
CREATE INDEX idx_training_expiry ON training_records(expiry_date);

CREATE TABLE emergency_contacts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    role VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    designation VARCHAR(100),
    department VARCHAR(100),
    phone_primary VARCHAR(50),
    phone_secondary VARCHAR(50),
    email_primary VARCHAR(255),
    email_secondary VARCHAR(255),
    address TEXT,
    is_cirt_member BOOLEAN DEFAULT false,
    cirt_role VARCHAR(50),
    display_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_emergency_entity ON emergency_contacts(entity_id);

-- ============================================================================
-- AUDIT LOGGING (IMMUTABLE)
-- ============================================================================

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    user_id UUID REFERENCES users(id),
    session_id VARCHAR(100),
    action VARCHAR(100) NOT NULL,
    resource_type VARCHAR(50) NOT NULL,
    resource_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address INET,
    user_agent TEXT,
    request_id VARCHAR(100),
    correlation_id VARCHAR(100),
    status VARCHAR(20) DEFAULT 'SUCCESS',
    error_message TEXT,
    duration_ms INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
) PARTITION BY RANGE (created_at);

-- Create monthly partitions (example for 2026)
CREATE TABLE audit_logs_2026_01 PARTITION OF audit_logs
    FOR VALUES FROM ('2026-01-01') TO ('2026-02-01');
CREATE TABLE audit_logs_2026_02 PARTITION OF audit_logs
    FOR VALUES FROM ('2026-02-01') TO ('2026-03-01');
CREATE TABLE audit_logs_2026_03 PARTITION OF audit_logs
    FOR VALUES FROM ('2026-03-01') TO ('2026-04-01');
-- ... continue for all months

CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_resource ON audit_logs(resource_type, resource_id);
CREATE INDEX idx_audit_logs_action ON audit_logs(action);
CREATE INDEX idx_audit_logs_created ON audit_logs(created_at);

-- ============================================================================
-- SYSTEM CONFIGURATION
-- ============================================================================

CREATE TABLE system_settings (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID REFERENCES entities(id),
    key VARCHAR(100) NOT NULL,
    value JSONB NOT NULL,
    description TEXT,
    is_encrypted BOOLEAN DEFAULT false,
    is_system BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(entity_id, key)
);

CREATE TABLE api_keys (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    name VARCHAR(100) NOT NULL,
    key_hash VARCHAR(255) NOT NULL,
    key_prefix VARCHAR(20) NOT NULL,
    permissions JSONB DEFAULT '[]',
    rate_limit INTEGER DEFAULT 1000,
    expires_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    is_active BOOLEAN DEFAULT true,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_api_keys_entity ON api_keys(entity_id);
CREATE INDEX idx_api_keys_active ON api_keys(is_active);

CREATE TABLE webhooks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_id UUID NOT NULL REFERENCES entities(id),
    name VARCHAR(100) NOT NULL,
    url VARCHAR(500) NOT NULL,
    secret VARCHAR(255),
    events JSONB NOT NULL,
    headers JSONB DEFAULT '{}',
    is_active BOOLEAN DEFAULT true,
    retry_policy JSONB DEFAULT '{"max_retries": 3, "backoff_seconds": 60}',
    last_triggered_at TIMESTAMPTZ,
    success_count INTEGER DEFAULT 0,
    failure_count INTEGER DEFAULT 0,
    created_by UUID REFERENCES users(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_webhooks_entity ON webhooks(entity_id);

-- ============================================================================
-- ROW LEVEL SECURITY POLICIES
-- ============================================================================

ALTER TABLE entities ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE assessments ENABLE ROW LEVEL SECURITY;
ALTER TABLE assets ENABLE ROW LEVEL SECURITY;
ALTER TABLE risks ENABLE ROW LEVEL SECURITY;
ALTER TABLE incidents ENABLE ROW LEVEL SECURITY;
ALTER TABLE vendors ENABLE ROW LEVEL SECURITY;
ALTER TABLE compliance_controls ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;
-- ... enable RLS on all entity-scoped tables

-- Example policy for entities
CREATE POLICY entity_isolation ON entities
    USING (id = current_setting('app.current_entity_id')::UUID OR current_setting('app.is_super_admin')::BOOLEAN);

-- Similar policies for all other tables referencing entity_id

-- ============================================================================
-- FUNCTIONS & TRIGGERS
-- ============================================================================

-- Updated_at trigger function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply to all tables with updated_at
CREATE TRIGGER update_entities_updated_at BEFORE UPDATE ON entities
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_assessments_updated_at BEFORE UPDATE ON assessments
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_assets_updated_at BEFORE UPDATE ON assets
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_risks_updated_at BEFORE UPDATE ON risks
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_incidents_updated_at BEFORE UPDATE ON incidents
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_vendors_updated_at BEFORE UPDATE ON vendors
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_compliance_controls_updated_at BEFORE UPDATE ON compliance_controls
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_documents_updated_at BEFORE UPDATE ON documents
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Auto-generate incident number
CREATE OR REPLACE FUNCTION generate_incident_number()
RETURNS TRIGGER AS $$
DECLARE
    seq_num INTEGER;
BEGIN
    SELECT COALESCE(MAX(CAST(SUBSTRING(incident_number FROM '\d+$') AS INTEGER)), 0) + 1
    INTO seq_num
    FROM incidents
    WHERE entity_id = NEW.entity_id
    AND incident_number LIKE 'INC-' || TO_CHAR(NEW.detected_at, 'YYYY') || '-%';

    NEW.incident_number := 'INC-' || TO_CHAR(NEW.detected_at, 'YYYY') || '-' || LPAD(seq_num::TEXT, 6, '0');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_generate_incident_number
    BEFORE INSERT ON incidents
    FOR EACH ROW EXECUTE FUNCTION generate_incident_number();

-- Auto-generate audit number
CREATE OR REPLACE FUNCTION generate_audit_number()
RETURNS TRIGGER AS $$
DECLARE
    seq_num INTEGER;
BEGIN
    SELECT COALESCE(MAX(CAST(SUBSTRING(audit_number FROM '\d+$') AS INTEGER)), 0) + 1
    INTO seq_num
    FROM audits
    WHERE entity_id = NEW.entity_id
    AND audit_number LIKE 'AUD-' || TO_CHAR(NEW.planned_start, 'YYYY') || '-%';

    NEW.audit_number := 'AUD-' || TO_CHAR(NEW.planned_start, 'YYYY') || '-' || LPAD(seq_num::TEXT, 4, '0');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_generate_audit_number
    BEFORE INSERT ON audits
    FOR EACH ROW EXECUTE FUNCTION generate_audit_number();

-- Risk code generator
CREATE OR REPLACE FUNCTION generate_risk_code()
RETURNS TRIGGER AS $$
DECLARE
    seq_num INTEGER;
BEGIN
    SELECT COALESCE(MAX(CAST(SUBSTRING(risk_code FROM '\d+$') AS INTEGER)), 0) + 1
    INTO seq_num
    FROM risks
    WHERE entity_id = NEW.entity_id
    AND risk_code LIKE 'RSK-' || TO_CHAR(NOW(), 'YYYY') || '-%';

    NEW.risk_code := 'RSK-' || TO_CHAR(NOW(), 'YYYY') || '-' || LPAD(seq_num::TEXT, 5, '0');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_generate_risk_code
    BEFORE INSERT ON risks
    FOR EACH ROW EXECUTE FUNCTION generate_risk_code();

-- ============================================================================
-- VIEWS FOR COMMON QUERIES
-- ============================================================================

-- Entity dashboard summary
CREATE VIEW entity_dashboard_summary AS
SELECT
    e.id AS entity_id,
    e.name AS entity_name,
    -- Assessment stats
    COUNT(DISTINCT a.id) FILTER (WHERE a.status IN ('APPROVED', 'PUBLISHED')) AS completed_assessments,
    COUNT(DISTINCT a.id) FILTER (WHERE a.status IN ('DRAFT', 'IN_PROGRESS', 'UNDER_REVIEW')) AS active_assessments,
    AVG(a.overall_score) FILTER (WHERE a.overall_score IS NOT NULL) AS avg_maturity_score,
    -- Asset stats
    COUNT(DISTINCT ast.id) AS total_assets,
    COUNT(DISTINCT ast.id) FILTER (WHERE ast.criticality IN ('MISSION_CRITICAL', 'HIGH')) AS critical_assets,
    COUNT(DISTINCT ast.id) FILTER (WHERE ast.eol_date < NOW() + INTERVAL '90 days') AS assets_approaching_eol,
    -- Risk stats
    COUNT(DISTINCT r.id) FILTER (WHERE r.status NOT IN ('CLOSED', 'ACCEPTED')) AS open_risks,
    COUNT(DISTINCT r.id) FILTER (WHERE r.residual_rating IN ('CRITICAL', 'HIGH')) AS high_residual_risks,
    COUNT(DISTINCT r.id) FILTER (WHERE r.next_review_due < NOW()) AS overdue_risk_reviews,
    -- Incident stats
    COUNT(DISTINCT i.id) FILTER (WHERE i.status IN ('NEW', 'TRIAGED', 'INVESTIGATING', 'CONTAINED', 'ERADICATED', 'RECOVERING')) AS active_incidents,
    COUNT(DISTINCT i.id) FILTER (WHERE i.severity = 'CRITICAL' AND i.status != 'CLOSED') AS critical_incidents,
    COUNT(DISTINCT i.id) FILTER (WHERE i.sla_breached = true) AS sla_breached_incidents,
    -- Vendor stats
    COUNT(DISTINCT v.id) FILTER (WHERE v.status = 'ACTIVE') AS active_vendors,
    COUNT(DISTINCT v.id) FILTER (WHERE v.tier IN ('CRITICAL', 'HIGH') AND v.next_assessment_due < NOW()) AS overdue_vendor_assessments,
    -- Compliance stats
    COUNT(DISTINCT cc.id) FILTER (WHERE cc.status = 'NON_COMPLIANT') AS non_compliant_controls,
    COUNT(DISTINCT cc.id) FILTER (WHERE cc.next_test_due < NOW()) AS overdue_control_tests,
    -- Training stats
    COUNT(DISTINCT tr.id) FILTER (WHERE tr.status IN ('OVERDUE', 'NOT_STARTED') AND tr.expiry_date < NOW()) AS overdue_training
FROM entities e
LEFT JOIN assessments a ON a.entity_id = e.id
LEFT JOIN assets ast ON ast.entity_id = e.id
LEFT JOIN risks r ON r.entity_id = e.id
LEFT JOIN incidents i ON i.entity_id = e.id
LEFT JOIN vendors v ON v.entity_id = e.id
LEFT JOIN compliance_controls cc ON cc.entity_id = e.id
LEFT JOIN training_records tr ON tr.entity_id = e.id
GROUP BY e.id, e.name;

-- Risk heatmap data
CREATE VIEW risk_heatmap AS
SELECT
    r.entity_id,
    r.inherent_rating AS inherent,
    r.residual_rating AS residual,
    COUNT(*) AS count
FROM risks r
WHERE r.status NOT IN ('CLOSED', 'ACCEPTED')
GROUP BY r.entity_id, r.inherent_rating, r.residual_rating;

-- Compliance status by framework
CREATE VIEW compliance_by_framework AS
SELECT
    cc.entity_id,
    f.code AS framework_code,
    f.name AS framework_name,
    COUNT(*) AS total_controls,
    COUNT(*) FILTER (WHERE cc.status = 'COMPLIANT') AS compliant,
    COUNT(*) FILTER (WHERE cc.status = 'PARTIAL') AS partial,
    COUNT(*) FILTER (WHERE cc.status = 'NON_COMPLIANT') AS non_compliant,
    COUNT(*) FILTER (WHERE cc.status = 'NOT_APPLICABLE') AS not_applicable,
    COUNT(*) FILTER (WHERE cc.status = 'NOT_ASSESSED') AS not_assessed,
    ROUND(
        COUNT(*) FILTER (WHERE cc.status = 'COMPLIANT') * 100.0 /
        NULLIF(COUNT(*) FILTER (WHERE cc.status != 'NOT_APPLICABLE'), 0), 2
    ) AS compliance_percentage
FROM compliance_controls cc
JOIN frameworks f ON f.id = cc.framework_id
GROUP BY cc.entity_id, f.code, f.name;

-- ============================================================================
-- INITIAL DATA: DEFAULT ROLES
-- ============================================================================

INSERT INTO roles (code, name, description, line_of_defense, is_system) VALUES
('CISO', 'Chief Information Security Officer', 'Overall cybersecurity strategy and governance', 'SECOND', true),
('CIO', 'Chief Information Officer', 'IT strategy and operations', 'FIRST', true),
('CRO', 'Chief Risk Officer', 'Enterprise risk management', 'SECOND', true),
('CITO', 'Chief Information Technology Officer', 'Technology infrastructure and operations', 'FIRST', true),
('CIRT_LEAD', 'Cyber Incident Response Team Lead', 'Lead incident response activities', 'FIRST', true),
('CIRT_COORDINATOR', 'Cyber Incident Response Team Coordinator', 'Coordinate incident response', 'FIRST', true),
('CIRT_MEMBER', 'Cyber Incident Response Team Member', 'Execute incident response tasks', 'FIRST', true),
('ASSET_OWNER', 'Asset Owner', 'Accountable for asset security and compliance', 'FIRST', true),
('ASSET_CUSTODIAN', 'Asset Custodian', 'Day-to-day asset management', 'FIRST', true),
('RISK_OWNER', 'Risk Owner', 'Accountable for risk treatment', 'FIRST', true),
('COMPLIANCE_OFFICER', 'Compliance Officer', 'Regulatory compliance monitoring', 'SECOND', true),
('INTERNAL_AUDITOR', 'Internal Auditor', 'Independent assurance', 'THIRD', true),
('VENDOR_MANAGER', 'Vendor Manager', 'Third-party risk management', 'FIRST', true),
('SECURITY_ANALYST', 'Security Analyst', 'Security monitoring and analysis', 'FIRST', true),
('IT_OPERATIONS', 'IT Operations', 'Infrastructure operations', 'FIRST', true),
('BOARD_MEMBER', 'Board Member', 'Governance oversight', 'THIRD', true),
('CEO_MD', 'CEO / Managing Director', 'Executive leadership', 'THIRD', true),
('PRIVACY_OFFICER', 'Data Privacy Officer', 'Data protection and privacy', 'SECOND', true),
('BCP_COORDINATOR', 'BCP/DRP Coordinator', 'Business continuity management', 'FIRST', true),
('TRAINING_COORDINATOR', 'Training Coordinator', 'Security awareness and training', 'FIRST', true)
ON CONFLICT (code) DO NOTHING;

-- ============================================================================
-- INITIAL DATA: DEFAULT PERMISSIONS
-- ============================================================================

INSERT INTO permissions (resource, action, scope, description) VALUES
-- Assessment permissions
('assessment', 'create', 'ENTITY', 'Create new assessments'),
('assessment', 'read', 'ENTITY', 'View assessments'),
('assessment', 'update', 'ENTITY', 'Update assessments'),
('assessment', 'delete', 'ENTITY', 'Delete assessments'),
('assessment', 'submit', 'ENTITY', 'Submit assessment for review'),
('assessment', 'approve', 'ENTITY', 'Approve assessment'),
('assessment', 'export', 'ENTITY', 'Export assessment reports'),

-- Asset permissions
('asset', 'create', 'ENTITY', 'Create assets'),
('asset', 'read', 'ENTITY', 'View assets'),
('asset', 'update', 'ENTITY', 'Update assets'),
('asset', 'delete', 'ENTITY', 'Delete assets'),
('asset', 'import', 'ENTITY', 'Bulk import assets'),
('asset', 'review', 'ENTITY', 'Conduct inventory reviews'),

-- Risk permissions
('risk', 'create', 'ENTITY', 'Create risks'),
('risk', 'read', 'ENTITY', 'View risks'),
('risk', 'update', 'ENTITY', 'Update risks'),
('risk', 'delete', 'ENTITY', 'Delete risks'),
('risk', 'treat', 'ENTITY', 'Manage risk treatments'),
('risk', 'accept', 'ENTITY', 'Accept residual risk'),

-- Incident permissions
('incident', 'create', 'ENTITY', 'Create incidents'),
('incident', 'read', 'ENTITY', 'View incidents'),
('incident', 'update', 'ENTITY', 'Update incidents'),
('incident', 'triage', 'ENTITY', 'Triage incidents'),
('incident', 'assign', 'ENTITY', 'Assign incidents'),
('incident', 'contain', 'ENTITY', 'Execute containment'),
('incident', 'communicate', 'ENTITY', 'Send incident communications'),
('incident', 'close', 'ENTITY', 'Close incidents'),
('incident', 'pir', 'ENTITY', 'Conduct post-incident reviews'),

-- Vendor permissions
('vendor', 'create', 'ENTITY', 'Create vendors'),
('vendor', 'read', 'ENTITY', 'View vendors'),
('vendor', 'update', 'ENTITY', 'Update vendors'),
('vendor', 'assess', 'ENTITY', 'Conduct vendor assessments'),
('vendor', 'monitor', 'ENTITY', 'Monitor vendor SLAs'),

-- Compliance permissions
('compliance', 'create', 'ENTITY', 'Create compliance controls'),
('compliance', 'read', 'ENTITY', 'View compliance status'),
('compliance', 'update', 'ENTITY', 'Update compliance controls'),
('compliance', 'test', 'ENTITY', 'Execute control testing'),
('compliance', 'remediate', 'ENTITY', 'Manage non-compliance remediation'),

-- Document permissions
('document', 'create', 'ENTITY', 'Create documents'),
('document', 'read', 'ENTITY', 'View documents'),
('document', 'update', 'ENTITY', 'Update documents'),
('document', 'approve', 'ENTITY', 'Approve documents'),
('document', 'acknowledge', 'ENTITY', 'Acknowledge documents'),

-- User management
('user', 'create', 'ENTITY', 'Create users'),
('user', 'read', 'ENTITY', 'View users'),
('user', 'update', 'ENTITY', 'Update users'),
('user', 'assign_role', 'ENTITY', 'Assign roles to users'),

-- Reporting
('report', 'generate', 'ENTITY', 'Generate reports'),
('report', 'read', 'ENTITY', 'View reports'),
('report', 'export', 'ENTITY', 'Export reports'),

-- Settings
('settings', 'read', 'ENTITY', 'View settings'),
('settings', 'update', 'ENTITY', 'Update settings'),

-- System admin
('system', 'admin', 'GLOBAL', 'System administration')
ON CONFLICT (resource, action, scope) DO NOTHING;

-- ============================================================================
-- DEFAULT ROLE-PERMISSION MAPPINGS
-- ============================================================================

-- CISO: Full access to security functions
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'CISO' AND p.resource IN ('assessment', 'asset', 'risk', 'incident', 'vendor', 'compliance', 'document', 'report')
ON CONFLICT DO NOTHING;

-- CIO: IT operations focus
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'CIO' AND p.resource IN ('asset', 'incident', 'vendor', 'document', 'report')
AND p.action IN ('read', 'create', 'update')
ON CONFLICT DO NOTHING;

-- CRO: Risk focus
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'CRO' AND p.resource IN ('risk', 'vendor', 'compliance', 'report')
AND p.action IN ('read', 'create', 'update', 'treat', 'accept')
ON CONFLICT DO NOTHING;

-- Internal Auditor: Read-only + audit functions
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'INTERNAL_AUDITOR' AND p.resource IN ('assessment', 'asset', 'risk', 'incident', 'vendor', 'compliance', 'document', 'report')
AND p.action IN ('read', 'export')
ON CONFLICT DO NOTHING;

-- Asset Owner: Own assets + related risks
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'ASSET_OWNER' AND p.resource IN ('asset', 'risk', 'incident', 'document')
AND p.action IN ('read', 'update')
ON CONFLICT DO NOTHING;

-- Security Analyst: Incident + monitoring
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'SECURITY_ANALYST' AND p.resource IN ('incident', 'asset', 'risk')
AND p.action IN ('read', 'create', 'update', 'triage', 'contain')
ON CONFLICT DO NOTHING;

-- Vendor Manager
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r, permissions p
WHERE r.code = 'VENDOR_MANAGER' AND p.resource IN ('vendor', 'asset', 'risk', 'document')
AND p.action IN ('read', 'create', 'update', 'assess', 'monitor')
ON CONFLICT DO NOTHING;

-- ============================================================================
-- GRANTS
-- ============================================================================

-- Grant usage on sequences (if any)
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_role;

-- Note: Create application_role and assign appropriate grants in deployment

-- ============================================================================
-- END OF SCHEMA
-- ============================================================================