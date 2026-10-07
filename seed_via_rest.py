import json
import os
import requests
import sys

URL = "https://tydzylmalrujrpxxzrwh.supabase.co/rest/v1/questions"
KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR5ZHp5bG1hbHJ1anJweHh6cndoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzMjQ3OTIsImV4cCI6MjA5MzkwMDc5Mn0.s_0z0hy9swbZapkSW4BL9uuo27Cinaeu-oPBriCVxf0"

headers = {
    "apikey": KEY,
    "Authorization": f"Bearer {KEY}",
    "Content-Type": "application/json",
    "Prefer": "return=minimal"
}

TOPIC_MAP = {
    'Quantitative Mathematics': 'ebcf0f4f-1a02-496c-b379-351a3a7b9715',
    'Quantitative Aptitude': 'ebcf0f4f-1a02-496c-b379-351a3a7b9715',
    'Logical Reasoning': '09a446a1-dc37-4f48-9fa3-0fb6633abdbc',
    'English Language': '5d82b2f0-b575-4872-a12f-ecd0ab3b98b8',
    'GA & GS': 'c969517b-9203-4790-a06b-ce74b6885cf9'
}

def seed_db():
    with open("poc_parsed.json", "r") as f:
        questions = json.load(f)
        
    records = []
    for q in questions:
        topic_name = q.get('topic_name')
        if topic_name == 'Quantitative Mathematics':
            topic_id = TOPIC_MAP['Quantitative Aptitude']
        else:
            topic_id = TOPIC_MAP.get(topic_name, TOPIC_MAP['GA & GS'])
            
        record = {
            "topic_id": topic_id,
            "question_text": q['question_text'],
            "options": q['options'],
            "correct_option": q['correct_option'],
            "explanation": q['explanation'],
            "difficulty": 2,
            "tags": ["SSC CGL 2025", "PYQ"]
        }
        records.append(record)
        
    print(f"Total records to insert: {len(records)}")
    
    # Chunk into 100
    chunk_size = 100
    for i in range(0, len(records), chunk_size):
        chunk = records[i:i + chunk_size]
        try:
            res = requests.post(URL, headers=headers, json=chunk)
            if res.status_code >= 400:
                print(f"Error inserting chunk {i}: {res.text}")
                # We can't insert anonymously maybe
                sys.exit(1)
            print(f"Inserted chunk {i} to {i+len(chunk)}")
        except Exception as e:
            print(f"Exception: {e}")
            sys.exit(1)
            
    print("Done!")

if __name__ == "__main__":
    seed_db()
