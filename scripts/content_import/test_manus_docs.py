import os
import requests
import json
import time
from dotenv import load_dotenv

load_dotenv()

api_key = os.getenv("MANUS_API_KEY")

if not api_key:
    print("MANUS_API_KEY not found in .env")
    exit(1)

headers = {
    "x-manus-api-key": api_key,
    "Content-Type": "application/json"
}

# 1. Create Task
create_url = "https://api.manus.ai/v2/task.create"
payload = {
    "message": {
        "content": "Generate a high-quality image of a futuristic city at sunset."
    }
}

print("Creating task...")
response = requests.post(create_url, headers=headers, json=payload)
print(f"Status Code: {response.status_code}")
print("Response JSON:")
print(response.text)

try:
    resp_json = response.json()
    # guess task_id key
    task_id = resp_json.get("task_id") or resp_json.get("id") or (resp_json.get("data", {}).get("task_id"))
    print(f"Extracted Task ID: {task_id}")
    
    if task_id:
        # 2. Poll Task
        poll_url = f"https://api.manus.ai/v2/task.listMessages?task_id={task_id}"
        print(f"Polling {poll_url}...")
        poll_response = requests.get(poll_url, headers=headers)
        print(f"Poll Status Code: {poll_response.status_code}")
        print("Poll Response JSON:")
        print(poll_response.text)
except Exception as e:
    print(f"Error parsing json: {e}")
