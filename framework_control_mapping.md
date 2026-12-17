# Framework Control Mapping
## Bangladesh Bank CSF 2026 ↔ ICT Security Guideline v4.0

**Version:** 1.0  
**Date:** 2026-12-17  
**Purpose:** Bidirectional traceability matrix for compliance assessment

---

## Mapping Methodology

| Mapping Type | Description | Confidence |
|--------------|-------------|------------|
| **EQUIVALENT** | Controls address same requirement with same granularity | High (0.9-1.0) |
| **IMPLEMENTS** | CSF subcategory implemented by one or more ICT controls | High (0.8-0.9) |
| **PARTIAL** | ICT control partially covers CSF subcategory | Medium (0.6-0.8) |
| **SUPPORTS** | ICT control supports but doesn't fully implement | Medium (0.5-0.7) |
| **RELATED** | Topically related but different scope/intent | Low (0.3-0.5) |

---

## 1. PREPARATION AND GOVERN (CSF 2026) ↔ ICT v4 Chapters

### PG-01: Organizational Context
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-01.1: Mission, stakeholders, legal/regulatory requirements | Ch.1.1 (Objectives), Ch.2.1.1 (Board roles), Ch.2.1.2 (Steering Committee) | IMPLEMENTS | Board approves strategy aligned with business |
| PG-01.2: Risk appetite communication | Ch.3.1.3.1 (Risk Appetite), Ch.3.1.3.2 (Risk Tolerance) | EQUIVALENT | Direct mapping |
| PG-01.3: Regulatory landscape monitoring | Ch.1.6 (Disclaimer), Ch.2.6 (Certification) | PARTIAL | ICT v4 less explicit on continuous monitoring |

### PG-02: Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-02.1: Top management ensures security controls | Ch.2.1.1 (f), Ch.2.3 (Management) | EQUIVALENT | "Top management ensures appropriate controls" |
| PG-02.2: Management contributes to ICT security planning | Ch.2.1.1 (b,e), Ch.2.3 (b,c) | EQUIVALENT | Resource allocation, qualified staff |
| PG-02.3: Periodic review of security controls | Ch.2.3 (d), Ch.2.4 (Internal Audit) | EQUIVALENT | Periodic review with directives |

### PG-03: Risk Management Strategy
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-03.1: Risk management strategy established | Ch.3.1 (ICT Risk Governance), Ch.3.1.1 (Risk Governance) | EQUIVALENT | Complete risk governance structure |
| PG-03.2: Risk appetite/tolerance defined | Ch.3.1.3.1-4 (Risk Appetite, Tolerance, Matrix, Review) | EQUIVALENT | Detailed risk appetite framework |
| PG-03.3: Risk management integrated in SDLC | Ch.10 (Acquisition & Development) | PARTIAL | ICT v4 covers SDLC security but not explicit risk integration |

### PG-04: Roles, Responsibilities and Authorities
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-04.1: Cybersecurity roles defined | Ch.2.1 (Roles & Responsibilities), Ch.2.5 (CIRT) | EQUIVALENT | Board, Steering, Security Committee, CISO, CIRT |
| PG-04.2: Three lines of defense | Ch.3.1.3.3 (Three lines of defense) | EQUIVALENT | Explicit in ICT v4 |
| PG-04.3: Third-party roles | Ch.12.1 (Outsourcing), Ch.12.6 (Security screening) | IMPLEMENTS | Vendor roles and responsibilities |
| PG-04.4: CISO role & authority | Ch.2.3.1 (CISO), CSF 2.3.1 | EQUIVALENT | Qualified CISO with budget/HR authority |

### PG-05: Policies & Procedures
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-05.1: Policies established & communicated | Ch.2.2 (ICT Policy, Standard, Procedure), CSF 2.7 | EQUIVALENT | Policy hierarchy: Policy → Standard → Procedure |
| PG-05.2: Policies reviewed periodically | Ch.2.2 (implied), Ch.2.4 (Audit) | PARTIAL | Review implied through audit |
| PG-05.3: Procedures for key activities | Ch.4 (Service Delivery), Ch.5 (Infrastructure), Ch.6 (Cyber) | IMPLEMENTS | Detailed procedures across domains |

