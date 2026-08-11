#!/usr/bin/env python3
"""Import prospects CSV into SQLite database"""

import csv
import sqlite3
from datetime import datetime

DB_PATH = "experiments.db"
CSV_PATH = "prospects_exp001.csv"

conn = sqlite3.connect(DB_PATH)
cursor = conn.cursor()

def import_prospects():
    with open(CSV_PATH, 'r') as f:
        reader = csv.DictReader(f)
        count = 0
        for row in reader:
            # Generate prospect ID from company name
            prospect_id = row['company_name'].lower().replace(' ', '_').replace(' ', '-')
            
            cursor.execute("""
                INSERT OR REPLACE INTO prospects 
                (id, company_name, contact_name, email, industry, role, team_size, geography, source)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            """, (
                prospect_id,
                row['company_name'],
                row['contact_name'],
                row['email'] if row['email'] else None,
                'real_estate',
                row['role'],
                int(row['team_size']) if row['team_size'].isdigit() else None,
                f"{row['city']}, {row['state']}",
                'exp001_csv'
            ))
            count += 1
        
        conn.commit()
        print(f"Imported {count} prospects")

if __name__ == "__main__":
    import_prospects()
