# UI/UX Wireframes Specification
## Bangladesh Bank Cybersecurity Compliance Platform

**Version:** 1.0  
**Date:** 2026-12-17  
**Design System:** Custom (inspired by Material Design 3 + Ant Design)  
**Responsive Breakpoints:** Mobile (320px+), Tablet (768px+), Desktop (1024px+), Wide (1440px+)

---

## Design Principles

| Principle | Application |
|-----------|-------------|
| **Clarity over density** | Generous whitespace, clear visual hierarchy, progressive disclosure |
| **Role-first navigation** | Dashboard and menu adapt to user's primary role |
| **Data-ink ratio** | Charts/tables maximize information, minimize decoration |
| **Accessibility first** | WCAG 2.1 AA, keyboard navigation, screen reader support, high contrast mode |
| **Bilingual ready** | English/Bengali with RTL support for Bengali |
| **Trust & authority** | Professional color palette, consistent iconography, audit-ready UI |

---

## Color System

### Primary Palette (Trust Blue)
| Token | Light Mode | Dark Mode | Usage |
|-------|------------|-----------|-------|
| `primary-50` | #E8F0FE | #1A2332 | Hover backgrounds |
| `primary-100` | #D2E3FC | #233044 | Selected states |
| `primary-200` | #A8C7FA | #2D4059 | Borders, focus rings |
| `primary-400` | #5A9BD8 | #5A9BD8 | Icons, secondary actions |
| **`primary-500`** | **#1E6FCC** | **#4A9EFF** | **Primary actions, links** |
| `primary-600` | #1759A9 | #3D8BFD | Hover primary |
| `primary-700` | #114480 | #3078E8 | Active primary |
| `primary-900` | #0A2850 | #1E4D8A | Text on primary backgrounds |

### Semantic Colors
| Token | Light | Dark | Usage |
|-------|-------|------|-------|
| `success-500` | #0D8C3D | #34C759 | Compliant, resolved, healthy |
| `warning-500` | #E88D00 | #FFB340 | Partial, at-risk, pending |
| `danger-500` | #D93025 | #FF453A | Non-compliant, critical, overdue |
| `info-500` | #1E6FCC | #4A9EFF | Informational, in-progress |
| `neutral-50` | #F8F9FA | #1A1A2E | Page backgrounds |
| `neutral-100` | #F1F3F4 | #24243E | Card backgrounds |
| `neutral-200` | #E8EAED | #2D2D44 | Borders, dividers |
| `neutral-500` | #5F6368 | #9AA0A6 | Secondary text, icons |
| `neutral-900` | #202124 | #E8EAED | Primary text |

### Severity Colors (Risk/Incident/Compliance)
| Severity | Color | Light Hex | Dark Hex |
|----------|-------|-----------|----------|
| **Critical** | Red | #D93025 | #FF453A |
| **High** | Orange | #E88D00 | #FFB340 |
| **Medium** | Amber | #F9A825 | #FFD600 |
| **Low** | Blue | #1E6FCC | #4A9EFF |
| **Informational** | Gray | #5F6368 | #9AA0A6 |

---

## Typography

### Font Stack
```css
--font-primary: 'Inter', 'Noto Sans Bengali', system-ui, sans-serif;
--font-mono: 'JetBrains Mono', 'Fira Code', monospace;
```

### Type Scale
| Style | Size | Weight | Line Height | Usage |
|-------|------|--------|-------------|-------|
| Display Large | 48px | 600 | 1.2 | Page heroes (rare) |
| Display Medium | 36px | 600 | 1.3 | Dashboard titles |
| Display Small | 28px | 600 | 1.35 | Section headers |
| Headline Large | 24px | 600 | 1.4 | Card titles, modal headers |
| Headline Medium | 20px | 600 | 1.45 | Subsection headers |
| Headline Small | 18px | 600 | 1.5 | Widget titles |
| Title Large | 16px | 600 | 1.5 | Table headers, form labels |
| Title Medium | 14px | 500 | 1.5 | Button text, chips |
| Title Small | 12px | 500 | 1.5 | Captions, badges |
| Body Large | 16px | 400 | 1.6 | Primary body text |
| Body Medium | 14px | 400 | 1.6 | Secondary text, descriptions |
| Body Small | 12px | 400 | 1.5 | Helper text, timestamps |
| Label Large | 14px | 500 | 1.5 | Form field labels |
| Label Small | 12px | 500 | 1.5 | Inline labels |

---

## Spacing System
Base unit: **4px** (0.25rem)

| Token | Value | Usage |
|-------|-------|-------|
| `space-0` | 0 | Reset |
| `space-1` | 4px | Icon gaps, inline elements |
| `space-2` | 8px | Form field gaps, card padding (tight) |
| `space-3` | 12px | Standard gaps |
| `space-4` | 16px | Card padding, section gaps |
| `space-5` | 20px | Medium gaps |
| `space-6` | 24px | Section padding, modal margins |
| `space-8` | 32px | Large section gaps |
| `space-10` | 40px | Page margins |
| `space-12` | 48px | Hero sections |

---

## Component Library

### 1. Layout Components

#### App Shell (Desktop)
```
┌─────────────────────────────────────────────────────────────────────────────┐
│  Top Bar (56px)                                                            │
│  ┌─────┐ ────────────────────────────────────────────────────────── ┌────┐ │
│  │ ☰  │  Platform Logo          Entity Selector ▼    🔔 👤 User ▼   │ EN/BN│ │
│  └─────┘ ────────────────────────────────────────────────────────── └────┘ │
├─────────────┬───────────────────────────────────────────────────────────────┤
│             │                                                               │
│  Side Nav   │              Main Content Area                                │
│  (280px)    │                                                               │
│             │  ┌─────────────────────────────────────────────────────────┐  │
│  ┌────────┐  │  │  Page Header (Title + Actions + Breadcrumbs)          │  │
│  │ 📊     │  │  ├─────────────────────────────────────────────────────────┤  │
│  │ 🔍     │  │  │                                                         │  │
│  │ ⚠️     │  │  │         Content Grid / Tables / Forms                   │  │
│  │ 🛡️     │  │  │                                                         │  │
│  │ 📋     │  │  │                                                         │  │
│  │ 🏢     │  │  │                                                         │  │
│  │ 📈     │  │  │                                                         │  │
│  │ ⚙️     │  │  │                                                         │  │
│  └────────┘  │  └─────────────────────────────────────────────────────────┘  │
│             │                                                               │
└─────────────┴───────────────────────────────────────────────────────────────┘
```