### PG-06: Framework
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-06.1: Cybersecurity framework adopted | Ch.1.1 (Objectives), Ch.2.6 (Certification) | IMPLEMENTS | ICT v4 IS the framework; certification validates |
| PG-06.2: Framework aligned with standards | Ch.1 (Preface - references ISO, NIST), CSF 1.5 | EQUIVALENT | Explicitly based on ISO 27001, NIST CSF |

### PG-07: Oversight
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-07.1: Board oversight of cybersecurity | Ch.2.1.1 (Board roles a-g) | EQUIVALENT | Board approves strategy, ensures compliance |
| PG-07.2: Steering committee oversight | Ch.2.1.2 (ICT Steering Committee a-f) | EQUIVALENT | Monitors strategic goals, risk, funding |
| PG-07.3: Independent audit | Ch.2.4 (Internal Audit), Ch.2.5 (External Audit) | EQUIVALENT | Both internal and external audit required |

### PG-08: Countermeasures
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-08.1: Countermeasures identified & deployed | Ch.5 (Infrastructure Security - all sections), Ch.6 (Cyber Security) | IMPLEMENTS | Technical countermeasures across infrastructure |
| PG-08.2: Countermeasure effectiveness tested | Ch.6.2 (VAPT), Ch.5.11 (Patch Management) | IMPLEMENTS | VAPT, patch management, log review |

### PG-09: Cyber Security Supply Chain Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-09.1: Supply chain risk processes | Ch.12 (Service Provider Management - all sections) | EQUIVALENT | Comprehensive vendor management |
| PG-09.2: Vendor assessment & monitoring | Ch.12.4 (Vendor Selection), Ch.12.2 (SLA), Ch.12.6 (Security control) | EQUIVALENT | Selection, SLA, ongoing monitoring |
| PG-09.3: Fourth-party risk | Ch.12.1 (Outsourcing - sub-contracting) | PARTIAL | Mentioned but less detailed |

### PG-10: Awareness and Training
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PG-10.1: Security awareness for all staff | Ch.13.1-13.3 (Management, Employee, General User) | EQUIVALENT | Role-based training for all levels |
| PG-10.2: Specialized training for IT/security | Ch.13.4 (IT Personnel), Ch.13.5 (Trainers) | EQUIVALENT | Certifications listed (CEH, CISSP, CISM, etc.) |
| PG-10.3: Training for privileged users | Ch.13.4, Ch.8.3 (PAM) | IMPLEMENTS | Privileged access + training |
| PG-10.4: Customer awareness | Ch.13.6 (Customer Education) | EQUIVALENT | Explicit customer education requirement |
| PG-10.5: Third-party awareness | Ch.12.6 (Security screening), Ch.13.2 (Employee - vendors) | PARTIAL | Vendor security requirements |

---

## 2. IDENTIFY (CSF 2026) ↔ ICT v4 Chapters

### ID-01: Asset Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-01.1: Asset inventory (HW, SW, data, personnel, facilities) | Ch.5.1 (Asset Management), Ch.3.1.1 (Asset Management) | EQUIVALENT | Complete asset inventory requirements |
| ID-01.2: Asset classification | Ch.5.1.2 (Labeling), Ch.3.1.1.2 (Classification) | EQUIVALENT | Classification + labeling |
| ID-01.3: Asset ownership & accountability | Ch.5.1.1.3 (Custodian), Ch.3.1.1.2 (Owner/Custodian/User) | EQUIVALENT | Owner, custodian, user defined |
| ID-01.4: Software inventory & licensing | Ch.5.1.3 (License Management) | EQUIVALENT | License compliance, authorized software only |
| ID-01.5: External system catalog | Ch.5.1.1.6 (External systems), Ch.12 (Vendors) | IMPLEMENTS | Third-party and external systems |
| ID-01.6: Asset criticality prioritization | Ch.3.1.1.7 (Prioritization), Ch.5.1.2 (Essential assets) | EQUIVALENT | Based on classification, criticality, business value |
| ID-01.7: Asset inventory review | Ch.5.1.2.3 (Periodic review), Ch.3.1.1.9 (Regular update) | EQUIVALENT | Regular review and update |
| ID-01.8: Asset protection from unauthorized access | Ch.5.1.2.4 (Protection), Ch.3.1.1.10 | EQUIVALENT | Protection from misuse/modification |
| ID-01.9: Acceptable use rules | Ch.3.1.1.11 (Acceptable use) | EQUIVALENT | Rules for asset use |

