# DailySalesOS Development Plan v1.0

## Current State
Playbook with SQLite backend and manual execution. Learning loop defined but manual tracking.

## Phase 1: Executable Dashboard (Week 1-2)
**Goal:** Make OS actually usable daily without spreadsheets

Build:
- Morning briefing CLI that reads DB and outputs today's actions
- Prospect research automation (scrape LinkedIn/Google for new prospects)
- Email composer with experiment variant selection
- Metrics dashboard showing active experiments, reply rates, pipeline

Deliverable: Terminal app you open each morning → tells you what to do today

## Phase 2: Automation Layer (Week 3-4)
**Goal:** Remove manual data entry

Build:
- Auto-log emails sent via IMAP/Gmail API
- Auto-classify replies with local LLM (positive/negative/no-response)
- Auto-update experiment metrics
- Auto-generate follow-up reminders

Deliverable: System tracks sales activity automatically, you just do the conversations

## Phase 3: Intelligence Layer (Week 5-6)
**Goal:** AI makes recommendations

Build:
- ICP optimization: "Your best prospects have 8+ agents"
- Message optimization: "Lead response v1 is 3.2x better than generic"
- Next best action: "Follow up with Sarah, she replied yesterday"
- Experiment suggestions: System proposes next hypothesis to test

Deliverable: AI sales copilot that improves your process

## Phase 4: Local First Sales CRM (Week 7-8)
**Goal:** Complete replacement for HubSpot/Salesforce

Build:
- Full prospect database management
- Deal pipeline visualization
- Activity logging
- Reporting and analytics
- Export to CSV/JSON for portability

Deliverable: Sovereign sales CRM that lives on your machine

## Phase 5: Self-Improving System (Ongoing)
**Goal:** OS gets smarter automatically

Build:
- Automatic experiment design based on gaps in data
- Pattern detection across successful deals
- Predictive lead scoring
- ROI forecasting per ICP segment

Deliverable: System tells you "Stop targeting solo agents, focus on 8+ teams"

## Technical Stack

**Backend:**
- Python + SQLite (already started)
- FastAPI for API layer
- Local LLM via llama.cpp for classification

**Frontend:**
- Terminal UI first (rich library)
- Web UI later (React + Tailwind)

**Data:**
- SQLite local-first
- Markdown knowledge base
- JSON experiment configs

## Success Criteria

v0.2:
- Daily briefing runs in <5 seconds
- Tracks 100+ prospects
- Shows real reply rates per variant

v0.3:
- Auto-classifies 80% of replies correctly
- Suggests next actions with 90% accuracy

v0.4:
- Full CRM replacement for 1 client
- Zero SaaS dependencies

## Build Order Priority

1. Morning briefing CLI (immediate value)
2. Experiment tracking automation (learning loop)
3. Prospect research scraper (scale acquisition)
4. Reply classifier (reduce manual work)
5. Pipeline dashboard (visibility)

Don't build features — automate the painful parts of using the system.

This stays problem-first: Build what makes selling easier, not more complex.