#### Side Navigation (Collapsible to 72px)
```yaml
Navigation Groups:
  - DASHBOARD (role-specific default)
  - ASSESSMENTS
    - Self Assessments
    - Gap Analysis
    - Maturity Trends
    - Checklists
  - ASSETS
    - Asset Inventory
    - Software Catalog
    - Data Assets
    - Reviews
  - RISKS
    - Risk Register
    - Risk Appetite
    - KRIs
    - Scenarios
    - Heatmap
  - INCIDENTS
    - Active Incidents
    - Playbooks
    - CIRT Management
    - Post-Incident Reviews
  - VENDORS
    - Vendor Register
    - Assessments
    - SLAs
  - COMPLIANCE
    - Controls
    - Non-Compliances
    - Dispensations
  - AUDITS
    - Audit Schedule
    - Findings
  - REPORTS
    - Dashboard Builder
    - Report Templates
    - Scheduled Reports
  - ADMINISTRATION (role-gated)
    - Users & Roles
    - Workflows
    - Documents
    - Training
    - Settings
```

### 2. Data Display Components

#### Metric Card (KPI)
```
┌────────────────────────────────────────────────────────────┐
│  Maturity Score                          📈  +2.3% vs Q3   │
│                                                               │
│        3.42 / 4.00                                           │
│        ████████████████████████░░ 85%                        │
│                                                               │
│  Tier 3: Repeatable          Last updated: 2026-12-15      │
└────────────────────────────────────────────────────────────┘
```

#### Status Badge Variants
```yaml
Sizes: sm (20px), md (24px), lg (32px)
Variants:
  - success: Green bg + white text → "Compliant", "Resolved", "Healthy"
  - warning: Amber bg + dark text → "Partial", "At Risk", "Pending"
  - danger: Red bg + white text → "Non-Compliant", "Critical", "Overdue"
  - info: Blue bg + white text → "In Progress", "Under Review"
  - neutral: Gray bg + dark text → "Draft", "Not Assessed", "N/A"
  - outline: Transparent + colored border → secondary states
```

#### Data Table (Responsive)
```
Desktop (>1024px):                    Tablet (768-1024px):              Mobile (<768px):
┌─────────────────────────────┐       ┌───────────────────────┐         ┌──────────────┐
│ ☐ Asset Name  Type  Crit... │       │ ☐ Asset Name  Crit... │         │ ▼ Server-001 │
├─────────────────────────────┤       ├───────────────────────┤         │  Type: HW    │
│ ☐ Server-001  HW   HIGH  ●  │       │ ☐ Server-001  HIGH  ● │         │  Crit: HIGH  │
│ ☐ DB-Cluster  SW   CRIT ●  │  →    │ ☐ DB-Cluster  CRIT ●  │  →      │  Owner: J.D. │
│ ☐ Net-FW-01   NW   MED   ●  │       │ ☐ Net-FW-01   MED   ● │         │  Status: ●   │
└─────────────────────────────┘       └───────────────────────┘         │  [View] [Edit]│
Features:                            Stacked cards                   Expandable cards
- Sortable columns                   with priority columns           with all fields
- Multi-select                       shown                           - Swipe actions
- Column visibility                  - Horizontal scroll             - Pull to refresh
- Row expansion                      for secondary cols
- Inline actions                     - Condensed pagination
- Virtual scrolling (10k+ rows)
```

#### Risk Heatmap Widget
```
         INHERENT RISK
         ▼
    ┌─────────────────────────────────┐
    │ CRITICAL │  2  │  5  │  3  │  0 │
    │ HIGH     │  1  │  8  │ 12  │  4 │
    │ MEDIUM   │  0  │  3  │ 15  │  7 │
    │ LOW      │  0  │  0  │  4  │  6 │
    │          └──────────────────────┘
    │          LOW  MEDIUM HIGH CRITICAL
    │                    RESIDUAL RISK →
    │
    │ Color intensity = count (darker = more)
    │ Hover: tooltip with risk titles
    │ Click: filter risk register
    └─────────────────────────────────┘
```

#### Maturity Radar Chart
```
         PREPARE
           │
           │    ● Target (3.5)
           │   / \
           │  /   \
      IDEN  ●-----● PROTECT
       \   / \   / \
        ●   ●   ●   ●
         \ /     \ /
          ●       ●
        DETECT  RESPOND
         \       /
          ●─────●
           \   /
          RECOVER
           │
        REPORTING

Legend: ● Current  ○ Target  Gap shaded
Interactive: hover for scores, click to drill into function
```

### 3. Form Components

#### Assessment Response Form (Per Subcategory)
```
┌────────────────────────────────────────────────────────────────────┐
│ PG-03.2 Risk appetite/tolerance defined                    [?]     │
│ ────────────────────────────────────────────────────────────────── │
│ The organization shall define the Risk Appetite (amount of risk    │
│ the Organization is prepared to accept to achieve its objectives)  │
│ in terms of combinations of frequency and magnitude of risk to     │
│ absorb the loss, e.g., financial loss and reputation damage.       │
│                                                                    │
│ Informative References:                                            │
│  • ISO 27001:2022 Clause 6.1.3                                    │
│  • NIST CSF 2.0 ID.RM-1                                           │
│  • ICT v4 Ch.3.1.3.1-4                                            │
│                                                                    │
│ Maturity Criteria:                                                 │
│ Tier 1: No formal risk appetite documented                         │
│ Tier 2: Risk appetite documented but not quantified               │
│ Tier 3: Quantified risk appetite with tolerance matrix, approved  │
│ Tier 4: Dynamic risk appetite with real-time monitoring           │
│ ────────────────────────────────────────────────────────────────── │
│ Current Maturity:  ○ Tier 1   ○ Tier 2   ● Tier 3   ○ Tier 4      │
│ Target Maturity:   ○ Tier 1   ○ Tier 2   ○ Tier 3   ● Tier 4      │
│                                                                    │
│ Evidence: [+ Add Evidence]                                         │
│ ┌──────────────────────────────────────────────────────────────┐  │
│ │ 📄 Risk_Appetite_Statement_v3.pdf          Approved 2026-06  │  │
│ │ 📄 Risk_Tolerance_Matrix.xlsx                Valid until 2027 │  │
│ │ 🔗 Board_Minutes_2026-05-15.pdf              Linked           │  │
│ └──────────────────────────────────────────────────────────────┘  │
│                                                                    │
│ Notes: [________________________________________________________]  │
│                                                                    │
│ [Not Applicable]  Justification: [______________________________] │
│                                                                    │
│                    [Save Draft]  [Submit for Review]              │
└────────────────────────────────────────────────────────────────────┘
```