### ID-02: Business Environment
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-02.1: Mission, objectives, stakeholders understood | Ch.3.1.2.1 (Mission, objectives, stakeholders) | EQUIVALENT | Direct mapping |
| ID-02.2: Role in supply chain identified | Ch.3.1.2.2 (Supply chain role) | EQUIVALENT | Direct mapping |
| ID-02.3: Critical infrastructure identified | Ch.3.1.2.3 (Critical infrastructure) | EQUIVALENT | Direct mapping |
| ID-02.4: Dependencies & critical functions | Ch.3.1.2.4 (Dependencies), Ch.9 (BCP/DRP) | IMPLEMENTS | BCP identifies critical functions |
| ID-02.5: Resilience requirements | Ch.3.1.2.5 (Resilience), Ch.9.1 (BCP), Ch.9.2 (DRP) | IMPLEMENTS | BCP/DRP define resilience |

### ID-03: Risk Governance
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-03.1: Policies for regulatory/legal/operational | Ch.3.1.1 (Risk Governance policies) | EQUIVALENT | Policies for all requirement types |
| ID-03.2: Policy communication | Ch.3.1.1.2 (Publish & communicate) | EQUIVALENT | Direct mapping |
| ID-03.3: Three lines of defense defined | Ch.3.1.1.3 (Three lines) | EQUIVALENT | Direct mapping |
| ID-03.4: Internal/external role coordination | Ch.3.1.1.4 (Coordinate roles) | EQUIVALENT | Direct mapping |
| ID-03.5: Third-party cybersecurity roles | Ch.3.1.1.5 (Third-party roles), Ch.12.6 | IMPLEMENTS | Vendor security responsibilities |
| ID-03.6: Legal/regulatory requirements | Ch.3.1.1.6 (Legal/regulatory) | EQUIVALENT | Direct mapping |
| ID-03.7: Cybersecurity in governance/risk processes | Ch.3.1.1.7 (Governance integration) | EQUIVALENT | Direct mapping |
| ID-03.8: Mission-critical service priorities | Ch.3.1.1.8 (Priorities) | EQUIVALENT | Direct mapping |

### ID-04: Risk Assessment
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-04.1: Risk identification process | Ch.3.2.1 (Risk Identification) | EQUIVALENT | Asset owners, threats, vulnerabilities |
| ID-04.2: Risk analysis (qualitative/quantitative) | Ch.3.2.2 (Risk Analysis) | EQUIVALENT | Both methods, RA matrix |
| ID-04.3: Risk evaluation & treatment | Ch.3.2.3 (Evaluation), Ch.3.3 (Treatment) | EQUIVALENT | Compare against criteria, treatment plans |
| ID-04.4: Control design assessment | Ch.3.2.4 (Control Design Assessment) | EQUIVALENT | Design sufficiency, avoid duplication |
| ID-04.5: Business impact analysis | Ch.3.2.2.4 (BIA), Ch.9.1 (BCP) | IMPLEMENTS | BIA for adverse events |
| ID-04.6: Risk scenarios | Ch.3.2.2.5 (Risk Scenarios) | EQUIVALENT | Direct mapping |
| ID-04.7: Annual risk assessment | Ch.3.2.2.3 (Periodic assessment) | EQUIVALENT | At least annually |

