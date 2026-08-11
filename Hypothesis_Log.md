# Hypothesis Log — Validated vs Unvalidated Claims

## Claim Quality Tiers

### CLAIM
Unvalidated assertion. Do not use in sales materials.

Example: "Real estate teams lose 5-15% revenue to slow response"

### HYPOTHESIS
Testable prediction. Currently testing.

Example: EXP-001 hypothesis about lead response messaging performance

### OBSERVED
Measured but insufficient sample size.

Example: "7 replies from 50 emails = 14% reply rate (n=50, not significant)"

### CLIENT VERIFIED
Confirmed by actual client data during audit.

Example: Client X has 47 min average response time, measured from CRM

### CASE STUDY
Full documented proof with before/after metrics, client permission.

## Current Hypotheses Registry

| ID | Hypothesis | Status | Evidence Level | Next Test |
|----|-----------|--------|----------------|-----------|
| H001 | Real estate teams respond to lead-response messaging | Testing | OBSERVED (n=34) | Continue to n=50 |
| H002 | $2,500 audit closes at 50% rate | UNTESTED | CLAIM | Needs data |
| H003 | Average commission $8k | UNTESTED | CLAIM | Validate with clients |
| H004 | 10% email reply rate achievable | Testing | OBSERVED | Continue |
| H005 | Teams with 5+ agents have more pain | HYPOTHESIS | — | Test ICP split |

## Validated Facts

Currently none. Everything is hypothesis until proven.

This is intentional. The system forces validation before scaling claims.

## Updating Claims

When experiment completes:
1. Update evidence level
2. If validated, promote to sales materials
3. If invalidated, retire claim and generate new hypothesis

No manufactured proof allowed.

## Philosophical Alignment

This matches your evidence ledger work in Hermes Atlas:
- Claims need evidence
- Contradictions preserved
- Status computed from data
- Falsifiable by design

Sales OS should be as rigorous as your technical systems.
