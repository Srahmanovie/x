# Software Requirements Specification (SRS)
## Bangladesh Bank Cybersecurity Compliance & Assessment Platform

**Version:** 1.0  
**Date:** 2026-12-17  
**Classification:** Confidential - Internal Use Only

---

## 1. Introduction

### 1.1 Purpose
This document specifies the requirements for a **Cybersecurity Compliance & Assessment Platform** designed to help Banks, Financial Institutions (FIs), Mobile Financial Service Providers (MFSPs), Payment Service Providers (PSPs), Payment System Operators (PSOs), and White Label ATM/Merchant Acquirers (WLAMAs) regulated by Bangladesh Bank achieve and maintain compliance with:

1. **Cybersecurity Framework for Banks and Financial Institutions** (Bangladesh Bank, Version 1.0, 2026) — herein "CSF 2026"
2. **Guideline on ICT Security, Version 4.0** (Bangladesh Bank, 2023) — herein "ICT v4"

### 1.2 Scope
The platform provides automated self-assessment, continuous compliance monitoring, risk management, incident response coordination, and regulatory reporting capabilities aligned with the **7 Functions** and **40+ Categories** of CSF 2026 and the **14 Chapters** of ICT v4.

### 1.3 Definitions & Abbreviations
| Term | Definition |
|------|------------|
| **CSF 2026** | Cybersecurity Framework Version 1.0 (2026), Bangladesh Bank |
| **ICT v4** | Guideline on ICT Security Version 4.0 (2023), Bangladesh Bank |
| **NIST CSF** | NIST Cybersecurity Framework (reference standard) |
| **CIRT** | Cyber Incident Response Team |
| **CISO** | Chief Information Security Officer |
| **ICTRMF** | ICT Risk Management Framework |
| **KRI** | Key Risk Indicator |
| **UAT** | User Acceptance Testing |
| **UVT** | User Verification Testing |
| **VAPT** | Vulnerability Assessment and Penetration Testing |
| **SLA** | Service Level Agreement |
| **BCP/DRP** | Business Continuity Plan / Disaster Recovery Plan |

### 1.4 References
- NIST Cybersecurity Framework v1.1 / v2.0
- ISO/IEC 27001:2022
- Bangladesh Bank ICT Security Guidelines v1.0–v4.0
- PCI DSS v4.0 (for payment entities)
- GDPR / Bangladesh Data Protection Act 2023

---

## 2. System Architecture

### 2.1 High-Level Architecture
```
┌─────────────────────────────────────────────────────────────────┐
│                      PRESENTATION LAYER                         │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌───────────┐  │
│  │ CISO/InfoSec│ │  CIO/CTO    │ │  Board/     │ │  Auditor  │  │
│  │   Dashboard │ │  Dashboard  │ │  Mgmt View  │ │  Portal   │  │
│  └──────┬──────┘ └──────┬──────┘ └──────┬──────┘ └─────┬─────┘  │
└─────────┼──────────────┼──────────────┼─────────────┼─────────┘
          │              │              │             │
┌─────────▼──────────────▼──────────────▼─────────────▼─────────┐
│                       API GATEWAY / BFF                         │
│              (Authentication, Rate Limiting, Routing)           │
└──────────────────────────┬──────────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────────┐
│                      APPLICATION SERVICES                        │
│  ┌────────────┐ ┌────────────┐ ┌────────────┐ ┌──────────────┐  │
│  │ Assessment │ │   Risk     │ │  Incident  │ │  Compliance  │  │
│  │  Engine    │ │  Manager   │ │  Response  │ │  Tracker     │  │
│  └────────────┘ └────────────┘ └────────────┘ └──────────────┘  │
│  ┌────────────┐ ┌────────────┐ ┌────────────┐ ┌──────────────┐  │
│  │   Asset    │ │  Vendor    │ │  Reporting │ │  Workflow    │  │
│  │ Registry   │ │  Risk      │ │  Engine    │ │  Engine      │  │
│  └────────────┘ └────────────┘ └────────────┘ └──────────────┘  │
└──────────────────────────┬──────────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────────┐
│                         DATA LAYER                                │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌────────────┐ │
│  │ PostgreSQL  │ │  Redis      │ │  Elasticsearch│ │ Object    │ │
│  │ (Primary)   │ │  (Cache/    │ │  (Logs/     │ │ Storage   │ │
│  │             │ │   Sessions) │ │   Search)   │ │ (Evidence) │ │
│  └─────────────┘ └─────────────┘ └─────────────┘ └────────────┘ │
└──────────────────────────────────────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────────┐
│                    INTEGRATION LAYER                              │
│  SIEM │ Vuln Scanners │ ITAM │ GRC │ AD/LDAP │ Email │ Webhooks │
└──────────────────────────────────────────────────────────────────┘
```

### 2.2 Technology Stack
| Layer | Technology | Justification |
|-------|------------|---------------|
| **API** | FastAPI (Python 3.11+) | Async, OpenAPI native, type safety |
| **Frontend** | React 18 + TypeScript + Tailwind | Component-based, role-based UI |
| **Database** | PostgreSQL 15+ | ACID, JSONB, row-level security |
| **Cache/Queue** | Redis 7 + Celery | Distributed tasks, caching |
| **Search** | Elasticsearch 8 | Full-text search on evidence/logs |
| **Auth** | Keycloak / OAuth2/OIDC | SSO, RBAC, MFA support |
| **Deployment** | Kubernetes (EKS/GKE/AKS) | Scalable, cloud-agnostic |
| **Observability** | Prometheus + Grafana + Jaeger | Metrics, tracing, alerting |

### 2.3 Deployment Models
- **SaaS (Multi-tenant)**: Hosted by Bangladesh Bank or approved MSSP
- **On-Premises**: For entities with data sovereignty requirements
- **Hybrid**: Core on-prem, reporting/analytics in cloud

---

## 3. Functional Requirements

### 3.1 Module 1: Framework Self-Assessment Engine

#### 3.1.1 CSF 2026 Assessment (FR-ASSESS-001 to FR-ASSESS-015)