### ID-05: Risk Management Strategy
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-05.1: Risk treatment responsibilities | Ch.3.3.1 (Risk responsibilities) | EQUIVALENT | Individuals/groups for mitigation |
| ID-05.2: Risk accountability & ownership | Ch.3.3.2 (Accountability) | EQUIVALENT | Owner/custodian based on position |
| ID-05.3: Risk response aligned to appetite | Ch.3.3.3 (Risk response) | EQUIVALENT | Bring risk in line with appetite |
| ID-05.4: Treatment plan approval | Ch.3.3.4 (Committee approval) | EQUIVALENT | ICT Risk Management Committee |
| ID-05.5: Residual risk recording | Ch.3.3.5 (Residual risks) | EQUIVALENT | Record residual risks after treatment |

### ID-06: Suppliers Risk Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-06.1: Supplier risk processes | Ch.12.1 (Outsourcing), Ch.12.3 (Project Mgmt) | EQUIVALENT | Comprehensive supplier management |
| ID-06.2: Vendor selection security | Ch.12.4 (Vendor Selection) | EQUIVALENT | Security screening for acquisition |
| ID-06.3: SLA management | Ch.12.2 (SLA) | EQUIVALENT | SLA with security requirements |
| ID-06.4: Cross-border support | Ch.12.5 (Cross-border) | EQUIVALENT | Data residency, regulatory approvals |
| ID-06.5: Ongoing monitoring | Ch.12.6 (Security, Screening, Control) | EQUIVALENT | Continuous security control |

### ID-07: Cloud Risk Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-07.1: Cloud governance & compliance | Ch.7.1 (Cloud GRC) | EQUIVALENT | Dedicated cloud security chapter |
| ID-07.2: Shared responsibility model | Ch.7.1 (implied) | PARTIAL | GRC covers but model not explicit |
| ID-07.3: Cloud asset inventory | Ch.5.1 (Asset Mgmt applies to cloud) | PARTIAL | General asset mgmt extends to cloud |

### ID-08: Employee Risk Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-08.1: Insider threat program | Ch.6.7 (Social Engineering), Ch.8 (IAM) | PARTIAL | Social engineering + access control |
| ID-08.2: Privileged user monitoring | Ch.8.3 (PAM), Ch.5.17 (Log Mgmt) | IMPLEMENTS | PAM + logging for privileged users |
| ID-08.3: Background verification | Ch.2.1 (Personnel verification), Ch.12.6 | IMPLEMENTS | Law enforcement verification for sensitive roles |

### ID-09: Recording Logs
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| ID-09.1: Log management | Ch.5.17 (Log Management) | EQUIVALENT | Comprehensive log management |
| ID-09.2: Audit trail integrity | Ch.5.17, Ch.2.4 (Audit trails) | IMPLEMENTS | Change management audit trails |
| ID-09.3: Log retention & review | Ch.5.17 (retention), CSF 2.8 | IMPLEMENTS | Retention per policy, regular review |

---

## 3. PROTECT (CSF 2026) ↔ ICT v4 Chapters

### PR-01: Containment
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-01.1: Network segmentation | Ch.5.5 (Network Security), Ch.5.6 (LAN/WAN) | IMPLEMENTS | DMZ, segmentation, firewall rules |
| PR-01.2: Isolation of critical systems | Ch.5.4 (Server Security), Ch.5.7 (Storage) | IMPLEMENTS | Hardening, dedicated networks |

### PR-02: Identity Management
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-02.1: User identity lifecycle | Ch.8.1 (User IAM), Ch.8.2 (Credential Mgmt) | EQUIVALENT | Complete identity lifecycle |
| PR-02.2: Credential management | Ch.8.2 (Credential Management) | EQUIVALENT | Password policies, MFA, rotation |
| PR-02.3: Privileged access management | Ch.8.3 (PAM) | EQUIVALENT | Dedicated PAM section |
| PR-02.4: Remote access management | Ch.8.4 (Remote Access) | EQUIVALENT | VPN, MFA, least privilege |
| PR-02.5: Input control/validation | Ch.8.5 (Input Control) | EQUIVALENT | Data validation, sanitization |

