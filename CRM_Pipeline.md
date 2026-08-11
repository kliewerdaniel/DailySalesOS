# CRM Pipeline Design

## Pipeline Stages

1. **Prospect**
   Entry: Name, company, source
   Action: Research + initial outreach

2. **Contacted**
   Entry criteria: First outreach sent
   Exit criteria: Reply received or no response after 3 attempts
   Required info: Date contacted, method
   Max time: 7 days

3. **Responded**
   Entry: Any reply (even no)
   Action: Qualify via email/call

4. **Discovery Scheduled**
   Entry: Agreed to discovery call
   Required: Call date/time
   Next action: Prep research

5. **Discovery Completed**
   Entry: Call done
   Required info: Notes, pain points, score, next step
   Action: Send follow-up within 24h

6. **Qualified**
   Entry criteria: Meets audit criteria (50+ leads/month, decision maker, budget)
   Exit criteria: Audit proposal sent
   Required: Decision maker name, timeline, budget range

7. **Audit In Progress**
   Entry: Signed agreement + payment received
   Max time: 14 days
   Action: Conduct audit, deliver report

8. **Proposal Sent**
   Entry: Audit delivered, implementation proposed
   Required: Proposal sent date, value
   Next action: Follow-up sequence
   Max time: 21 days

9. **Negotiation**
   Entry: Client asking questions/negotiating
   Action: Address objections

10. **Won / Lost**
    Won → move to Onboarding
    Lost → capture reason, schedule follow-up

11. **Onboarding**
    Entry: Contract signed + payment received
    Actions: Intake forms, kickoff scheduled

12. **Implementation**
    Active project phase
    Milestones tracked

13. **Completed**
    Project delivered + accepted

14. **Expansion / Retainer**
    Upsell opportunities, maintenance contracts

## Stage Definitions Table

| Stage | Entry Criteria | Exit Criteria | Required Fields | Next Action | Max Duration |
|-------|---------------|---------------|-----------------|-------------|--------------|
| Prospect | Added to CRM | Outreach sent | Name, company, source | Research + outreach | - |
| Contacted | Outreach sent | Reply or 3 attempts | Date contacted | Wait or follow-up | 7 days |
| Responded | Reply received | Qualify call booked | Pain points known | Schedule discovery | 3 days |
| Discovery Scheduled | Call booked | Call completed | Call notes template | Run discovery | - |
| Qualified | Meets criteria | Audit proposed | Budget, timeline, decision maker | Send audit proposal | 5 days |
| Audit In Progress | Paid | Delivered | Report delivered date | Schedule presentation | 14 days |
| Proposal Sent | Sent | Accepted/Declined | Value, sent date | Follow-up sequence | 21 days |
| Won | Signed | Kickoff scheduled | Contract signed | Start onboarding | - |

## Pipeline Hygiene Rules

- Every contact gets stage update within 24h
- No contact stays in "Contacted" >7 days without follow-up
- Discovery notes must be entered same day
- Proposal always has next follow-up date set
- Lost deals get reason code + re-engage date

## Dashboard Metrics

- Prospects in pipeline by stage
- Conversion rate stage-to-stage
- Average time in stage
- Pipeline value by stage
- Deals at risk (>21 days no movement)

## Automation Triggers

Move Prospect → Contacted when outreach email sent
Auto-create task: Follow up in 3 days if no reply
Alert if Discovery not scheduled within 7 days of responded
Proposal overdue alert at day 14