| ID | Requirement | Priority | CSF 2026 Reference |
|----|-------------|----------|-------------------|
| FR-ASSESS-001 | Load CSF 2026 framework structure (7 Functions, 40+ Categories, 200+ Subcategories) as configurable data | Must | Ch 1.5 |
| FR-ASSESS-002 | Support **Current Profile** assessment (as-is maturity per subcategory) | Must | Ch 2.6 |
| FR-ASSESS-003 | Support **Target Profile** definition (desired maturity tier per subcategory) | Must | Ch 2.6 |
| FR-ASSESS-004 | Implement **NIST Tier Scoring** (Tier 1: Partial → Tier 4: Adaptive) per Function & Category | Must | Ch 2.6 |
| FR-ASSESS-005 | Map each subcategory to **Informative References** (ISO 27001, NIST 800-53, ICT v4 controls) | Must | Ch 1.5.1 |
| FR-ASSESS-006 | Evidence attachment per subcategory (documents, screenshots, scan results, policies) | Must | Ch 2.6 |
| FR-ASSESS-007 | Automated evidence validation (expiry dates, document completeness checks) | Should | Ch 2.6 |
| FR-ASSESS-008 | **Gap Analysis** report: Current vs Target profile with remediation prioritization | Must | Ch 2.6 |
| FR-ASSESS-009 | **Maturity Trend Dashboard**: Historical scoring per function/category (quarterly/annual) | Must | Ch 2.6 |
| FR-ASSESS-010 | **Appendix C Checklist** integration: Pre-built assessment questionnaires per category | Must | Appendix C |
| FR-ASSESS-011 | Custom questionnaire builder for organization-specific controls | Should | Ch 2.7 |
| FR-ASSESS-012 | **Peer Benchmarking** (anonymized): Compare maturity against sector averages | Could | Ch 2.6 |
| FR-ASSESS-013 | Assessment workflow: Draft → Review → Approve → Publish (with role-based sign-off) | Must | Ch 2.4 |
| FR-ASSESS-014 | Version control for framework updates (track changes between CSF versions) | Should | Ch 1.6 |
| FR-ASSESS-015 | Export assessment results (PDF, Excel, JSON) for Bangladesh Bank submission | Must | Ch 8 |

#### 3.1.2 ICT v4 Compliance Tracker (FR-ASSESS-016 to FR-ASSESS-030)

| ID | Requirement | Priority | ICT v4 Reference |
|----|-------------|----------|-----------------|
| FR-ASSESS-016 | Load ICT v4 control catalog (14 Chapters, 200+ control statements) | Must | All Chapters |
| FR-ASSESS-017 | Map ICT v4 controls → CSF 2026 subcategories (bidirectional traceability) | Must | Cross-ref |
| FR-ASSESS-018 | Compliance status per control: **Compliant / Partial / Non-Compliant / Not Applicable** | Must | Ch 1.3 |
| FR-ASSESS-019 | **Non-Compliance Tracker**: Auto-create findings with remediation due dates | Must | Ch 1.3 |
| FR-ASSESS-020 | Escalation workflow for overdue remediation (per Ch 1.3.2–1.3.3) | Must | Ch 1.3 |
| FR-ASSESS-021 | **Dispensation Request** workflow for Bangladesh Bank approval | Must | Ch 1.3.3 |
| FR-ASSESS-022 | Control testing schedules (annual, semi-annual, quarterly per criticality) | Must | Ch 2.4 |
| FR-ASSESS-023 | Internal/External Audit tracking with evidence linking | Must | Ch 2.4–2.5 |
| FR-ASSESS-024 | Certification tracking (ISO 27001, PCI DSS, SOC 2) with expiry alerts | Should | Ch 2.6 |
| FR-ASSESS-025 | Insurance/Risk Coverage Fund documentation tracker | Could | Ch 2.7 |
| FR-ASSESS-026 | Regulatory circular tracker (auto-ingest BB circulars, map to affected controls) | Should | Ch 1.6 |
| FR-ASSESS-027 | Board reporting pack generator (quarterly compliance status) | Must | Ch 2.1.1 |
| FR-ASSESS-028 | Control design effectiveness assessment (per Ch 3.2.4) | Must | Ch 3.2.4 |
| FR-ASSESS-029 | Residual risk register after control implementation | Must | Ch 3.3.5 |
| FR-ASSESS-030 | Multi-entity support (group-level rollup with entity-level detail) | Should | Ch 1.1 |

---

### 3.2 Module 2: Asset Inventory & Classification (FR-ASSET-001 to FR-ASSET-020)

| ID | Requirement | Priority | Reference |
|----|-------------|----------|-----------|
| FR-ASSET-001 | **Asset Registry**: CRUD for all ICT assets (HW, SW, Data, Facilities, Personnel, Services) | Must | CSF 3.1.1, ICT 5.1 |
| FR-ASSET-002 | Asset attributes: Model, Location, Serial/UID, Classification, Owner, Custodian, Purpose, Criticality | Must | CSF 3.1.1.1 |
| FR-ASSET-003 | **Classification Schema**: Configurable (Public, Internal, Confidential, Restricted, Top Secret) | Must | CSF 3.1.1.2, ICT 5.1.2 |
| FR-ASSET-004 | Asset labeling (physical/virtual tags) with QR/barcode integration | Should | ICT 5.1.2.1 |
| FR-ASSET-005 | **Software Catalog**: Platforms, applications, versions, licenses, EOL/EOS tracking | Must | CSF 3.1.1.5–6, ICT 5.1.3 |
| FR-ASSET-006 | **External System Catalog**: Third-party, cloud, SaaS, APIs with data flow mapping | Must | CSF 3.1.1.6, ICT 12 |
| FR-ASSET-007 | Criticality scoring algorithm (Business Impact × Threat Likelihood × Vulnerability) | Must | CSF 3.1.1.7 |
| FR-ASSET-008 | Asset dependency mapping (service dependency graph) | Should | CSF 3.1.2.3 |
| FR-ASSET-009 | Automated discovery integration (SCCM, Jamf, Intune, cloud APIs, network scans) | Should | ICT 5.1.2 |
| FR-ASSET-010 | License compliance dashboard (over/under-licensed, true-up tracking) | Must | ICT 5.1.3 |
| FR-ASSET-011 | Asset lifecycle workflows: Procure → Deploy → Maintain → Transfer → Dispose | Must | ICT 5.1.1–5.1.5 |
| FR-ASSET-012 | Secure disposal verification (wipe certificates, physical destruction records) | Must | ICT 5.1.5 |
| FR-ASSET-013 | Portable device policy enforcement (encryption, MDM, geo-fencing) | Must | ICT 5.1.4, 5.12 |
| FR-ASSET-014 | Asset inventory review scheduling with automated reminders | Must | CSF 3.1.1.9 |
| FR-ASSET-015 | Acceptable use policy acknowledgment tracking per asset/user | Should | CSF 3.1.1.11 |
| FR-ASSET-016 | Integration with CMDB/ITAM tools (ServiceNow, BMC, Lansweeper, etc.) | Should | ICT 5.1.2 |
| FR-ASSET-017 | Data asset inventory (databases, files, PII/CHD/PII fields, data owners) | Must | ICT 5.3, 5.9 |
| FR-ASSET-018 | Data flow diagrams (auto-generated from asset dependencies) | Could | ICT 5.3 |
| FR-ASSET-019 | Cloud asset inventory (multi-account, multi-region, resource tagging) | Must | CSF 3.1.7, ICT Ch.7 |
| FR-ASSET-020 | Real-time asset dashboard with criticality heatmap | Must | CSF 3.1.1 |

