# Discovery / Diagnostic Rubric
## Workflow Assessment Scoring Model

### Scoring Dimensions (1-5 each)

**Current Maturity**
1 = Manual chaos | 3 = Some tools, inconsistent use | 5 = Automated and measured

**Pain Level**
1 = Minor annoyance | 3 = Daily frustration | 5 = Deal-breaking constraint

**Frequency**
1 = Monthly | 3 = Weekly | 5 = Daily/multiple times per day

**Labor Involved**
1 = 1-2 hrs/month | 3 = 5-10 hrs/week | 5 = Full-time employee equivalent

**Revenue Impact**
1 = $0-5k/year | 3 = $25-100k/year lost/opportunity cost | 5 = $250k+/year

**Risk**
1 = Inconvenience | 3 = Compliance/reputational risk | 5 = Legal/financial exposure

**Automation Potential**
1 = Requires human judgment only | 3 = Semi-automatable | 5 = Fully rule-based

**Implementation Difficulty**
1 = Trivial (no-code) | 3 = Medium (integration needed) | 5 = Complex custom build

### Opportunity Score Formula
```
Opportunity Score = (Pain × Frequency × Revenue Impact × Automation Potential) / Implementation Difficulty

Normalized to 0-100 for reporting
```

### Categories & Questions

#### 1. Lead Generation
- Where do leads come from? (Website, Zillow, Facebook, referrals, portal)
- How many per month per source?
- What is acquisition cost per lead?

**Scoring triggers:** Multiple sources not tracked, manual counting

#### 2. Lead Capture
- Where do leads enter system?
- Auto-capture or manual entry?
- Are leads lost between systems? (e.g., form → email → CRM)

**Signals:** "We have to copy them over", "Sometimes they fall through"

#### 3. Lead Response
- Who responds? How quickly? (target <5 min)
- What happens after hours/weekends?
- Is response personalized or template?

**Scoring:** Manual = low maturity, high pain

#### 4. Qualification
- What info collected? Required fields?
- Who qualifies? When?
- Are unqualified leads filtered out early?

#### 5. Follow-Up
- How many touch points? Automated reminders?
- What happens if no response? (3-7-14 rule?)
- Is follow-up measured? Conversion by touch point?

**Pain indicator:** "We just hope they call back"

#### 6. Scheduling
- How are meetings booked? Back-and-forth emails?
- Availability sync with calendar?
- Confirmation/no-show handling?

#### 7. Customer Onboarding
- What happens after yes?
- Document collection? How collected?
- Who does each step? Time to close?

#### 8. Internal Operations
- Repetitive admin tasks: data entry, reporting, status updates
- Copying between systems (CRM ↔ email ↔ docs)
- Manual reporting for management

#### 9. Knowledge / SOPs
- Where stored? Google Drive, Notion?
- Can employees find answers quickly?
- Onboarding time for new hires?

#### 10. Documents
- How created/reviewed/stored?
- Version control?
- Client-facing templates manual?

#### 11. Communication
- Email/SMS/Phone/Chat — integrated or siloed?
- Response time SLAs?
- History retained per customer?

#### 12. Software Stack
- What SaaS paid? Overlap/redundancy?
- Integrations working or manual CSV?
- Data lives in multiple places

#### 13. AI Opportunities Assessment
For each area above:
- Where could deterministic automation help?
- Where would AI reduce labor?
- Where should AI NOT be used?

### Output Example

"Your lead management is currently 2/5. You receive ~80 leads/month, but follow-up is largely manual. Based on current workflow, this appears to be your highest-value automation opportunity: estimated $120k/year in recovered revenue, implementation difficulty medium."

### Scoring Sheet Template
```
Area | Maturity | Pain | Frequency | Labor | Revenue | Risk | Auto Potential | Difficulty | Score
Lead Response | 2 | 5 | 5 | 4 | 5 | 3 | 5 | 2 | 93
Follow-Up | 2 | 4 | 5 | 4 | 4 | 2 | 4 | 2 | 64
...
```

### Quick Assessment (<30 min)
Use during discovery call to triage:
1. Lead volume?
2. Response time?
3. Manual tasks per week?
4. Lost deals due to process? (estimated)
5. Staff hours on admin?

If 3+ answers are problematic → audit qualifies.

---
*Next: Discovery Call Workflow*
