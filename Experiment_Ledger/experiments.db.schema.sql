-- Sales Experiment Ledger Database Schema
-- Local-first SQLite database for learning system

CREATE TABLE experiments (
    id TEXT PRIMARY KEY,
    status TEXT CHECK(status IN ('active', 'completed', 'paused', 'killed')),
    hypothesis TEXT NOT NULL,
    segment_industry TEXT,
    segment_role TEXT,
    segment_team_size TEXT,
    segment_geography TEXT,
    message_variant TEXT,
    offer_variant TEXT,
    channel TEXT,
    sample_size_target INTEGER,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE experiment_metrics (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    experiment_id TEXT REFERENCES experiments(id),
    date TEXT NOT NULL,
    sent INTEGER DEFAULT 0,
    delivered INTEGER DEFAULT 0,
    opened INTEGER DEFAULT 0,
    replies INTEGER DEFAULT 0,
    positive_replies INTEGER DEFAULT 0,
    discoveries_booked INTEGER DEFAULT 0,
    qualified INTEGER DEFAULT 0,
    audits_closed INTEGER DEFAULT 0,
    implementations_closed INTEGER DEFAULT 0,
    revenue_closed REAL DEFAULT 0,
    UNIQUE(experiment_id, date)
);

CREATE TABLE prospects (
    id TEXT PRIMARY KEY,
    company_name TEXT,
    contact_name TEXT,
    email TEXT,
    industry TEXT,
    role TEXT,
    team_size INTEGER,
    geography TEXT,
    source TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE outreach_touches (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    prospect_id TEXT REFERENCES prospects(id),
    experiment_id TEXT REFERENCES experiments(id),
    sent_at TEXT NOT NULL,
    channel TEXT,
    message_variant TEXT,
    status TEXT CHECK(status IN ('sent', 'delivered', 'opened', 'replied', 'positive', 'negative'))
);

CREATE TABLE deals (
    id TEXT PRIMARY KEY,
    prospect_id TEXT REFERENCES prospects(id),
    experiment_id TEXT REFERENCES experiments(id),
    stage TEXT,
    value REAL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    closed_at TEXT
);

-- Views for analytics
CREATE VIEW experiment_summary AS
SELECT 
    e.id,
    e.hypothesis,
    e.status,
    SUM(m.sent) as total_sent,
    SUM(m.replies) as total_replies,
    SUM(m.positive_replies) as total_positive,
    ROUND(CAST(SUM(m.positive_replies) AS REAL) / NULLIF(SUM(m.sent),0) * 100, 2) as positive_reply_rate,
    SUM(m.discoveries_booked) as discoveries,
    SUM(m.audits_closed) as audits,
    SUM(m.revenue_closed) as revenue
FROM experiments e
LEFT JOIN experiment_metrics m ON e.id = m.experiment_id
GROUP BY e.id;

CREATE VIEW daily_activity AS
SELECT 
    date,
    COUNT(DISTINCT prospect_id) as new_prospects,
    SUM(sent) as messages_sent,
    SUM(replies) as replies_received,
    SUM(discoveries_booked) as discoveries
FROM experiment_metrics
GROUP BY date;