---

### 3.3 Module 3: Risk Management Dashboard (FR-RISK-001 to FR-RISK-025)

| ID | Requirement | Priority | Reference |
|----|-------------|----------|-----------|
| FR-RISK-001 | **Risk Appetite Statement** management (Board-approved, versioned) | Must | CSF 3.1.3.1, ICT 3.1.3.1 |
| FR-RISK-002 | **Risk Tolerance Matrix** (Impact × Likelihood) with configurable thresholds | Must | ICT 3.1.3.2–3 |
| FR-RISK-003 | **Risk Register**: Asset-linked risks with inherent/residual scoring | Must | CSF 3.1.4, ICT 3.2 |
| FR-RISK-004 | Risk identification workflow (threats, vulnerabilities, scenarios per Ch 3.2.1) | Must | ICT 3.2.1 |
| FR-RISK-005 | **Qualitative & Quantitative Risk Analysis** (per Ch 3.2.2.1) | Must | ICT 3.2.2 |
| FR-RISK-006 | **Risk Scenario Library** (pre-built: ransomware, insider, supply chain, etc.) | Should | ICT 3.2.2.5 |
| FR-RISK-007 | **Business Impact Analysis (BIA)** per critical service (RTO, RPO, MAO) | Must | ICT 3.2.2.4, Ch.9 |
| FR-RISK-008 | **Risk Treatment Plans** (Accept, Mitigate, Transfer, Avoid) with ownership | Must | ICT 3.3.1–3 |
| FR-RISK-009 | **Key Risk Indicators (KRIs)** dashboard with thresholds & trend alerts | Must | ICT 3.1.3.6–7 |
| FR-RISK-010 | Risk heat map (Inherent vs Residual) with drill-down | Must | ICT 3.2.3 |
| FR-RISK-011 | **Control Design Assessment** (per Ch 3.2.4): Design effectiveness rating | Must | ICT 3.2.4 |
| FR-RISK-012 | Control operating effectiveness testing (automated + manual evidence) | Must | ICT 3.3 |
| FR-RISK-013 | Residual risk acceptance workflow (risk owner + CISO + CRO sign-off) | Must | ICT 3.3.5 |
| FR-RISK-014 | **Risk Escalation Matrix** per risk type (Strategic, Operational, Compliance) | Must | ICT 3.4.2 |
| FR-RISK-015 | Central risk event repository (incidents, near-misses, audit findings) | Must | ICT 3.4.3 |
| FR-RISK-016 | Risk reporting: Board, Management, Regulatory (auto-generated) | Must | ICT 3.4.1 |
| FR-RISK-017 | **Third-Party Risk Management** (TPRM): Vendor risk tiers, assessments, monitoring | Must | CSF 3.1.6, ICT Ch.12 |
| FR-RISK-018 | **Cloud Risk Assessment** (shared responsibility model, CSA CCM mapping) | Must | CSF 3.1.7, ICT Ch.7 |
| FR-RISK-019 | **Insider Threat Risk Scoring** (privileged users, behavioral baselines) | Should | CSF 3.1.8 |
| FR-RISK-020 | Risk appetite/tolerance review workflow (annual + trigger-based) | Must | ICT 3.1.3.4 |
| FR-RISK-021 | Risk communication log (stakeholder notifications, consultations) | Should | ICT 3.5 |
| FR-RISK-022 | Integration with GRC platforms (RSA Archer, MetricStream, ServiceNow GRC) | Could | — |
| FR-RISK-023 | Monte Carlo simulation for quantitative risk modeling | Could | ICT 3.2.2.1 |
| FR-RISK-024 | Risk bow-tie analysis visualization (threats → controls → consequences) | Could | — |
| FR-RISK-025 | API for real-time risk posture (for SIEM/SOAR integration) | Should | — |

---

### 3.4 Module 4: Incident Response Manager (FR-IR-001 to FR-IR-020)

