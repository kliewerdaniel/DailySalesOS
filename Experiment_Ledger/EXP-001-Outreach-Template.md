# EXP-001 Outreach Templates

## Message Variant: Lead Response v1

**Hypothesis:** Lead response pain resonates more than general automation.

### Email Template 1: Direct Pain
Subject: Your team's response time

Hi [First Name],

Most real estate team leaders I talk to are losing deals because leads sit for hours before first contact.

Average team gets 80-150 leads/month, but manual follow-up means some fall through cracks. At $8k average commission, even a 5% improvement matters.

I help teams audit their lead-to-close workflow and build automated response/routing that gets leads to agents in <2 minutes. No new CRM required.

Worth a 20-min conversation to see if your team has similar leaks?

Best,
Daniel

P.S. I recently mapped a team's workflow and found $125k/year in recoverable revenue from response gaps.

### Email Template 2: Question Opener
Subject: How fast do you respond to leads?

[First Name],

Quick question: what's your team's average time to first contact on new leads?

Industry data shows teams responding in <5 min are 7x more likely to connect than those waiting an hour. Most teams I audit are averaging 30-60 minutes.

If you're curious where the leaks are in your process, I run free 15-min workflow assessments for real estate teams.

Open to chat next week?

Daniel

### Email Template 3: Stats Focus
Subject: Lead response stat

[First Name],

Stat: 78% of buyers choose the first agent to contact them.

Most real estate teams have tools but leads still slip through due to manual handoffs, after-hours gaps, and inconsistent follow-up.

I help teams identify these revenue leaks with a $2,500 Business Workflow Audit — maps your process, quantifies impact, gives prioritized roadmap.

Want to see if this applies to your team?

Daniel

## Personalization Variables

Use from CSV:
- Company name
- Team size mention ("I saw you have an 8-person team...")
- Local reference (Austin market)

## Tracking

Log each send in database:
- prospect_id
- experiment_id: EXP-001
- message_variant: lead_response_v1
- sent_at timestamp

Update when reply received.