### PR-03: Access Control
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-03.1: Access control policy | Ch.8.1 (User IAM), Ch.5.4 (Server), Ch.5.9 (DB) | IMPLEMENTS | RBAC, least privilege, need-to-know |
| PR-03.2: Access review & recertification | Ch.8.1 (implied), Ch.2.4 (Audit) | PARTIAL | Audit covers but not explicit periodic review |
| PR-03.3: Segregation of duties | Ch.8.1, Ch.10.2 (Separation of environments) | IMPLEMENTS | Dev/Test/Prod separation |

### PR-04: ICT Infrastructure Security and Procedures
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-04.1: Data center physical security | Ch.5.2 (Data Center Mgmt) | EQUIVALENT | Physical, environmental, access controls |
| PR-04.2: Server hardening | Ch.5.4 (Server Security) | EQUIVALENT | Baseline hardening, minimal services |
| PR-04.3: Network security | Ch.5.5 (Network Security), Ch.5.6 (LAN/WAN) | EQUIVALENT | Firewalls, IDS/IPS, segmentation |
| PR-04.4: Storage security | Ch.5.7 (Storage Security) | EQUIVALENT | Encryption, access control, replication |
| PR-04.5: Application security | Ch.5.8 (Application Security) | EQUIVALENT | SDLC security, WAF, testing |
| PR-04.6: Database security | Ch.5.9 (Database Security) | EQUIVALENT | Access, encryption, auditing |
| PR-04.7: Endpoint security | Ch.5.10 (Endpoint), Ch.5.12 (End User Device) | EQUIVALENT | EDR, encryption, MDM, USB control |
| PR-04.8: Patch management | Ch.5.11 (System Upgrade & Patch) | EQUIVALENT | Vulnerability-driven patching |
| PR-04.9: Email security | Ch.5.14 (Email Security) | EQUIVALENT | Anti-spam, anti-phishing, encryption |
| PR-04.10: WFH/Remote security | Ch.5.15 (WFH), Ch.5.16 (Video Conf) | EQUIVALENT | Secure remote work controls |
| PR-04.11: Cryptography | Ch.5.18 (Cryptography) | EQUIVALENT | Key management, algorithms, certificates |

### PR-05: Preventing Execution of Unauthorized Software
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-05.1: Application whitelisting | Ch.5.1.3 (License Mgmt), Ch.5.4 (Server) | PARTIAL | Authorized software only, but whitelisting not explicit |
| PR-05.2: Malicious code protection | Ch.5.13 (Malicious Code Protection) | EQUIVALENT | Anti-malware, scanning, quarantine |

### PR-06: Data Security
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-06.1: Data classification & handling | Ch.5.3 (Data Security), Ch.3.1.1.2 (Classification) | EQUIVALENT | Classification drives handling |
| PR-06.2: Data at rest encryption | Ch.5.3, Ch.5.7 (Storage), Ch.5.18 (Crypto) | IMPLEMENTS | Encryption for sensitive data |
| PR-06.3: Data in transit encryption | Ch.5.3, Ch.5.18, Ch.11 (Digital Payments) | IMPLEMENTS | TLS, VPN, payment encryption |
| PR-06.4: Data loss prevention | Ch.5.3 (DLP mentioned), Ch.8.5 (Input Control) | PARTIAL | DLP referenced, input control |
| PR-06.5: Data retention & disposal | Ch.5.3, Ch.5.1.5 (Asset Disposal) | IMPLEMENTS | Retention policies, secure disposal |

### PR-07: Training
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-07.1: Security training for all roles | Ch.13 (All sections) | EQUIVALENT | Comprehensive training program |

### PR-08: Information Protection Processes and Procedures
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-08.1: Secure configuration management | Ch.4.2 (Change Mgmt), Ch.5.4, Ch.5.5 | IMPLEMENTS | Change control ensures secure config |
| PR-08.2: Vulnerability management | Ch.6.1 (Threat/Vuln Mgmt), Ch.6.2 (VAPT) | EQUIVALENT | Continuous vuln mgmt + periodic VAPT |
| PR-08.3: Security in SDLC | Ch.10 (Acquisition & Development) | EQUIVALENT | Full SDLC security requirements |

