# Daily Command Interface - Executable OS Spec

## Vision
Executable sales operating system. Markdown becomes knowledge layer, interface makes it actionable.

## Morning Briefing Output

```
╔════════════════════════════════════════════╗
║  DAILY SALES OS — 2026-08-12                ║
╚════════════════════════════════════════════╝

Today's Objective: Create 3 qualified conversations

Active Experiments:
• EXP-001 (Lead Response v1) — 34/50 sent, 8.5% positive reply
• EXP-002 (Paid Audit framing) — 22/50 sent, 4.5% positive reply

Recommendation: Use Lead Response v1 today

Prospects Due for Follow-up: 12
New Prospects Matching ICP: 8
Uncontacted High-Value Prospects: 3

Next Action:
→ Follow up with Sarah M. (replied yesterday)
→ Send Lead Response v1 to 5 new prospects
→ Book discovery call with Mike T.

Pipeline Health:
• Pipeline value: $47,500
• At risk deals: 2 (no movement 14+ days)
```

## Interface Components

### 1. Prospect Research Engine
Input: ICP filters
Output: List of prospects with enrichment data
Features:
- LinkedIn/Google scraping
- Company size detection
- Lead score based on historical conversion

### 2. Message Composer
Select experiment variant → auto-generates personalized email
Shows: Expected reply rate based on historical data
Tracks: Which variant sent to whom

### 3. Pipeline Dashboard
Visual stages with:
- Deal count and value per stage
- Days in stage alerts
- Next action required
- Conversion probability per deal

### 4. Experiment Tracker
Real-time experiment metrics:
- Sample size progress
- Reply rates by variant
- Statistical significance indicators
- Auto-suggests kills/continue/pivot

### 5. Metrics Console
Three layers displayed:
Activity: Prospects, messages, calls today
Quality: Reply rate, discovery rate, close rate
Economic: Pipeline $, Closed $, Revenue per hour

## User Commands

```
what next?
→ Prioritized action list for today

show experiments
→ All active experiments with status

prospect where ICP=real_estate team_size>5
→ List matching prospects not contacted

follow-ups due
→ All pending follow-ups sorted by priority

pipeline at risk
→ Deals stalled >14 days

log call with prospect_id
→ Opens discovery notes template

start experiment hypothesis="..." segment="..."
→ Creates new experiment record
```

## Local First Architecture

Data stays local:
- Prospects database (SQLite)
- Experiment ledger (SQLite)
- CRM records (local JSON/SQLite)
- Knowledge base (Markdown)

Sync optional, but no SaaS dependency for core OS.

## Implementation Phases

v0.1 — CLI interface with SQLite backend
v0.2 — Web UI with daily briefing dashboard
v0.3 — AI assistant integration for prospect research and message drafting
v0.4 — Automatic experiment analysis and recommendations

Start manual, automate what hurts first.

This makes DailySalesOS actually executable.
