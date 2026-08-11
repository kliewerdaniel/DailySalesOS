#!/usr/bin/env python3
"""
DailySalesOS CLI Prototype
Learning-based sales operating system
"""

import sqlite3
import json
from datetime import datetime, date

DB_PATH = "experiments.db"

def get_daily_brief():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    
    # Active experiments summary
    experiments = conn.execute("""
        SELECT e.id, e.hypothesis, 
               SUM(m.sent) as sent,
               SUM(m.positive_replies) as positive
        FROM experiments e
        LEFT JOIN experiment_metrics m ON e.id = m.experiment_id
        WHERE e.status = 'active'
        GROUP BY e.id
    """).fetchall()
    
    print("=" * 60)
    print(f"DAILY SALES OS — {date.today().isoformat()}")
    print("=" * 60)
    print("\nActive Experiments:")
    for exp in experiments:
        rate = (exp['positive'] / exp['sent'] * 100) if exp['sent'] > 0 else 0
        print(f"• {exp['id']} — {rate:.1f}% positive reply ({exp['sent']} sent)")
    
    conn.close()

def log_outreach(experiment_id, prospect_id, message_variant):
    conn = sqlite3.connect(DB_PATH)
    conn.execute("""
        INSERT INTO outreach_touches (prospect_id, experiment_id, sent_at, channel, message_variant, status)
        VALUES (?, ?, ?, 'email', ?, 'sent')
    """, (prospect_id, experiment_id, datetime.now().isoformat(), message_variant))
    
    # Update daily metrics
    today = date.today().isoformat()
    conn.execute("""
        INSERT INTO experiment_metrics (experiment_id, date, sent)
        VALUES (?, ?, 1)
        ON CONFLICT(experiment_id, date) DO UPDATE SET sent = sent + 1
    """, (experiment_id, today))
    
    conn.commit()
    conn.close()
    print(f"Logged outreach for {prospect_id} in {experiment_id}")

if __name__ == "__main__":
    import sys
    if len(sys.argv) > 1 and sys.argv[1] == "brief":
        get_daily_brief()
    else:
        print("Usage: python cli_prototype.py brief")
