# Quick Start — Running First Experiment

## Step 1: Initialize Database
```bash
cd salesworkflow/Experiment_Ledger
sqlite3 experiments.db < experiments.db.schema.sql
```

## Step 2: Create First Experiment
```yaml
# Copy template and create EXP-001
id: EXP-001
hypothesis: Real estate team leaders respond to lead response messaging
segment: real_estate, team_leader, 5+ agents, Austin
message_variant: lead_response_v1
sample_size_target: 50
```

## Step 3: Daily Execution
Every morning:
```bash
python cli_prototype.py brief
```

Log outreach as you send it. Update metrics when replies come in.

## Step 4: Weekly Review
Friday afternoon, review experiment_summary view:
```sql
SELECT * FROM experiment_summary WHERE id = 'EXP-001';
```

Decide: continue / pivot / kill

## First Experiment to Run

**EXP-001: Lead Response Messaging**
Target: 50 real estate team leaders (5+ agents) in Austin
Message: Lead response pain focus
Measure: Positive reply rate

If positive reply rate >8% → scale
If <4% → kill and test new message

## Data Entry Template

For each outreach:
- Log prospect in prospects table
- Log touch in outreach_touches
- Update experiment_metrics daily

Start manual with spreadsheet, migrate to DB when you have 100+ touches.

The system learns as you use it.
