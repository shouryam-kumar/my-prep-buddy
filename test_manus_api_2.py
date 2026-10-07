import os
import requests
import json
from dotenv import load_dotenv

load_dotenv()

api_key = os.getenv("MANUS_API_KEY")

if not api_key:
    print("MANUS_API_KEY not found in .env")
    exit(1)

headers = {
    "Authorization": f"Bearer {api_key}",
    "Content-Type": "application/json"
}

data = {
    "model": "dall-e-3",
    "prompt": "High quality educational illustration of Devendranath Tagore and Keshab Chandra Sen expanding the intellectual reach of the Brahmo Samaj, clean textbook style, warm historical color palette",
    "n": 1,
    "size": "1024x1024"
}

urls_to_test = [
    "https://api.manus.ai/v1/images/generations",
    "https://api.manus.ai/api/v1/images/generations",
    "https://api.manus.ai/v1/generations"
]

for url in urls_to_test:
    print(f"Testing {url}...")
    try:
        response = requests.post(url, headers=headers, json=data)
        print(f"Status Code: {response.status_code}")
        print("Response:")
        print(response.text)
        print("-" * 20)
    except Exception as e:
        print(f"Error: {e}")

