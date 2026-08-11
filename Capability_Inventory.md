# Capability Inventory — What I Can Actually Sell Today

## Executive Summary
Based on repository inspection, you have demonstrable capabilities in local-first AI, document processing, knowledge graphs, workflow automation, and property intelligence. Real-world proof exists.

## Existing Assets

### 1. Rehab Analyzer
**Repo:** `rehab-analyzer`
- **What it solves:** Real-estate rehab cost estimation + metadata reconciliation
- **Business problem:** Investors need fast, reliable rehab estimates from sparse public data
- **Who:** Real estate investors, flippers, small development firms
- **Frequency:** Per deal evaluation
- **Current solution:** Manual spreadsheet estimates, paid AVM services
- **Can build:** Yes. Production-ready Next.js UI + LLM estimator + provider adapters
- **Dependencies:** ATTOM/RentCast API keys, local LLM (gemma4)
- **Implementation difficulty:** Medium — proven
- **Explainability:** High — "Enter address → get rehab estimate with photos"
- **Repeatable:** Yes — template per market
- **Recurring:** Potential maintenance + new markets

### 2. Sovereign Knowledge Hub
**Repo:** `sovereign-knowledge-hub`
- **What it solves:** Local-first document ingestion → knowledge graph + Q&A
- **Business problem:** Companies have tribal knowledge scattered in docs; employees can't find answers
- **Who:** Small/mid businesses with >50 documents, professional services, consultancies
- **Frequency:** Daily search/query
- **Current solution:** Google Drive search, SharePoint, Notion
- **Can build:** Yes — Electron desktop app, fully offline
- **Dependencies:** Local LLM + embeddings
- **Implementation difficulty:** Medium-High
- **Explainability:** Medium — "Upload your docs, ask questions with citations"
- **Repeatable:** Yes — template per client data schema
- **Recurring:** Yes — monthly maintenance, updates

### 3. Hermes Atlas v0.4
**Repo:** `hermes-atlas`
- **What it solves:** Compile-time knowledge graph from source corpora with falsifiability guarantees
- **Business problem:** Research teams need auditable, versioned knowledge bases; compliance docs
- **Who:** Regulated industries, research orgs, policy teams
- **Frequency:** Ongoing ingestion
- **Current solution:** Manual curation, Confluence
- **Can build:** Yes — Python CLI, deterministic compile
- **Dependencies:** Local LLM optional
- **Implementation difficulty:** High
- **Explainability:** Low — technical audience only
- **Repeatable:** Partially — niche
- **Recurring:** Possible

### 4. Workflow Automation / AI Agents
**Evidence:** `chopnscrwbot`, `sovereign-worker`, `hermes-video-agent`, `land` (TERRAFORM)
- **What it solves:** Repetitive admin, lead handling, document processing
- **Business problem:** Staff copy-pasting between systems; slow lead response; manual onboarding
- **Who:** Any SMB with 5-50 employees, sales teams
- **Frequency:** Daily/weekly
- **Current solution:** Manual work, Zapier, expensive SaaS
- **Can build:** Yes — local agents, RAG pipelines, integrations
- **Dependencies:** API access to client systems
- **Implementation difficulty:** Medium
- **Explainability:** High
- **Repeatable:** High
- **Recurring:** Very high — maintenance + expansion

### 5. Multi-Agent Orchestration (TERRAFORM)
**Repo:** `land`
- **What it solves:** Contextual multi-agent design intelligence
- **Business problem:** Complex workflows need coordinated reasoning
- **Who:** Professional services, architects
- **Frequency:** Per project
- **Can build:** Yes, but niche

## Prioritized Sellable Capabilities

1. **Workflow Automation Audit → Build**
   Problem: Manual lead/follow-up/onboarding
   Outcome: Save 10-20 hrs/week staff time

2. **Knowledge Management System (Sovereign Knowledge Hub)**
   Problem: Can't find company knowledge
   Outcome: Faster answers, less tribal knowledge loss

3. **Document Processing & Extraction**
   Problem: Invoices, contracts, forms require manual data entry
   Outcome: Auto-ingestion into CRM/ERP

4. **Lead Response Automation**
   Problem: Leads wait >24h for response
   Outcome: <5 min response, higher conversion

5. **Rehab Analyzer** (if staying in real estate)
   Problem: Rehab cost estimates are manual
   Outcome: Faster deal decisions

## What NOT to sell yet
- Cutting-edge research tools requiring PhD to explain
- Systems that need enterprise security/compliance you can't guarantee
- One-off custom AI products without repeatable pattern

## Capability → Service Mapping
Capability | Service Package | Target Customer | Revenue Model
Workflow audit + automation | "Operations Efficiency Sprint" | SMB 5-50 employees | Fixed fee $5-15k + retainer
Knowledge Hub deployment | "Internal Knowledge System" | Professional services | Setup $8-25k + monthly
Lead management overhaul | "Revenue Operations Fix" | Sales-driven businesses | Audit $2-5k → Implementation $10-30k
Document processing pipeline | "Paperless Operations" | Accounting, clinics | Project fee + per-doc

---
*Next: Rank industries*