#### Risk Assessment Form (Multi-step Wizard)
```
Step 1/5: Identification          Step 2/5: Analysis           Step 3/5: Evaluation
┌──────────────────────────┐     ┌──────────────────────────┐   ┌──────────────────────────┐
│ Asset: [Search/Select ▼] │     │ Method: ○ Qualitative    │   │ Inherent Rating: [CRITICAL▼]│
│                          │     │         ○ Quantitative   │   │ Residual Rating: [HIGH ▼]  │
│ Title: [______________]  │     │ Impact: [HIGH ▼]         │   │ Target Rating: [MEDIUM ▼]  │
│ Category: [OPERATIONAL▼] │     │ Likelihood: [LIKELY ▼]   │   │                          │
│ Threat Source: [_______] │     │                          │   │ [Prev]          [Next]    │
│ Vulnerability: [________]│     │ [Prev]          [Next]   │   └──────────────────────────┘
│                          │     └──────────────────────────┘
│ [Prev]          [Next]   │
└──────────────────────────┘

Step 4/5: Treatment               Step 5/5: Review & Submit
┌──────────────────────────┐     ┌──────────────────────────┐
│ Strategy: [MITIGATE ▼]   │     │ Summary:                 │
│                          │     │ • Asset: Core Banking DB │
│ Action: [______________] │     │ • Risk: SQL Injection    │
│ Owner: [Search User ▼]   │     │ • Inherent: CRITICAL     │
│ Due Date: [📅 ________]  │     │ • Residual: HIGH         │
│ Cost Est: [__________]   │     │ • Treatment: WAF + Code  │
│                          │     │   Review                 │
│ Evidence: [+ Add]        │     │                          │
│                          │     │ [Back]  [Submit for      │
│ [Prev]          [Next]   │     │          Approval]       │
└──────────────────────────┘     └──────────────────────────┘
```

### 4. Feedback Components

#### Toast Notifications
```
Position: Top-right (desktop), Bottom (mobile)
Variants:
  Success:  ✅  Assessment submitted for review
  Warning:  ⚠️  3 gaps approaching due date
  Error:    ❌  Failed to generate report
  Info:     ℹ️  New vendor assessment assigned

Auto-dismiss: 5s (success/info), 8s (warning), persistent (error)
Actions: [Dismiss] [View] [Retry]
Stacking: Max 3 visible, older collapse into "+N more"
```

#### Empty States
```
┌─────────────────────────────────────────┐
│                                         │
│        📭  No assessments yet           │
│                                         │
│   Get started by creating your first    │
│   self-assessment against the CSF 2026  │
│   framework.                            │
│                                         │
│        [Create Assessment]              │
│                                         │
└─────────────────────────────────────────┘
```

#### Loading States
```yaml
Page: Skeleton screens (gray pulses matching layout)
Table: Row skeletons (3-5 rows)
Chart: Blurred placeholder + spinner
Button: Spinner + disabled state
Form: Field-level skeleton while fetching options
```

---

## Key Screen Wireframes

### 1. CISO Dashboard (Default Landing)
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ Bangladesh Bank Cybersecurity Platform          Entity: Sonali Bank ▼  🔔 👤 │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  📊 EXECUTIVE DASHBOARD                                    [Customize] [⋮]  │
│  ────────────────────────────────────────────────────────────────────────  │
│                                                                             │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐       │
│  │ MATURITY     │ │ OPEN RISKS   │ │ ACTIVE INC.  │ │ COMPLIANCE   │       │
│  │ 3.42 / 4.00  │ │ 23 Total     │ │ 3 Critical   │ │ 94.2%        │
│  │ ████████░░   │ │ 🔴 5  🟠 8   │ │ 🔴 3  🟠 7   │ │ ██████████░  │
│  │ Tier 3       │ │ 🟡 10        │ │ 🟡 12        │ │ 47/50 Ctrl   │
│  │ +0.15 vs Q3  │ │ 4 Overdue    │ │ 2 SLA Breach │ │ 3 Non-Comp   │
│  └──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘       │
│                                                                             │
│  ┌────────────────────────────────────────┐ ┌────────────────────────────┐ │
│  │ MATURITY BY FUNCTION (Radar)           │ │ RISK HEATMAP               │ │
│  │                                        │ │                            │ │
│  │        PREPARE (3.6)                   │ │  Inherent → Residual       │ │
│  │       /          \                     │ │  C:  2→0  5→1  3→2  0→0   │ │
│  │  IDEN ●──────────● PROT                │ │  H:  1→0  8→2  12→5  4→1  │ │
│  │     / \        / \                     │ │  M:  0→0  3→1  15→8  7→3  │ │
│  │    ●   ●──────●   ●                    │ │  L:  0→0  0→0  4→2  6→4   │ │
│  │     \ /        \ /                     │ │                            │ │
│  │      ●────────●                        │ │  Color = count             │ │
│  │   DETECT   RESPOND                     │ │                            │ │
│  │     \        /                         │ │  [View Full Heatmap]       │ │
│  │      ●──────●                          │ └────────────────────────────┘ │
│  │     RECOVER                            │                                │
│  │      │                                 │ ┌────────────────────────────┐ │
│  │   REPORT (3.2)                         │ │ TOP 5 GAPS BY SEVERITY     │ │
│  │                                        │ │                            │ │
│  │ ● Current  ○ Target                    │ │ 🔴 PG-09.2 Vendor monitor  │ │
│  │ Gap shaded                             │ │ 🔴 ID-04.6 Risk scenarios  │ │
│  │                                        │ │ 🟠 PR-04.8 Patch mgmt SLA  │ │
│  └────────────────────────────────────────┘ │ 🟠 DE-02.3 Network monitor │ │
│                                             │ 🟡 RC-07.1 Recovery KPIs   │ │
│                                             │                            │ │
│                                             │ [View All Gaps]            │ │
│                                             └────────────────────────────┘ │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐  │
│  │ RECENT ACTIVITY                                      [View All]     │  │
│  ├─────────────────────────────────────────────────────────────────────┤  │
│  │ 10:32  Assessment "Q4 2026 CSF" submitted for review      [View]   │  │
│  │ 09:15  Incident INC-2026-000421 contained                   [View]   │  │
│  │ 08:45  Vendor "CloudTech Ltd" assessment overdue            [View]   │  │
│  │ 07:30  Gap PR-04.8 remediation completed                    [View]   │  │
│  │ 12/15  Board compliance pack generated                      [Download]│ │
│  └─────────────────────────────────────────────────────────────────────┘  │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 2. Assessment List & Detail
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ ASSESSMENTS                                              [+ New Assessment]  │
├─────────────────────────────────────────────────────────────────────────────┤
│ Filter: [Framework ▼] [Status ▼] [Period ▼] [Search...]        [Export]   │
├─────────────────────────────────────────────────────────────────────────────┤
│ ☐  Framework    │ Period           │ Type            │ Status       │ Score │ Actions   │
├─────────────────┼──────────────────┼─────────────────┼──────────────┼───────┼───────────┤
│ ☐  CSF 2026     │ Q4 2026          │ Self-Assessment │ IN_PROGRESS  │ 3.2   │ [Continue]│
│ ☐  CSF 2026     │ Q3 2026          │ Self-Assessment │ APPROVED     │ 3.42  │ [View]    │
│ ☐  ICT v4       │ H2 2026          │ Regulatory      │ PUBLISHED    │ 91%   │ [Export]  │
│ ☐  CSF 2026     │ Q2 2026          │ Third-Party     │ ARCHIVED     │ 3.1   │ [View]    │
│ ☐  ISO 27001    │ 2026             │ Certification   │ IN_PROGRESS  │ -     │ [Continue]│
└─────────────────┴──────────────────┴─────────────────┴──────────────┴───────┴───────────┘