| ID | Requirement | Priority | Reference |
|----|-------------|----------|-----------|
| FR-IR-001 | **CIRT Management**: Role definitions (CIML, CIMC, CIRTL, IRTM per Ch 2.5) | Must | CSF 2.5, ICT 6.4 |
| FR-IR-002 | **Incident Playbooks** (per attack type: ransomware, DDoS, APT, insider, fraud) | Must | CSF 6.1, ICT 6.3 |
| FR-IR-003 | Incident intake: Multi-channel (email, portal, SIEM alert, phone, chat) | Must | ICT 4.3 |
| FR-IR-004 | **Severity Classification** (Critical/High/Medium/Low) with SLA matrix | Must | ICT 4.3.2–3 |
| FR-IR-005 | Automated escalation per severity + time-based breach alerts | Must | ICT 4.3.3 |
| FR-IR-006 | **Evidence Collection & Chain of Custody** (digital forensics per Ch 6.6) | Must | ICT 6.6 |
| FR-IR-007 | **Containment → Eradication → Recovery** workflow with checklists | Must | CSF 6.1, ICT 6.3 |
| FR-IR-008 | **Communication Management**: Internal (Board, Mgmt, Staff) + External (BB, LE, Media, Customers) | Must | CSF 6.1.2, 8.1 |
| FR-IR-009 | Media communication control (CIML-only per Ch 2.5 note) | Must | CSF 2.5 |
| FR-IR-010 | **Bangladesh Bank Notification** workflow (auto-generate incident report template) | Must | ICT 4.3.6, CSF 8 |
| FR-IR-011 | Customer notification tracking (per Ch 4.3.7) | Must | ICT 4.3.7 |
| FR-IR-012 | **Post-Incident Review (PIR)** / Lessons Learned (per Ch 8.1.4–5) | Must | CSF 8.1.4–5, ICT 4.4 |
| FR-IR-013 | Root Cause Analysis (5 Whys, Fishbone) templates with action tracking | Must | ICT 4.4.5 |
| FR-IR-014 | **Tabletop Exercise / Drill Scheduler** (quarterly per Ch 2.12, ICT 13) | Must | CSF 2.12, ICT 13 |
| FR-IR-015 | Integration with SIEM/SOAR (auto-create incidents from alerts) | Should | ICT 6.3 |
| FR-IR-016 | Threat Intelligence feed integration (IOC enrichment, TTP mapping) | Should | ICT 6.5 |
| FR-IR-017 | Digital Forensics case management (evidence, timeline, analysis, reports) | Should | ICT 6.6 |
| FR-IR-018 | Social Engineering simulation tracking (phishing, vishing, smishing) | Should | ICT 6.7 |
| FR-IR-019 | Incident metrics dashboard (MTTD, MTTR, recurrence, cost) | Must | CSF 7.1.2 |
| FR-IR-020 | Offline/air-gapped incident response capability (export playbooks) | Could | — |

---

### 3.5 Module 5: Vendor/Supply Chain Risk Management (FR-VENDOR-001 to FR-VENDOR-015)

| ID | Requirement | Priority | Reference |
|----|-------------|----------|-----------|
| FR-VENDOR-001 | **Vendor Registry**: Tier classification (Critical/High/Medium/Low) | Must | CSF 3.1.6, ICT 12.1 |
| FR-VENDOR-002 | **Vendor Risk Assessment** questionnaires (SIG Lite, custom, CSF-aligned) | Must | CSF 2.10, ICT 12.4 |
| FR-VENDOR-003 | **Due Diligence Workflow**: Onboarding → Assessment → Contract → Monitor → Offboard | Must | ICT 12.1–12.6 |
| FR-VENDOR-004 | **SLA/KPI Tracking** per vendor (uptime, response time, security commitments) | Must | ICT 12.2 |
| FR-VENDOR-005 | **Fourth-Party Risk** (sub-contractor) visibility and assessment | Should | ICT 12.1 |
| FR-VENDOR-006 | **Cross-Border Support** tracking (data residency, regulatory approvals) | Must | ICT 12.5 |
| FR-VENDOR-007 | Continuous monitoring: Security ratings, breach monitoring, cert expiry | Should | ICT 12.6 |
| FR-VENDOR-008 | **Contract Management**: Security clauses, right-to-audit, termination | Must | ICT 12.2 |
| FR-VENDOR-009 | Vendor offboarding checklist (access revocation, data return/destruction) | Must | ICT 12.1 |
| FR-VENDOR-010 | **Vendor Performance Dashboard** (risk score, SLA compliance, incidents) | Must | ICT 12.3 |
| FR-VENDOR-011 | Concentration risk analysis (single vendor dependency) | Should | ICT 12.3 |
| FR-VENDOR-012 | Integration with procurement/ERP systems | Could | — |
| FR-VENDOR-013 | Automated reassessment triggers (contract renewal, incident, regulation change) | Should | — |
| FR-VENDOR-014 | Vendor portal for self-assessment submission & evidence upload | Could | — |
| FR-VENDOR-015 | Supply chain attack scenario modeling (SolarWinds-style) | Could | CSF 2.10 |

---

### 3.6 Module 6: Reporting & Audit Engine (FR-REPORT-001 to FR-REPORT-015)

| ID | Requirement | Priority | Reference |
|----|-------------|----------|-----------|
| FR-REPORT-001 | **Bangladesh Bank Regulatory Reports** (auto-generated per Ch 8 templates) | Must | CSF Ch.8 |
| FR-REPORT-002 | **Board/Management Dashboards** (real-time: maturity, risk, incidents, compliance) | Must | CSF 2.4, ICT 2.1.1 |
| FR-REPORT-003 | **Audit Workpapers** generator (evidence mapping to controls for internal/external audit) | Must | ICT 2.4–2.5 |
| FR-REPORT-004 | **Compliance Heatmap** (Function/Chapter × Entity × Status) | Must | — |
| FR-REPORT-005 | **Trend Analysis** (maturity, risk posture, incident frequency, remediation aging) | Must | CSF 7.1.2 |
| FR-REPORT-006 | **KPI/KRI Scorecards** (customizable per role) | Must | ICT 3.1.3.6, CSF 7.1.2 |
| FR-REPORT-007 | **Gap Remediation Tracker** (status, owner, due date, evidence, approval) | Must | CSF 2.6, ICT 1.3 |
| FR-REPORT-008 | **Attestation Reports** (CISO sign-off, CEO/MD certification) | Must | ICT 2.1.1 |
| FR-REPORT-009 | **Ad-hoc Query Builder** (drag-drop report designer) | Should | — |
| FR-REPORT-010 | **Scheduled Report Distribution** (email, portal, API webhook) | Must | — |
| FR-REPORT-011 | **Data Export** (CSV, Excel, PDF, JSON, PowerBI/Tableau connector) | Must | — |
| FR-REPORT-012 | **Regulatory Change Impact Report** (new circular → affected controls → gaps) | Should | CSF 1.6 |
| FR-REPORT-013 | **Peer Benchmark Report** (anonymized sector comparison) | Could | CSF 2.6 |
| FR-REPORT-014 | **Audit Trail** (immutable log of all assessment changes, approvals, evidence) | Must | ICT 2.4 |
| FR-REPORT-015 | **Digital Signature** support for report certification | Should | — |

---

### 3.7 Module 7: Workflow & Administration (FR-WF-001 to FR-WF-020)