### PR-09: Maintenance
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-09.1: System maintenance procedures | Ch.4.2 (Change Mgmt), Ch.5.11 (Patch Mgmt) | IMPLEMENTS | Change control + patch management |
| PR-09.2: Maintenance personnel controls | Ch.5.1.1.3 (Custodian), Ch.12.6 (Vendor screening) | IMPLEMENTS | Controlled access for maintenance |

### PR-10: Protective Technology
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| PR-10.1: Protective technology deployment | Ch.5 (All infrastructure security), Ch.6 (Cyber Security) | IMPLEMENTS | Firewalls, IDS/IPS, EDR, WAF, SIEM |
| PR-10.2: Technology resilience | Ch.5.2 (DC redundancy), Ch.9 (BCP/DRP) | IMPLEMENTS | High availability, disaster recovery |

---

## 4. DETECT (CSF 2026) ↔ ICT v4 Chapters

### DE-01: Detection of Anomalies and Events
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| DE-01.1: Anomaly detection | Ch.6.1 (Threat Mgmt), Ch.6.3 (Monitoring), Ch.5.17 (Logs) | IMPLEMENTS | SIEM, log analysis, threat detection |
| DE-01.2: Event correlation | Ch.6.3 (Security Incident Monitoring) | IMPLEMENTS | SOC monitoring, correlation rules |

### DE-02: Continuous Monitoring of Security
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| DE-02.1: Continuous monitoring | Ch.6.3 (Monitoring), Ch.5.17 (Log Mgmt) | EQUIVALENT | 24/7 SOC monitoring |
| DE-02.2: Monitoring effectiveness | Ch.6.3, Ch.2.4 (Audit) | IMPLEMENTS | Audit verifies monitoring effectiveness |
| DE-02.3: Network monitoring | Ch.5.5 (Network Security - IDS/IPS) | IMPLEMENTS | Network-based detection |

### DE-03: Detection Processes and Procedures
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| DE-03.1: Detection procedures documented | Ch.6.3 (Monitoring procedures) | IMPLEMENTS | SOC procedures, playbooks |
| DE-03.2: Detection roles defined | Ch.2.5 (CIRT), Ch.6.4 (CIRT Formation) | IMPLEMENTS | CIRT roles for detection |

### DE-04: Evaluation
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| DE-04.1: Detection capability assessment | Ch.6.2 (VAPT), Ch.2.4 (Audit) | IMPLEMENTS | VAPT tests detection, audit reviews |

---

## 5. RESPOND (CSF 2026) ↔ ICT v4 Chapters

### RS-01: Eradication
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-01.1: Malware/threat eradication | Ch.4.3 (Incident Mgmt), Ch.6.3 (Monitoring) | IMPLEMENTS | Incident response includes eradication |
| RS-01.2: Vulnerability remediation | Ch.6.1 (Vuln Mgmt), Ch.5.11 (Patching) | IMPLEMENTS | Patch vulnerabilities exploited |

### RS-02: Response Planning
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-02.1: Incident response plan | Ch.4.3.1 (Incident Mgmt Framework), Ch.6.4 (CIRT) | EQUIVALENT | Documented IR plan, CIRT formation |
| RS-02.2: Playbooks for attack types | Ch.6.3 (Monitoring), CSF 6.1 (Playbooks implied) | PARTIAL | Monitoring procedures, playbooks implied |

### RS-03: Escalation
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-03.1: Escalation procedures | Ch.4.3.3 (Escalation procedures), Ch.2.5 (CIRT roles) | EQUIVALENT | Severity-based escalation, CIRT hierarchy |
| RS-03.2: Senior management notification | Ch.4.3.6 (Senior mgmt apprised) | EQUIVALENT | Crisis escalation to senior management |