[Click row → Slide-over Detail Panel]
┌─────────────────────────────────────────────────────────────────────────────┐
│ ◀  CSF 2026 - Q4 2026 Self-Assessment                              [×]      │
├─────────────────────────────────────────────────────────────────────────────┤
│ Status: IN_PROGRESS (67% complete)                    Assessor: M. Rahman  │
│ Period: Oct 1 - Dec 31, 2026                            Reviewer: S. Islam  │
│ Started: 2026-10-15                          Target Completion: 2026-12-20 │
├─────────────────────────────────────────────────────────────────────────────┤
│ PROGRESS BY FUNCTION                                                        │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ PREPARATION & GOVERN    ████████████░░░░░░░░░░░░░░░░  45% (5/11 cat)   │ │
│ │ IDENTIFY                ████████████████████░░░░░░░░░░░  78% (7/9 cat)  │ │
│ │ PROTECT                 ████████████████████████░░░░░░░  92% (9/10 cat) │ │
│ │ DETECT                  ████████████████░░░░░░░░░░░░░░  60% (2/4 cat)   │ │
│ │ RESPOND                 ████████████████████░░░░░░░░░░░  80% (5/7 cat)  │ │
│ │ RECOVER                 ████████████████░░░░░░░░░░░░░░  55% (3/7 cat)   │ │
│ │ REPORTING               ████████████░░░░░░░░░░░░░░░░░░  40% (2/5 cat)   │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
├─────────────────────────────────────────────────────────────────────────────┤
│ GAP SUMMARY: 12 Open (🔴 3 Critical, 🟠 5 High, 🟡 4 Medium)              │
│                                                                             │
│ TOP GAPS:                                                                   │
│ 🔴 PG-09.2  Vendor continuous monitoring not implemented          [View]   │
│ 🔴 ID-04.6  Risk scenario library incomplete                      [View]   │
│ 🟠 PR-04.8  Patch management SLA breach > 30 days                 [View]   │
│                                                                             │
│ [Continue Assessment]  [Submit for Review]  [Export Progress Report]      │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 3. Asset Inventory (with Dependency Graph)
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ ASSET INVENTORY                                    [+ Add Asset] [Import]   │
├─────────────────────────────────────────────────────────────────────────────┤
│ [Search assets...]  [Type ▼] [Classification ▼] [Criticality ▼] [Status ▼] │
├─────────────────────────────────────────────────────────────────────────────┤
│ ☐  Asset Tag     │ Name              │ Type      │ Class.     │ Crit.  │ St │
├──────────────────┼───────────────────┼───────────┼────────────┼────────┼────┤
│ ☐  SVR-DB-001    │ Core Banking DB   │ HW        │ RESTRICTED │ 🔴 MIS │ ●  │
│ ☐  APP-CBS-001   │ Core Banking App  │ SW        │ RESTRICTED │ 🔴 MIS │ ●  │
│ ☐  NET-FW-001    │ Perimeter FW      │ NW        │ CONFIDENT  │ 🟠 HIG │ ●  │
│ ☐  DC-DHAKA-01   │ Dhaka Data Center │ FACILITY  │ INTERNAL   │ 🟠 HIG │ ●  │
│ ☐  VEN-AWS-001   │ AWS Prod Account  │ CLOUD     │ CONFIDENT  │ 🟠 HIG │ ●  │
└──────────────────┴───────────────────┴───────────┴────────────┴────────┴────┘