| ID | Requirement | Priority | Reference |
|----|-------------|----------|-----------|
| FR-WF-001 | **Role-Based Access Control (RBAC)**: 20+ predefined roles (CISO, CIO, CRO, Auditor, Asset Owner, etc.) | Must | CSF 1.3, ICT 2.1 |
| FR-WF-002 | **Three Lines of Defense** role mapping (L1: Business, L2: Risk/Compliance, L3: Audit) | Must | CSF 3.1.3.3 |
| FR-WF-003 | **Approval Workflows** (configurable: sequential, parallel, conditional) | Must | CSF 2.7 |
| FR-WF-004 | **Task Management** (My Tasks, Delegation, Escalation, SLA tracking) | Must | — |
| FR-WF-005 | **Notification Engine** (email, SMS, in-app, Teams/Slack, webhook) | Must | — |
| FR-WF-006 | **Calendar Integration** (Outlook/Google) for reviews, assessments, drills | Should | — |
| FR-WF-007 | **Document Management** (versioning, approval, expiry, classification) | Must | CSF 2.7 |
| FR-WF-008 | **Policy Library** (centralized, searchable, acknowledgement tracking) | Must | CSF 2.7, ICT 2.2 |
| FR-WF-009 | **Training Management** (course catalog, completion tracking, certifications per Ch 2.12) | Must | CSF 2.12, ICT 13 |
| FR-WF-010 | **Emergency Contact Directory** (pocket card generator per Ch 2.5) | Must | CSF 2.5 |
| FR-WF-011 | **Multi-Entity/Group Support** (holding company → subsidiaries → branches) | Should | CSF 1.1 |
| FR-WF-012 | **Localization** (English, Bengali) with RTL support | Should | — |
| FR-WF-013 | **API Framework** (REST + GraphQL) for all modules | Must | — |
| FR-WF-014 | **Webhook System** (event-driven integrations) | Should | — |
| FR-WF-015 | **Audit Logging** (immutable, tamper-evident, 7-year retention) | Must | ICT 5.17 |
| FR-WF-016 | **Data Retention & Archival** policies per data class | Must | ICT 5.3 |
| FR-WF-017 | **Backup & Recovery** verification (automated restore testing) | Must | ICT 9.2 |
| FR-WF-018 | **High Availability / DR** (RTO < 4hr, RPO < 1hr) | Must | ICT 9.2 |
| FR-WF-019 | **Penetration Testing** of platform itself (annual, third-party) | Must | ICT 6.2 |
| FR-WF-020 | **Vulnerability Management** for platform (patch SLAs, scanning) | Must | ICT 5.11, 6.1 |

---

## 4. Non-Functional Requirements

### 4.1 Performance
| Metric | Target |
|--------|--------|
| API Response Time (p95) | < 500ms |
| Dashboard Load Time | < 3s |
| Assessment Save (200+ subcategories) | < 2s |
| Report Generation (PDF, 100 pages) | < 30s |
| Concurrent Users | 500+ per entity |
| Bulk Import (10k assets) | < 5min |

### 4.2 Security
| Requirement | Standard |
|-------------|----------|
| Encryption at Rest | AES-256 |
| Encryption in Transit | TLS 1.3 |
| Authentication | MFA mandatory (TOTP, FIDO2, Push) |
| Session Management | JWT (15min access, 24hr refresh) |
| Password Policy | NIST 800-63B |
| Data Classification | Per CSF 3.1.1.2 |
| Penetration Testing | Annual third-party |
| Vulnerability Scanning | Continuous (SAST/DAST/SCA) |
| Audit Log Integrity | Hash-chained, WORM storage |
| Privacy | Data minimization, purpose limitation |

### 4.3 Availability & Reliability
| Metric | Target |
|--------|--------|
| Uptime (SaaS) | 99.9% |
| RTO | < 4 hours |
| RPO | < 1 hour |
| Backup Frequency | Daily (incremental), Weekly (full) |
| DR Test Frequency | Semi-annual |

### 4.4 Compliance & Auditability
- **SOC 2 Type II** ready
- **ISO 27001** aligned controls
- **Immutable audit trail** for all compliance-critical actions
- **Data sovereignty** options (BD-only data centers for on-prem/hybrid)
- **Regulatory reporting** formats per Bangladesh Bank specifications

### 4.5 Usability & Accessibility
- **WCAG 2.1 AA** compliance
- **Responsive design** (desktop, tablet, mobile for executive dashboards)
- **Bengali language** support (full UI + reports)
- **Role-based UI** (progressive disclosure)
- **Keyboard navigation** & screen reader support

---

## 5. Data Model (Logical)