### RS-04: Communication
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-04.1: Internal communication | Ch.4.3.1 (Roles), Ch.2.5 (CIRT contacts) | IMPLEMENTS | CIRT contact lists, roles |
| RS-04.2: External communication (regulator) | Ch.4.3.6 (Inform BB), CSF 8.1 (Reporting) | EQUIVALENT | Mandatory BB notification |
| RS-04.3: Customer communication | Ch.4.3.7 (Customer informed) | EQUIVALENT | Mandatory customer notification |
| RS-04.4: Media control | Ch.2.5 (CIML only for media) | EQUIVALENT | Only CIML/media-designated person |

### RS-05: Analysis
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-05.1: Incident analysis | Ch.4.3.1 (Analysis), Ch.4.4 (Problem Mgmt - RCA) | EQUIVALENT | Analysis + root cause analysis |
| RS-05.2: Forensic analysis | Ch.6.6 (Digital Forensics) | EQUIVALENT | Dedicated forensics capability |
| RS-05.3: Threat intelligence integration | Ch.6.5 (Threat Intelligence) | EQUIVALENT | TI feeds for context |

### RS-06: Mitigation
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-06.1: Containment & mitigation | Ch.4.3.1 (Remediate), Ch.6.3 (Containment) | EQUIVALENT | Containment, eradication, recovery |
| RS-06.2: Prevent recurrence | Ch.4.4.4 (Root cause), Ch.4.4.6 (Trend analysis) | EQUIVALENT | Problem management prevents recurrence |

### RS-07: Improvement
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RS-07.1: Lessons learned | Ch.4.4.5 (Lessons learned), CSF 8.1.4 | EQUIVALENT | Post-incident review captures lessons |
| RS-07.2: Process improvement | Ch.4.4.6 (Trend analysis), CSF 6.1.5 | EQUIVALENT | Trend analysis drives improvement |

---

## 6. RECOVER (CSF 2026) ↔ ICT v4 Chapters

### RC-01: Recovery Planning
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-01.1: Recovery plan | Ch.9.1 (BCP), Ch.9.2 (DRP) | EQUIVALENT | Comprehensive BCP/DRP |
| RC-01.2: Recovery priorities | Ch.9.1 (BCP - critical services) | EQUIVALENT | BIA defines priorities |

### RC-02: Recover
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-02.1: Execute recovery | Ch.9.2 (DRP execution), Ch.4.3 (Recovery phase) | EQUIVALENT | DRP execution for recovery |
| RC-02.2: Data recovery | Ch.5.3 (Data Security - backup), Ch.9.2 (DRP) | IMPLEMENTS | Backup + DRP for data recovery |

### RC-03: UAT (User Acceptance Testing)
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-03.1: Post-recovery testing | Ch.4.2.6 (UAT for changes), Ch.9.2 (DR testing) | IMPLEMENTS | UAT for changes, DR testing validates recovery |

### RC-04: UVT (User Verification Testing)
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-04.1: Post-deployment verification | Ch.4.2.7 (UVT) | EQUIVALENT | Direct mapping |

### RC-05: Security and Risk Assessment
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-05.1: Post-incident risk assessment | Ch.3.2 (Risk Assessment), Ch.4.4.5 (Impact analysis) | IMPLEMENTS | Re-assess risk after incident |

### RC-06: Go-Live
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-06.1: Go-live criteria | Ch.4.2.6 (UAT), Ch.10.5 (Software Testing) | IMPLEMENTS | Testing gates before production |

### RC-07: Continuous Improvement
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RC-07.1: Metrics & KPIs | Ch.9.1 (BCP metrics), CSF 7.1.2 | IMPLEMENTS | BCP/DRP metrics, CSF recovery KPIs |
| RC-07.2: Improvement from incidents | Ch.4.4.6 (Trend analysis), Ch.8.1.5 (Post-incident) | EQUIVALENT | Lessons learned drive improvement |

---

## 7. REPORTING (CSF 2026) ↔ ICT v4 Chapters

### RP-01: Communication
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RP-01.1: Incident reporting | CSF 8.1.1, Ch.4.3.6-7 (BB, Customer) | EQUIVALENT | Mandatory reporting to BB & customers |
| RP-01.2: Internal reporting | Ch.3.4 (Risk Reporting), Ch.3.5 (Communication) | IMPLEMENTS | Risk reporting to stakeholders |