[Click row → Right Panel Detail]
┌─────────────────────────────────────────────────────────────────────────────┐
│ ◀  SVR-DB-001: Core Banking Database Server                          [×]   │
├─────────────────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐  Classification: ● RESTRICTED    Criticality: 🔴 MISSION │
│  │  [QR Code]   │  Type: HARDWARE > Server          Status: ● ACTIVE       │
│  └──────────────┘  Location: DC-DHAKA-01 / Rack A-12   Owner: J. Karim      │
│                    Custodian: S. Ahmed             Vendor: Dell (VEN-DELL)   │
│                    Model: PowerEdge R750           Serial: 7XK9M2           │
│                    OS: RHEL 9.2                  IP: 10.10.20.15            │
│                    Purchase: 2024-03-15            Warranty: 2027-03-15     │
│                    EOL: 2029-03-15                 EOS: 2029-09-15          │
├─────────────────────────────────────────────────────────────────────────────┤
│ DEPENDENCY GRAPH                                      [Full Screen]         │
│                                                                             │
│    [APP-CBS-001] ◄─── DEPENDS_ON ─── [SVR-DB-001] ─── HOSTS ─── [DC-DHAKA-01]│
│       │                                                │                    │
│       │ BACKS_UP                                    CONTAINS               │
│       ▼                                                ▼                    │
│    [SVR-BKP-001]                              [NET-SW-001, NET-SW-002]     │
│                                                                             │
│ Legend: █ Critical path  ░ Standard  ═ Data flow  ── Network              │
├─────────────────────────────────────────────────────────────────────────────┤
│ SOFTWARE INSTALLED                          VULNERABILITIES (3)            │
│ ┌─────────────────────────────────────┐  ┌─────────────────────────────┐   │
│ │ PostgreSQL 15.4        ✓ Licensed   │  │ CVE-2024-1234  HIGH  ✓ Patched│ │
│ │ OpenSSL 3.0.12         ✓ Licensed   │  │ CVE-2024-5678  MEDIUM  ⏳ 14d  │ │
│ │ Dell OMSA 10.5         ✓ Licensed   │  │ CVE-2024-9012  LOW     ✓ WONTFIX│ │
│ └─────────────────────────────────────┘  └─────────────────────────────┘   │
│                                                                             │
│ COMPLIANCE: CSF 2026 ID-01.1 ✓  ID-01.2 ✓  ID-01.3 ✓  ID-01.7 ⏳ Due    │
│             ICT v4 5.1.2.1 ✓  5.1.2.2 ✓  5.1.2.3 ✓  5.1.3 ✓            │
│                                                                             │
│ [Edit Asset] [Add Dependency] [Run Scan] [View Evidence] [History]        │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 4. Incident Response Workspace
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ INCIDENT: INC-2026-000421  🔴 CRITICAL  Status: CONTAINED          [⋮]      │
├─────────────────────────────────────────────────────────────────────────────┤
│ Title: Suspected Ransomware on File Server Cluster                          │
│ Detected: 2026-12-17 06:14:22  │  Source: SIEM Alert (Cortex XDR)          │
│ Reporter: SOC Analyst A. Hasan  │  Assignee: CIRTL - R. Mahmood            │
│ Playbook: Ransomware Response v2.1  │  SLA Response: ✓ MET (12 min)        │
│ SLA Resolution: ⏳ 4h 23m remaining  │  Regulatory Notification: ✓ SENT     │
├─────────────────────────────────────────────────────────────────────────────┤
│ TIMELINE                                              [+ Add Event]        │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ 06:14  🔴 DETECTED     SIEM Alert: Mass file encryption on FS-CLUSTER  │ │
│ │ 06:18  🔵 TRIAGED      CIRTL confirmed ransomware, severity CRITICAL   │ │
│ │ 06:20  🟡 ASSIGNED     Playbook "Ransomware v2.1" auto-executed        │ │
│ │ 06:22  🟠 CONTAINMENT  Network isolation of FS-CLUSTER VLAN completed  │ │
│ │ 06:35  🔵 EVIDENCE     Forensic image of FS-001, FS-002 collected      │ │
│ │ 06:45  🟣 ERADICATION  Malware removal started on all affected hosts   │ │
│ │ 07:10  🟢 CONTAINED    Encryption stopped, no lateral movement detected│ │
│ │ 07:15  📢 COMMUNICATED BB notified (INC-2026-000421), Customers informed│ │
│ │ 08:30  🟢 RECOVERING   Restore from backup initiated (RPO: 4hr met)     │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
├─────────────────────────────────────────────────────────────────────────────┤
│ TASKS (from Playbook)                                        [Progress: 7/12]│
│ ☑ Isolate affected VLAN          ☑ Collect forensic images                 │
│ ☑ Notify CIRT                    ☑ Notify Bangladesh Bank                  │
│ ☑ Notify customers               ☐ Complete malware eradication            │
│ ☐ Verify backup integrity        ☐ Restore file servers                    │
│ ☐ Validate restoration           ☐ Post-incident review (schedule)         │
│ ☐ Update detection rules         ☐ Lessons learned documentation           │
├─────────────────────────────────────────────────────────────────────────────┤
│ EVIDENCE CHAIN OF CUSTODY                                         [+ Add]   │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ EVD-001  FS-001 Forensic Image     Collected: 06:35  By: R. Mahmood   │ │
│ │          SHA256: a3f2...             Custody: R. Mahmood → Evidence    │ │
│ │          Storage: Forensic Locker A3  Retention: 2031-12-17            │ │
│ ├─────────────────────────────────────────────────────────────────────────┤ │
│ │ EVD-002  Network PCAP (06:14-06:30) Collected: 06:40  By: SOC Team     │ │
│ │          SHA256: 7k9m...             Custody: SOC → Evidence Locker    │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
├─────────────────────────────────────────────────────────────────────────────┤
│ COMMUNICATIONS                                                [+ Send]      │
│ ✅ 06:30  EMAIL → CIML (MD)              "Critical Incident: Ransomware"   │
│ ✅ 06:35  EMAIL → CIMC (HOICTD)          "CIRT Activated"                  │
│ ✅ 07:15  PORTAL → BANGLADESH BANK       "INC-2026-000421 Initial Report"  │
│ ✅ 07:20  EMAIL → AFFECTED CUSTOMERS     "Service Disruption Notice"       │
│ ⏳ 10:00  SCHEDULED → BOARD              "Executive Summary (draft)"       │
├─────────────────────────────────────────────────────────────────────────────┤
│                    [Mark Resolved]  [Schedule PIR]  [Generate Report]      │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 5. Vendor Risk Dashboard
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ VENDOR RISK MANAGEMENT                              [+ Add Vendor]         │
├─────────────────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐       │
│  │ ACTIVE       │ │ CRITICAL     │ │ OVERDUE      │ │ AVG RISK     │       │
│  │ VENDORS      │ │ TIER         │ │ ASSESSMENTS  │ │ SCORE        │       │
│  │ 47           │ │ 8            │ │ 3            │ │ 6.2 / 10     │       │
│  └──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘       │
│                                                                             │
│ [Search vendors...] [Tier ▼] [Status ▼] [Risk Rating ▼] [Assessment Due ▼] │
├─────────────────────────────────────────────────────────────────────────────┤
│ ☐  Vendor            │ Tier      │ Status   │ Data Access │ Last Assess │ Next Due  │ Score │
├──────────────────────┼───────────┼──────────┼─────────────┼─────────────┼───────────┼───────┤
│ ☐  CloudTech Ltd     │ 🔴 CRIT   │ ACTIVE   │ HIGH (PII)  │ 2026-06-15  │ 🔴 OVERDUE │ 7.8   │
│ ☐  DataSoft BD       │ 🟠 HIGH   │ ACTIVE   │ MEDIUM      │ 2026-09-20  │ 2027-03-20 │ 5.4   │
│ ☐  SecureNet Ltd     │ 🟠 HIGH   │ ACTIVE   │ HIGH        │ 2026-08-10  │ 2027-02-10 │ 6.1   │
│ ☐  PaySys Global     │ 🔴 CRIT   │ ACTIVE   │ V. HIGH     │ 2026-11-05  │ 2027-05-05 │ 8.2   │
│ ☐  InfraBuild Co     │ 🟡 MED    │ ACTIVE   │ LOW         │ 2026-07-01  │ 2027-01-01 │ 4.3   │
└──────────────────────┴───────────┴──────────┴─────────────┴─────────────┴───────────┴───────┘