### 5.1 Core Entities
```sql
-- Framework Structure
Framework (id, code, name, version, regulator, effective_date, status)
Function (id, framework_id, code, name, description, display_order)
Category (id, function_id, code, name, description, display_order)
Subcategory (id, category_id, code, statement, informative_refs, maturity_criteria)
Control (id, source_framework, source_chapter, control_id, statement, criticality)

-- Assessment
Assessment (id, entity_id, framework_id, type, status, period_start, period_end, assessor_id, approver_id, created_at)
AssessmentResponse (id, assessment_id, subcategory_id, current_tier, target_tier, evidence_refs, notes, assessed_at)
Gap (id, assessment_id, subcategory_id, severity, description, remediation_plan, owner_id, due_date, status)

-- Assets
Asset (id, entity_id, asset_tag, name, type, classification, criticality, location, owner_id, custodian_id, purchase_date, eol_date, status)
AssetDependency (id, source_asset_id, target_asset_id, dependency_type)
SoftwareAsset (id, asset_id, vendor, product, version, license_type, license_count, license_key, eos_date)
DataAsset (id, asset_id, data_classification, pii_flag, retention_period, data_owner_id)

-- Risk
RiskAppetite (id, entity_id, version, statement, approved_by, approved_at, effective_from, effective_to)
RiskToleranceMatrix (id, risk_appetite_id, impact_level, likelihood_level, risk_rating, action_required)
Risk (id, entity_id, asset_id, title, description, category, threat_source, vulnerability, inherent_impact, inherent_likelihood, inherent_rating, residual_impact, residual_likelihood, residual_rating, status, owner_id, treatment_strategy)
RiskTreatment (id, risk_id, action, owner_id, due_date, status, evidence_refs)
KRI (id, risk_id, name, metric_type, threshold_green, threshold_yellow, threshold_red, current_value, last_measured, frequency)
RiskScenario (id, title, description, threat_actor, attack_vector, impact_description, likelihood_rating, mitre_attack_refs)

-- Incidents
Incident (id, entity_id, title, description, severity, status, detected_at, reported_at, source, reporter_id, assigned_to_id, ciid_id)
IncidentTimeline (id, incident_id, event_time, event_type, description, actor_id, evidence_refs)
IncidentCommunication (id, incident_id, recipient_type, recipient_id, channel, subject, body, sent_at, status)
IncidentPlaybook (id, name, trigger_conditions, steps_json, version, owner_id)
PostIncidentReview (id, incident_id, root_cause, lessons_learned, corrective_actions, preventive_actions, reviewer_id, reviewed_at)

-- Vendors
Vendor (id, entity_id, name, tier, status, contract_start, contract_end, contract_value, data_access_level, business_criticality)
VendorAssessment (id, vendor_id, questionnaire_id, status, assessor_id, assessed_at, overall_score, next_due_date)
VendorSLA (id, vendor_id, metric_name, target_value, measurement_frequency, current_value, last_measured, status)
VendorIncident (id, vendor_id, incident_id, impact_assessment, notification_date, resolution_date)

-- Compliance
ComplianceControl (id, entity_id, framework_id, control_ref, statement, chapter, status, evidence_refs, last_tested, next_test_due, owner_id)
NonCompliance (id, compliance_control_id, finding_ref, description, severity, root_cause, remediation_plan, owner_id, due_date, status, dispensation_requested, dispensation_approved)
Audit (id, entity_id, type, scope, auditor, planned_start, planned_end, actual_start, actual_end, status, report_ref)
AuditFinding (id, audit_id, control_id, finding_ref, description, severity, recommendation, management_response, target_date, status)

-- Workflow
WorkflowInstance (id, workflow_def_id, entity_id, subject_id, subject_type, status, current_step, initiated_by, initiated_at)
Task (id, workflow_instance_id, name, assignee_id, role, status, due_date, completed_at, sla_breach_at)
Notification (id, recipient_id, channel, subject, body, priority, sent_at, read_at)
Document (id, entity_id, title, type, classification, version, content_ref, status, approved_by, approved_at, expiry_date)
TrainingRecord (id, user_id, course_id, completion_date, expiry_date, certificate_ref, status)

-- Users & RBAC
User (id, entity_id, employee_id, email, full_name, phone, department, designation, status, mfa_enabled)
Role (id, code, name, description, line_of_defense)
Permission (id, resource, action, scope)
UserRole (id, user_id, role_id, entity_id, granted_by, granted_at, expires_at)
Entity (id, parent_id, name, type, regulator, license_number, contact_email, address, timezone)
```

---

## 6. API Specification (Key Endpoints)

### 6.1 Assessment API
```
GET    /api/v1/frameworks/{framework_id}/structure           # Full framework tree
POST   /api/v1/assessments                                   # Create assessment
GET    /api/v1/assessments/{id}                              # Get assessment with responses
PUT    /api/v1/assessments/{id}/responses                    # Bulk upsert responses
POST   /api/v1/assessments/{id}/submit                       # Submit for review
POST   /api/v1/assessments/{id}/approve                      # Approve assessment
GET    /api/v1/assessments/{id}/gaps                         # Gap analysis report
GET    /api/v1/assessments/{id}/maturity-trend               # Historical trends
POST   /api/v1/assessments/{id}/export                       # Export (PDF/Excel/JSON)
```

### 6.2 Asset API
```
GET    /api/v1/assets                                        # List with filters
POST   /api/v1/assets                                        # Create asset
GET    /api/v1/assets/{id}                                   # Get asset details
PUT    /api/v1/assets/{id}                                   # Update asset
DELETE /api/v1/assets/{id}                                   # Soft delete
GET    /api/v1/assets/{id}/dependencies                      # Dependency graph
POST   /api/v1/assets/bulk-import                            # CSV/Excel import
GET    /api/v1/assets/dashboard/summary                      # Criticality heatmap
```

### 6.3 Risk API
```
GET    /api/v1/risks                                         # List with filters
POST   /api/v1/risks                                         # Create risk
GET    /api/v1/risks/{id}                                    # Get risk with treatments
PUT    /api/v1/risks/{id}                                    # Update risk
POST   /api/v1/risks/{id}/treatments                         # Add treatment
GET    /api/v1/risks/heatmap                                 # Inherent vs Residual
GET    /api/v1/kris                                          # KRI dashboard
GET    /api/v1/risk-appetite/current                         # Current appetite statement
POST   /api/v1/risk-scenarios                                # Create scenario
```

### 6.4 Incident API
```
GET    /api/v1/incidents                                     # List with filters
POST   /api/v1/incidents                                     # Create incident
GET    /api/v1/incidents/{id}                                # Get incident with timeline
PUT    /api/v1/incidents/{id}                                # Update incident
POST   /api/v1/incidents/{id}/timeline                       # Add timeline event
POST   /api/v1/incidents/{id}/communications                 # Send communication
POST   /api/v1/incidents/{id}/contain                        # Mark contained
POST   /api/v1/incidents/{id}/resolve                        # Mark resolved
POST   /api/v1/incidents/{id}/pir                            # Create PIR
GET    /api/v1/incidents/{id}/evidence                       # Evidence chain
GET    /api/v1/playbooks                                     # List playbooks
POST   /api/v1/playbooks/{id}/execute                        # Execute playbook
```

### 6.5 Reporting API
```
GET    /api/v1/reports/templates                             # List templates
POST   /api/v1/reports/generate                              # Generate report
GET    /api/v1/reports/{id}/status                           # Generation status
GET    /api/v1/reports/{id}/download                         # Download file
GET    /api/v1/dashboards/{dashboard_id}/data                # Dashboard widgets data
POST   /api/v1/dashboards                                    # Create custom dashboard
```

---

## 7. UI/UX Specification

### 7.1 Role-Based Dashboards

| Role | Primary Dashboard | Key Widgets |
|------|-------------------|-------------|
| **CISO** | Cybersecurity Posture | Maturity radar, Top risks, Open incidents, Compliance %, Upcoming assessments |
| **CIO/CTO** | ICT Governance | Asset health, Project risks, Vendor SLA, Capacity, Change success rate |
| **CRO** | Risk Overview | Risk heatmap, KRIs, Risk appetite utilization, Treatment progress |
| **CEO/MD** | Executive Summary | Maturity trend, Critical incidents, Regulatory compliance, Budget vs Actual |
| **Board/Audit Committee** | Governance View | Compliance attestation, Audit findings, Remediation aging, Peer benchmark |
| **Internal Auditor** | Audit Workbench | Open findings, Testing schedule, Evidence requests, Workpaper index |
| **Asset Owner** | My Assets | Asset list, Criticality, Open risks, Patch status, Review due dates |
| **Vendor Manager** | Vendor Portal | Vendor risk scores, SLA compliance, Assessment due, Contract renewals |

