# Sales Experiment Ledger

## Purpose
Turn sales into a learning system. Every prospecting action is an experiment with a hypothesis, measurement, and learning.

## Experiment Schema

```yaml
experiment:
  id: EXP-001
  status: active | completed | paused
  hypothesis: >
    Real estate team leaders with 5+ agents respond better to
    lead-response messaging than general automation messaging.
  segment:
    industry: real_estate
    role: team_leader
    team_size: "5+"
    geography: Austin
  message_variant: lead_response_v1
  sample_size_target: 50
  metrics:
    sent: 0
    replies: 0
    positive_replies: 0
    discoveries_booked: 0
    proposals_sent: 0
    audits_closed: 0
    revenue_closed: 0
  result_interpretation: pending
  decision: continue | pivot | kill
  learned:
    - What worked
    - What didn't
    - Next hypothesis
  created: 2026-08-11
  updated: 2026-08-11
```

## Core Experiment Types

### ICP Experiments
Test who responds best
- Team size thresholds
- Industry verticals
- Geography
- Company size
- Current tool stack

### Message Experiments
Test what resonates
- Lead-response vs admin relief messaging
- Pain-focused vs outcome-focused
- Short vs detailed
- Email vs LinkedIn
- Subject line variants

### Offer Experiments
Test what converts
- $2,500 audit vs free assessment
- 1-page audit vs full workflow map
- Implementation credit offer

### Channel Experiments
Test where to find prospects
- Google Maps scraping
- LinkedIn Sales Navigator
- Referrals
- Local networking

## Experiment Lifecycle

Hypothesis → Design experiment → Execute → Measure → Analyze → Update System → New hypothesis

## Example Experiments to Run First

EXP-001: Lead Response Messaging for Real Estate 5+ Teams
EXP-002: Free Assessment vs Paid Audit framing
EXP-003: Email first touch vs LinkedIn connection first
EXP-004: Team leader title vs broker owner targeting
EXP-005: Short email (75 words) vs detailed email (200 words)

## Decision Rules

If positive reply rate < 5% after 50 samples → Kill variant
If discovery rate > 20% → Scale aggressively
If audit close rate < 25% → Fix offer/messaging

## Experiment Tracking Database

Use `experiments.db` SQLite with schema:
- experiments table
- experiment_results table (per prospect)
- metrics_rollup view

This becomes the learning engine.

## Weekly Experiment Review

Every Friday:
1. Review all active experiments
2. Update metrics
3. Make continue/pivot/kill decisions
4. Log learnings
5. Spawn new hypotheses

## Integration with Daily OS

Daily command interface shows:
- Active experiments running today
- Which message variant to use (highest performing)
- Sample size progress
- Next experiment to start

This is your sales compiler — input data, output learning.
