# DailySalesOS

**A learning-based sales operating system for turning technical capability into conversations, proposals, and revenue.**

This is not another CRM. This is a compiler for your sales process — hypothesis-driven, experiment-tracked, and locally sovereign.

## Philosophy

> Make selling a daily habit, not occasional sprint.

The system forces you out of engineering mode and into market-facing activity with measurable feedback loops.

## What It Is

A complete sales & consulting operating system built around:

**Problem-first consulting:** Find expensive operational friction → quantify revenue impact → automate → measure results

**Learning loop:** Hypothesis → Execute → Measure → Learn → Update System

**Executable OS:** Daily briefings, experiment tracking, pipeline intelligence — not just documentation

## Quick Start

### 1. Understand the System
```bash
ls *.md
```

Core documents:
- `Metrics_Single_Source_of_Truth.md` — Reconciled targets (20 prospects/day, 15 emails/day)
- `Core_Offer.md` — Business Workflow Audit ($2,500)
- `Industry_Ranking.md` — Real estate teams recommended as beachhead

### 2. Start First Experiment
```bash
cd Experiment_Ledger
python cli_prototype.py brief
```

Active experiment: `EXP-001` — Lead response messaging for real estate teams

### 3. Daily Execution
Minimum daily activity:
- 20 prospects researched
- 15 outreach emails sent  
- 10 follow-ups sent
- 1 discovery call completed
- CRM updated

## Architecture

```
DailySalesOS
    │
    ├─ Knowledge Base (Markdown docs)
    ├─ Experiment Ledger (SQLite)
    ├─ CRM Pipeline
    └─ Learning Engine
```

**Knowledge layer:** Markdown documents defining process, offers, playbooks  
**Data layer:** SQLite database tracking experiments, prospects, deals  
**Learning layer:** Metrics analysis updating ICP and messaging

## Core Documents

### Capability Inventory
`Capability_Inventory.md` — What you can realistically sell today
- Workflow automation audits
- Knowledge management systems
- Document processing pipelines
- Lead response automation

### Target Market
`Industry_Ranking.md` — Ranked industries, Real Estate Teams #1
Scored on accessibility, deal size, repeatability, network

### Core Offer
`Core_Offer.md` — Business Workflow & AI Automation Audit
- $2,500 diagnostic
- 2-week workflow mapping
- Revenue impact quantification
- Prioritized roadmap
- Credits toward implementation

### Sales System
- `Discovery_Rubric.md` — Diagnostic scoring model
- `Discovery_Call_Workflow.md` — 30-45 min structure
- `Problem_Solution_Knowledge_Base.md` — Reusable problem templates
- `Audit_Deliverable_Template.md` — Client-facing output
- `Proposal_System.md` — Conversion to implementation

### Operations
- `CRM_Pipeline.md` — 14 stages with entry/exit criteria
- `Outreach_Funnel.md` — Prospecting + messaging
- `Client_Onboarding.md` — Won to active project
- `Delivery_Framework.md` — Discover → Improve methodology

### Learning System
- `Metrics_Single_Source_of_Truth.md` — Reconciled targets
- `Learning_Loop_OS.md` — Hypothesis-driven sales
- `Experiment_Ledger/` — SQLite DB + experiment tracking
- `Hypothesis_Log.md` — Claim quality tiers

## Experiment Ledger

Track every sales action as an experiment.

```bash
cd Experiment_Ledger
sqlite3 experiments.db "SELECT * FROM experiment_summary;"
```

Schema:
- `experiments` — Hypotheses and segments
- `experiment_metrics` — Daily performance data
- `prospects` — Contact database
- `outreach_touches` — Message delivery tracking

**Current experiment:** EXP-001 — Lead response messaging for real estate 5+ teams

## Targets (Single Source of Truth)

**Daily:**
- 20 prospects researched
- 15 new outreach sent
- 10 follow-ups sent
- 1 discovery completed

**Weekly:**
- 100 prospects added
- 75 outreach sent
- 5 discoveries completed

**Monthly:**
- 400 prospects added
- 20 discoveries completed
- 4-6 audits closed (hypothesis)

## Claim Quality Tiers

No manufactured proof. Every claim tagged:

- **CLAIM** — Unvalidated assertion
- **HYPOTHESIS** — Testable prediction  
- **OBSERVED** — Measured, n<50
- **CLIENT VERIFIED** — Confirmed by client data
- **CASE STUDY** — Full documented proof

See `Hypothesis_Log.md`

## Evolution Roadmap

v0.1 — Sales Playbook (current)
v0.2 — Personal Sales OS with CRM + metrics
v0.3 — AI Sales Assistant (local model integration)
v0.4 — Sales Intelligence (pattern detection)
v0.5 — Self-Improving System (auto-recommendations)

## License

Local-first. Sovereign. Yours.

---

**Stop tinkering. Start selling.**

20 prospects today. 15 emails sent. 1 discovery call booked.