### 7.2 Key User Flows

#### Flow 1: Quarterly Self-Assessment
```
1. CISO initiates assessment → Selects framework (CSF 2026) + period
2. System loads subcategories → Pre-populates previous responses
3. Assessors (per category) receive tasks → Enter current/target tier + evidence
4. Category reviewers validate → Approve/Request changes
5. CISO reviews consolidated view → Submits for final approval
6. CEO/MD approves → System generates Board pack + BB submission package
7. Auto-schedule next assessment + gap remediation tracking
```

#### Flow 2: Incident Response
```
1. Alert received (SIEM/Email/Phone) → Auto-create incident draft
2. CIRTL triages → Assigns severity → Notifies CIRT per playbook
3. Playbook executes → Tasks assigned to IRTM with SLAs
4. Timeline auto-captured → Evidence uploaded with chain of custody
5. Containment → Eradication → Recovery checkpoints
6. CIML notified if Critical → Media/comms controlled
7. BB notification auto-drafted → Sent within regulatory timeline
8. Resolution → PIR scheduled → Lessons learned → Control updates
```

#### Flow 3: Vendor Onboarding
```
1. Business requests vendor → Procurement creates vendor record
2. Auto-tier assignment (Critical/High/Medium/Low) based on data access
3. Questionnaire selected → Sent to vendor (portal/email)
4. Vendor submits → Auto-scored + Assessor reviews
4. Risk accepted/mitigated → Contract with security clauses
5. SLA configured → Continuous monitoring enabled
6. Annual reassessment scheduled → Offboarding workflow on exit
```

---

## 8. Integration Requirements

### 8.1 Mandatory Integrations
| System | Purpose | Protocol |
|--------|---------|----------|
| **SIEM** (Splunk, QRadar, Sentinel) | Incident auto-creation, log enrichment | REST/Webhook, Syslog |
| **Vulnerability Scanner** (Qualys, Tenable, Rapid7) | Asset vuln data, compliance evidence | REST API, Scheduled export |
| **ITAM/CMDB** (ServiceNow, BMC, Lansweeper) | Asset sync, dependency mapping | REST API, MID Server |
| **Identity Provider** (AD, Azure AD, Okta, Keycloak) | SSO, RBAC, user provisioning | SAML/OIDC/SCIM |
| **Email/SMS Gateway** | Notifications, alerts, comms | SMTP, Twilio, SendGrid |
| **GRC Platform** (if existing) | Bidirectional control/finding sync | REST API |

### 8.2 Recommended Integrations
| System | Purpose |
|--------|---------|
| **Threat Intel Platforms** (MISP, TAXII, commercial feeds) | IOC enrichment, TTP mapping |
| **SOAR** (Cortex XSOAR, Splunk SOAR, Siemplify) | Automated response playbooks |
| **Forensics Tools** (EnCase, FTK, Velociraptor) | Evidence collection |
| **Cloud Providers** (AWS, Azure, GCP APIs) | Cloud asset inventory, config compliance |
| **BI Tools** (PowerBI, Tableau, Metabase) | Advanced analytics |
| **Document Management** (SharePoint, Confluence, Alfresco) | Policy/evidence storage |
| **Project Management** (Jira, Azure DevOps) | Remediation task tracking |

### 8.3 Bangladesh Bank Specific
- **BB Reporting Portal API** (when available) for automated submissions
- **BB Circular Feed** (RSS/API) for regulatory change tracking
- **National CERT** integration for threat sharing

---

## 9. Implementation Phases

### Phase 1: Foundation (Months 1-3)
- [ ] Core platform: Auth, RBAC, Entity management, Audit logging
- [ ] Framework Engine: CSF 2026 + ICT v4 data models, loading
- [ ] Assessment Module: Current/Target profiles, Tier scoring, Evidence
- [ ] Asset Registry: Core CRUD, Classification, Criticality scoring
- [ ] Basic Reporting: Dashboard framework, Export (PDF/Excel)
- [ ] **Deliverable**: MVP for single-entity self-assessment

### Phase 2: Risk & Compliance (Months 4-6)
- [ ] Risk Management: Appetite, Register, Scenarios, KRIs, Treatment
- [ ] Compliance Tracker: ICT v4 controls, Non-compliance, Dispensation
- [ ] Gap Analysis & Remediation Tracking
- [ ] Advanced Reporting: Board packs, Audit workpapers, Trend analysis
- [ ] **Deliverable**: Full compliance & risk management

### Phase 3: Incident & Vendor (Months 7-9)
- [ ] Incident Response: CIRT, Playbooks, Timeline, Communications, PIR
- [ ] Vendor Risk: Registry, Assessment, SLA, Monitoring, Offboarding
- [ ] Tabletop Exercise Scheduler
- [ ] Threat Intel Integration
- [ ] **Deliverable**: Operational incident & vendor management

### Phase 4: Advanced & Scale (Months 10-12)
- [ ] Multi-entity/Group support
- [ ] Bengali localization
- [ ] Advanced Analytics: Peer benchmarking, Predictive risk
- [ ] API Platform: Webhooks, GraphQL, Partner integrations
- [ ] Performance optimization, Penetration testing, DR validation
- [ ] **Deliverable**: Production-ready SaaS/On-prem platform

### Phase 5: Continuous Enhancement (Ongoing)
- [ ] Framework updates (CSF vNext, ICT v5, new regulations)
- [ ] AI/ML: Risk prediction, Anomaly detection, Auto-classification
- [ ] Mobile app for executives/incident responders
- [ ] Advanced forensics integration
- [ ] Supply chain attack simulation

---

## 10. Success Metrics & KPIs