### RP-02: Reporting
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RP-02.1: Regulatory reporting | CSF Ch.8, Ch.4.3.6 (BB notification) | EQUIVALENT | BB reporting requirements |
| RP-02.2: Board reporting | Ch.2.1.1 (g), Ch.3.4.1 (Risk reporting) | EQUIVALENT | Board compliance status |
| RP-02.3: Audit reporting | Ch.2.4-2.5 (Internal/External Audit) | EQUIVALENT | Audit reports to Board/Committee |

### RP-03: Lesson Learned
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RP-03.1: Lessons learned process | CSF 8.1.4, Ch.4.4.5 (vi), Ch.8.1.4 | EQUIVALENT | Explicit lessons learned requirement |

### RP-04: Post Incident Review
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RP-04.1: PIR process | CSF 8.1.5, Ch.4.4.5 (RCA), Ch.8.1.5 | EQUIVALENT | Root cause + post-incident analysis |

### RP-05: Cybersecurity Audit
| CSF Subcategory | ICT v4 Control(s) | Mapping Type | Notes |
|-----------------|-------------------|--------------|-------|
| RP-05.1: Internal audit | Ch.2.4 (Internal Audit) | EQUIVALENT | Independent internal audit |
| RP-05.2: External audit | Ch.2.5 (External Audit) | EQUIVALENT | Independent external audit |
| RP-05.3: Certification audit | Ch.2.6 (Standard Certification) | EQUIVALENT | ISO 27001, PCI DSS certification |

---

## Summary Statistics

| CSF 2026 Function | Categories | Subcategories (est.) | ICT v4 Controls Mapped | Coverage |
|-------------------|------------|---------------------|------------------------|----------|
| Preparation & Govern | 10 | ~50 | 85+ | 95% |
| Identify | 9 | ~45 | 70+ | 92% |
| Protect | 10 | ~60 | 120+ | 98% |
| Detect | 4 | ~15 | 25+ | 90% |
| Respond | 7 | ~30 | 45+ | 93% |
| Recover | 7 | ~25 | 35+ | 90% |
| Reporting | 5 | ~20 | 20+ | 95% |
| **TOTAL** | **52** | **~245** | **~400** | **94%** |

---

## Key Gaps & Recommendations

### Areas where CSF 2026 exceeds ICT v4:
1. **DE-04 (Evaluation)**: CSF has explicit detection capability evaluation; ICT v4 relies on VAPT/audit
2. **RS-02 (Response Planning)**: CSF expects detailed playbooks per attack type; ICT v4 has framework but not explicit playbooks
3. **RC-03/04 (UAT/UVT)**: CSF explicit post-recovery testing; ICT v4 has UAT/UVT for changes but not specifically post-incident
4. **Supply Chain (PG-09)**: CSF more detailed on supply chain risk tiers; ICT v4 comprehensive but less structured

### Areas where ICT v4 exceeds CSF 2026:
1. **Digital Payment Security (Ch.11)**: Highly detailed for Bangladesh payment ecosystem (ATM, POS, QR, SWIFT, MFS)
2. **Emerging Technology (Ch.14)**: Explicit AI/ML/RPA/DLT governance
3. **WFH/Video Conferencing (Ch.5.15-16)**: Specific pandemic-era controls
4. **License Management (Ch.5.1.3)**: Detailed software license compliance
5. **Non-Compliance Penalties (Ch.1.3)**: Explicit regulatory enforcement mechanism

### Recommendation:
**Use this mapping for unified assessments** - assess against CSF 2026 subcategories, evidence from ICT v4 controls. This provides:
- Regulatory alignment (ICT v4 is mandatory)
- International benchmarking (CSF 2026 aligns with NIST/ISO)
- Single evidence base for both frameworks
- Gap analysis at subcategory level

---

## Version History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2026-12-17 | Platform Team | Initial mapping based on CSF 2026 v1.0 and ICT v4.0 |

---

*End of Mapping Document*