[Click → Slide-over Detail]
┌─────────────────────────────────────────────────────────────────────────────┐
│ ◀  CloudTech Ltd  🔴 CRITICAL TIER                                  [×]      │
├─────────────────────────────────────────────────────────────────────────────┤
│ Contact: A. Rahman (CTO)  │  a.rahman@cloudtech.bd  │  +880-17XX-XXXXXX   │
│ Contract: 2024-01-15 → 2027-01-14  │  Value: ৳4.2 Cr/yr  │  Auto-renew: ✓  │
│ Data Processing Agreement: ✓  │  Right to Audit: ✓  │  Insurance: ✓       │
│ Certifications: ISO 27001:2022, SOC 2 Type II, PCI DSS v4.0               │
├─────────────────────────────────────────────────────────────────────────────┤
│ LATEST ASSESSMENT (SIG Lite v2)           SLA COMPLIANCE                  │
│ ┌─────────────────────────────────────┐  ┌─────────────────────────────┐   │
│ │ Overall Score: 7.8/10               │  │ Uptime:       99.97% ✓     │   │
│ │ Risk Rating: HIGH                   │  │ Response:     12 min ✓     │   │
│ │ Status: APPROVED                    │  │ Resolution:   3.2 hr ⚠     │   │
│ │ Assessed: 2026-06-15                │  │ Backup RPO:   4 hr ✓       │   │
│ │ Next Due: 2026-12-15  🔴 OVERDUE    │  │ Security:     98% ✓        │   │
│ └─────────────────────────────────────┘  └─────────────────────────────┘   │
│                                                                             │
│ KEY FINDINGS:                                                               │
│ 🔴 No continuous monitoring integration (SIEM feed missing)                │
│ 🟠 Incident response SLA 4hr vs contracted 2hr                             │
│ 🟡 DR test not conducted in last 12 months                                 │
│                                                                             │
│ REMEDIATION PLAN:                                                           │
│ 1. SIEM integration by 2027-01-31 (Owner: Vendor PM)                       │
│ 2. SLA amendment for incident response by 2027-02-15                       │
│ 3. Joint DR test scheduled 2027-03-01                                      │
│                                                                             │
│ [Initiate Re-assessment]  [View Questionnaire]  [Download Report]         │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 6. Compliance Controls Testing
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ COMPLIANCE CONTROLS (ICT v4)                    [Filter] [Export]         │
├─────────────────────────────────────────────────────────────────────────────┤
│ Framework: [ICT v4 ▼]  Chapter: [All ▼]  Status: [All ▼]  Owner: [All ▼]  │
├─────────────────────────────────────────────────────────────────────────────┤
│ ☐  Ctrl ID      │ Statement                                    │ Ch │ St │ Own │
├─────────────────┼──────────────────────────────────────────────┼────┼────┼─────┤
│ ☐  5.1.2.1     │ All ICT assets identified and labeled        │ 5  │ ✓  │ J.K │
│ ☐  5.1.2.2     │ ICT asset inventory with essential details   │ 5  │ ✓  │ J.K │
│ ☐  5.1.2.3     │ Inventory reviewed and updated periodically  │ 5  │ ⏳  │ J.K │
│ ☐  5.1.2.4     │ Inventory protected from unauthorized access │ 5  │ ✓  │ S.A │
│ ☐  5.1.3.1     │ Software license compliance                  │ 5  │ 🔴  │ M.R │
│ ☐  5.2.1       │ Data center physical security                │ 5  │ ✓  │ F.H │
│ ☐  5.3.1       │ Data classification implemented              │ 5  │ ✓  │ J.K │
│ ☐  5.4.1       │ Server hardening baseline                    │ 5  │ 🟠  │ S.A │
│ ☐  5.5.1       │ Network segmentation and firewall rules      │ 5  │ ✓  │ F.H │
│ ☐  5.11.1      │ Patch management process                     │ 5  │ 🔴  │ S.A │
│ ☐  6.1.1       │ Threat and vulnerability management          │ 6  │ 🟠  │ R.M │
│ ☐  6.2.1       │ VAPT conducted annually                      │ 6  │ ✓  │ R.M │
│ ☐  8.1.1       │ User identity lifecycle management           │ 8  │ ✓  │ M.R │
│ ☐  8.3.1       │ Privileged access management                 │ 8  │ 🟠  │ M.R │
│ ☐  9.1.1       │ Business continuity plan                     │ 9  │ ✓  │ BCP │
│ ☐  11.4.1      │ Internet banking security                    │ 11 │ ✓  │ S.A │
└─────────────────┴──────────────────────────────────────────────┴────┴────┴─────┘