| Category | KPI | Target |
|----------|-----|--------|
| **Adoption** | % Entities onboarded | 100% within 6 months of launch |
| **Adoption** | Assessment completion rate | > 95% on schedule |
| **Efficiency** | Assessment time reduction | > 60% vs manual process |
| **Efficiency** | Incident MTTD reduction | > 40% YoY |
| **Efficiency** | Incident MTTR reduction | > 30% YoY |
| **Compliance** | Critical findings remediation | < 30 days (Critical), < 90 days (High) |
| **Compliance** | Regulatory report timeliness | 100% on-time submission |
| **Risk** | Risk appetite utilization | < 80% (green zone) |
| **Risk** | Residual risk acceptance rate | < 10% of identified risks |
| **Vendor** | Critical vendor assessment coverage | 100% annually |
| **Quality** | Platform uptime | 99.9% |
| **Quality** | User satisfaction (NPS) | > 50 |

---

## 11. Risks & Mitigations

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| Framework changes (BB updates CSF/ICT) | High | High | Configurable framework engine, versioning, automated migration |
| Low adoption by entities | Medium | High | Executive mandate, training program, phased rollout, usability focus |
| Data quality (garbage in) | High | Medium | Validation rules, automated discovery, mandatory fields, periodic audits |
| Integration complexity | Medium | High | Standardized connectors, API-first, partner ecosystem |
| Security breach of platform | Low | Critical | Zero-trust architecture, regular pentest, bug bounty, IR plan |
| Performance at scale | Medium | High | Load testing, horizontal scaling, caching, read replicas |
| Regulatory non-compliance of tool | Low | Critical | Built-in compliance, third-party audit, BB review cycles |
| Vendor lock-in | Medium | Medium | Open standards, data portability, multi-cloud deployment |

---

## 12. Appendix

### 12.1 CSF 2026 Function-Category Mapping (Complete)
```
PREPARATION AND GOVERN (10 Categories)
  PG-01 Organizational Context
  PG-02 Management
  PG-03 Risk Management Strategy
  PG-04 Roles, Responsibilities and Authorities
  PG-05 Policies & Procedures
  PG-06 Framework
  PG-07 Oversight
  PG-08 Countermeasures
  PG-09 Cyber Security Supply Chain Management
  PG-10 Awareness and Training

IDENTIFY (9 Categories)
  ID-01 Asset Management
  ID-02 Business Environment
  ID-03 Risk Governance
  ID-04 Risk Assessment
  ID-05 Risk Management Strategy
  ID-06 Suppliers Risk Management
  ID-07 Cloud Risk Management
  ID-08 Employee Risk Management
  ID-09 Recording Logs

PROTECT (10 Categories)
  PR-01 Containment
  PR-02 Identity Management
  PR-03 Access Control
  PR-04 ICT Infrastructure Security and Procedures
  PR-05 Preventing Execution of Unauthorized Software
  PR-06 Data Security
  PR-07 Training
  PR-08 Information Protection Processes and Procedures
  PR-09 Maintenance
  PR-10 Protective Technology

DETECT (4 Categories)
  DE-01 Detection of Anomalies and Events
  DE-02 Continuous Monitoring of Security
  DE-03 Detection Processes and Procedures
  DE-04 Evaluation

RESPOND (7 Categories)
  RS-01 Eradication
  RS-02 Response Planning
  RS-03 Escalation
  RS-04 Communication
  RS-05 Analysis
  RS-06 Mitigation
  RS-07 Improvement

RECOVER (7 Categories)
  RC-01 Recovery Planning
  RC-02 Recover
  RC-03 UAT
  RC-04 UVT
  RC-05 Security and Risk Assessment
  RC-06 Go-Live
  RC-07 Continuous Improvement

REPORTING (5 Categories)
  RP-01 Communication
  RP-02 Reporting
  RP-03 Lesson Learned
  RP-04 Post Incident Review
  RP-05 Cybersecurity Audit
```

### 12.2 ICT v4 Chapter-Control Mapping (Summary)
| Chapter | Controls | Key Areas |
|---------|----------|-----------|
| Ch.1 Introduction | 3 | Objectives, Applicability, Non-compliance |
| Ch.2 ICT Governance | 25 | Roles, Policy, Audit, Certification, Insurance |
| Ch.3 ICT Risk Management | 35 | Governance, Assessment, Treatment, Reporting |
| Ch.4 ICT Service Delivery | 30 | Request, Change, Incident, Problem, Capacity, Migration |
| Ch.5 Infrastructure Security | 120+ | Asset, DC, Data, Server, Network, Storage, App, DB, Endpoint, Patch, Email, WFH, Logs, Crypto |
| Ch.6 Cyber Security | 25 | Threat/Vuln Mgmt, VAPT, Incident, CIRT, Threat Intel, Forensics, Social Eng |
| Ch.7 Cloud Security | 15 | GRC |
| Ch.8 Identity & Access | 25 | User IAM, Credentials, PAM, Remote Access, Input Control |
| Ch.9 Business Continuity | 20 | BCP, DRP, Crisis Mgmt |
| Ch.10 Acquisition & Development | 25 | SDLC, Security Requirements, API Mgmt |
| Ch.11 Digital Payment Security | 40+ | ATM, POS, QR, Internet/App Banking, Cards, SWIFT, MFS |
| Ch.12 Service Provider Mgmt | 25 | Outsourcing, SLA, Vendor Selection, Cross-border, Security |
| Ch.13 Awareness & Training | 20 | Mgmt, Employee, User, IT Personnel, Trainers, Customer |
| Ch.14 Emerging Tech | 15 | AI, ML, DA, RPA, DLT |

### 12.3 NIST Tier Definitions (Adapted for Bangladesh Bank)
| Tier | Name | Description |
|------|------|-------------|
| **Tier 1** | Partial | Cybersecurity risk management is ad-hoc, reactive. Limited awareness. No formal processes. |
| **Tier 2** | Risk Informed | Risk management practices approved by management but not organizational policy. Prioritization based on risk. |
| **Tier 3** | Repeatable | Formal policies, processes, procedures exist. Regular updates. Organization-wide consistency. |
| **Tier 4** | Adaptive | Continuous improvement, advanced analytics, real-time risk adaptation, ecosystem collaboration. |

---

## 13. Sign-Off

| Role | Name | Signature | Date |
|------|------|-----------|------|
| Product Owner (Bangladesh Bank) | | | |
| CISO (Lead Entity) | | | |
| Chief Technology Officer | | | |
| Project Manager | | | |
| Lead Architect | | | |
| Compliance Lead | | | |

---

*End of Document*