[Click → Test Control Detail]
┌─────────────────────────────────────────────────────────────────────────────┐
│ ◀  CONTROL 5.11.1: Patch Management Process                        [×]      │
├─────────────────────────────────────────────────────────────────────────────┤
│ Chapter 5.11 - System Upgrade and Patch Management                         │
│ Statement: The Organization shall establish a patch management process...  │
│ Criticality: HIGH  │  Testing Freq: MONTHLY  │  Automation: PARTIAL        │
│ Owner: S. Ahmed  │  Reviewer: R. Mahmood  │  Last Tested: 2026-11-15     │
│ Next Due: 2026-12-15  ⏳ 5 DAYS                                           │
├─────────────────────────────────────────────────────────────────────────────┤
│ EVIDENCE REQUIREMENTS:                                                      │
│ ✅ Patch management policy document                                       │
│ ✅ Vulnerability scan reports (monthly)                                   │
│ ⏳ Patch deployment logs (last 30 days) - MISSING                        │
│ ✅ Critical patch SLA compliance report                                   │
│ ❌ Exception approval records - MISSING                                   │
│ ✅ Patch testing results (UAT)                                            │
├─────────────────────────────────────────────────────────────────────────────┤
│ TEST RESULTS (Last Assessment):                                             │
│ Test 1: Policy exists and approved                    → PASS              │
│ Test 2: Vuln scans run monthly                        → PASS              │
│ Test 3: Critical patches deployed within 72hr SLA    → FAIL (avg 96hr)    │
│ Test 4: Patch deployment logged                       → FAIL (gaps found) │
│ Test 5: Exceptions documented and approved           → FAIL (missing)     │
│ Test 6: UAT performed before production              → PASS              │
│                                                                             │
│ OVERALL: PARTIAL (3/6 tests passed)                                         │
│                                                                             │
│ NON-COMPLIANCE CREATED: NC-2026-00234 (HIGH)                               │
│ [View Non-Compliance]  [Create Remediation Task]  [Re-test]               │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 7. Report Builder & Dashboard Designer
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ REPORT BUILDER                                            [Save] [Preview]  │
├─────────────────────────────────────────────────────────────────────────────┤
│ Template: [Board Compliance Pack ▼]    Format: [PDF ▼]  Schedule: [Quarterly]│
│                                                                             │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ SECTIONS                                        [+ Add Section]         │ │
│ ├─────────────────────────────────────────────────────────────────────────┤ │
│ │ ☑ 1. Executive Summary                    [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 2. Maturity Overview (Radar + Trends)   [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 3. Risk Heatmap & Top Risks             [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 4. Incident Summary                     [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 5. Compliance Status by Framework       [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 6. Vendor Risk Summary                  [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 7. Gap Analysis & Remediation Status    [Configure] [↑] [↓] [🗑]     │ │
│ │ ☑ 8. Training & Awareness Metrics         [Configure] [↑] [↓] [🗑]     │ │
│ │ ☐ 9. Appendix: Detailed Control Status    [Configure] [↑] [↓] [🗑]     │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                             │
│ SECTION CONFIGURATION (Maturity Overview):                                  │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ Title: Cybersecurity Maturity Overview                                  │ │
│ │ Charts: [Radar] [Trend Line] [Function Bar]                             │ │
│ │ Periods: Last 4 quarters                                                │ │
│ │ Compare: [Current] [Target] [Peer Avg (anon)] [Prev Period]            │ │
│ │ Filters: Entity: [Current ▼] [All Subsidiaries]                         │ │
│ │ Page Break: After section                                               │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                             │
│ RECIPIENTS & DELIVERY:                                                      │
│ To: [CISO, CIO, CRO, CEO/MD, Board Secretary]                              │
│ CC: [Internal Audit, Compliance]                                           │
│ Delivery: [Email] [Portal] [API Webhook]                                   │
│                                                                             │
│ [Generate Now]  [Save Template]  [Schedule]                                │
└─────────────────────────────────────────────────────────────────────────────┘
```

### 8. Mobile Responsive Views
```
┌─────────────────────────────────────────────────────────────────────────────┐
│ MOBILE: CISO Dashboard (375px width)                                        │
├─────────────────────────────────────────────────────────────────────────────┤
│ ☰ Sonali Bank ▼        🔔 3    👤                                        │
├─────────────────────────────────────────────────────────────────────────────┤
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ MATURITY SCORE                                  📈 +2.3%               │ │
│ │ 3.42 / 4.00  ████████████████████████░░ 85%  Tier 3                   │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                             │
│ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│ │ OPEN RISKS  │ │ ACTIVE INC. │ │ COMPLIANCE  │ │ VENDORS     │           │
│ │ 23 Total    │ │ 3 Critical  │ │ 94.2%       │ │ 3 Overdue   │           │
│ │ 🔴5 🟠8 🟡10│ │ 🔴3 🟠7 🟡12│ │ 47/50 Ctrl  │ │ ⚠️ Assessment│           │
│ └─────────────┘ └─────────────┘ └─────────────┘ └─────────────┘           │
│                                                                             │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ MATURITY BY FUNCTION                            [Swipe for Radar]     │ │
│ │ PREPARE ████████░░ 3.6                                                    │ │
│ │ IDENTIFY ████████████░░ 3.8                                              │ │
│ │ PROTECT ████████████████░░ 3.9                                           │ │
│ │ DETECT ████████░░░░ 3.2                                                  │ │
│ │ RESPOND ████████████░░ 3.7                                               │ │
│ │ RECOVER ████████░░░░ 3.3                                                 │ │
│ │ REPORTING ██████░░░░ 3.2                                                 │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                             │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ TOP GAPS                                            [View All]         │ │
│ │ 🔴 PG-09.2 Vendor monitoring        🔴 ID-04.6 Risk scenarios         │ │
│ │ 🟠 PR-04.8 Patch SLA breach         🟠 DE-02.3 Network monitoring     │ │
│ │ 🟡 RC-07.1 Recovery KPIs                                                     │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                             │
│ [Floating Action Button: +] → New Assessment / New Incident / New Asset    │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Accessibility Checklist

| Requirement | Implementation |
|-------------|----------------|
| **Keyboard Navigation** | All interactive elements reachable via Tab, Enter/Space to activate, Escape to close |
| **Focus Indicators** | 2px solid `primary-500` outline with 2px offset, never `outline: none` |
| **Color Contrast** | Minimum 4.5:1 for text, 3:1 for UI components (WCAG AA) |
| **Color Independence** | Status never conveyed by color alone (icons + text + color) |
| **Screen Readers** | Semantic HTML, ARIA labels, live regions for toasts/alerts, table headers |
| **Text Scaling** | Supports 200% zoom without horizontal scroll, rem-based sizing |
| **Motion Reduction** | Respects `prefers-reduced-motion`, disable non-essential animations |
| **Language** | `lang="en"` / `lang="bn"`, RTL support for Bengali, font fallback |
| **Forms** | Labels associated with inputs, error messages linked via `aria-describedby` |
| **Tables** | `<th scope="col">`, row headers for complex tables, sortable announcements |

---

## Internationalization (i18n)

### Supported Locales
| Locale | Code | Direction | Font Fallback |
|--------|------|-----------|---------------|
| English | `en` | LTR | Inter |
| Bengali | `bn` | RTL | Noto Sans Bengali, Hind Siliguri |

### Translation Keys Structure
```json
{
  "common": {
    "save": "Save",
    "cancel": "Cancel",
    "delete": "Delete",
    "edit": "Edit",
    "view": "View",
    "search": "Search",
    "filter": "Filter",
    "export": "Export",
    "loading": "Loading...",
    "noData": "No data available",
    "confirmDelete": "Are you sure you want to delete {{item}}?"
  },
  "navigation": {
    "dashboard": "Dashboard",
    "assessments": "Assessments",
    "assets": "Assets",
    "risks": "Risks",
    "incidents": "Incidents",
    "vendors": "Vendors",
    "compliance": "Compliance",
    "audits": "Audits",
    "reports": "Reports",
    "admin": "Administration"
  },
  "assessment": {
    "currentMaturity": "Current Maturity",
    "targetMaturity": "Target Maturity",
    "evidence": "Evidence",
    "notes": "Notes",
    "notApplicable": "Not Applicable",
    "submitForReview": "Submit for Review",
    "approved": "Approved",
    "inProgress": "In Progress"
  }
}
```

---

## Performance Budgets

| Metric | Target |
|--------|--------|
| Initial Load (TTI) | < 3s on 3G |
| Dashboard Load | < 2s |
| Assessment Form (200 subcategories) | < 1.5s |
| Asset Table (10k rows, virtualized) | < 500ms |
| Report Generation (PDF, 50 pages) | < 30s |
| API Response (p95) | < 500ms |
| Bundle Size (gzipped) | < 500KB initial, < 2MB total |
| Lighthouse Score | > 90 (Performance, Accessibility, Best Practices, SEO) |

---

## Browser Support

| Browser | Version | Support Level |
|---------|---------|---------------|
| Chrome | 118+ | Full |
| Firefox | 119+ | Full |
| Safari | 17+ | Full |
| Edge | 118+ | Full |
| Mobile Safari | iOS 17+ | Full |
| Chrome Mobile | Android 13+ | Full |

---

## Component Implementation Priority

### Phase 1 (MVP - Core)
- [ ] App Shell (Top Bar, Side Nav, Responsive)
- [ ] Authentication (Login, MFA, SSO)
- [ ] Assessment List & Detail (Read-only)
- [ ] Asset Table (Basic CRUD)
- [ ] Risk Register (List, Detail)
- [ ] Incident List & Timeline
- [ ] Vendor List
- [ ] Compliance Controls Table
- [ ] Basic Reporting (PDF Export)

### Phase 2 (Enhanced)
- [ ] Assessment Response Form (Wizard)
- [ ] Asset Dependency Graph
- [ ] Risk Heatmap Widget
- [ ] Maturity Radar Chart
- [ ] Incident Playbook Execution
- [ ] Vendor Assessment Workflow
- [ ] Control Testing Interface
- [ ] Report Builder
- [ ] Dashboard Designer

### Phase 3 (Advanced)
- [ ] Custom Dashboard Builder (Drag-drop)
- [ ] Advanced Analytics (Trend, Forecast)
- [ ] Peer Benchmarking (Anonymous)
- [ ] Mobile PWA
- [ ] Offline-capable Incident Response
- [ ] AI-assisted Risk Scoring
- [ ] Automated Evidence Collection
- [ ] Bengali Full Localization

---

## Design Tokens Export (Figma/Code)

```javascript
// design-tokens.js
export const tokens = {
  color: {
    primary: { 50: '#E8F0FE', 100: '#D2E3FC', 200: '#A8C7FA', 400: '#5A9BD8', 500: '#1E6FCC', 600: '#1759A9', 700: '#114480', 900: '#0A2850' },
    success: { 500: '#0D8C3D' },
    warning: { 500: '#E88D00' },
    danger: { 500: '#D93025' },
    info: { 500: '#1E6FCC' },
    neutral: { 50: '#F8F9FA', 100: '#F1F3F4', 200: '#E8EAED', 500: '#5F6368', 900: '#202124' },
    severity: { critical: '#D93025', high: '#E88D00', medium: '#F9A825', low: '#1E6FCC', info: '#5F6368' }
  },
  spacing: { 0: '0', 1: '4px', 2: '8px', 3: '12px', 4: '16px', 5: '20px', 6: '24px', 8: '32px', 10: '40px', 12: '48px' },
  typography: {
    fontFamily: { primary: "'Inter', 'Noto Sans Bengali', system-ui, sans-serif", mono: "'JetBrains Mono', monospace" },
    fontSize: { displayLarge: '48px', displayMedium: '36px', displaySmall: '28px', headlineLarge: '24px', headlineMedium: '20px', headlineSmall: '18px', titleLarge: '16px', titleMedium: '14px', titleSmall: '12px', bodyLarge: '16px', bodyMedium: '14px', bodySmall: '12px', labelLarge: '14px', labelSmall: '12px' },
    fontWeight: { regular: 400, medium: 500, semiBold: 600, bold: 700 },
    lineHeight: { tight: 1.2, normal: 1.5, relaxed: 1.6 }
  },
  borderRadius: { none: '0', sm: '4px', md: '8px', lg: '12px', xl: '16px', full: '9999px' },
  shadows: { sm: '0 1px 2px rgba(0,0,0,0.05)', md: '0 4px 6px rgba(0,0,0,0.07)', lg: '0 10px 15px rgba(0,0,0,0.1)', xl: '0 20px 25px rgba(0,0,0,0.15)' },
  breakpoints: { mobile: '320px', tablet: '768px', desktop: '1024px', wide: '1440px' },
  zIndex: { dropdown: 100, sticky: 200, modal: 300, popover: 400, tooltip: 500, toast: 600 }
};
```

---

*End of UI/UX Wireframes Specification*