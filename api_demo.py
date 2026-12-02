#!/usr/bin/env python3
"""Fetch and display a sample post from JSONPlaceholder."""
import json
import urllib.request

API_URL = "https://jsonplaceholder.typicode.com/posts/1"

def main():
    request = urllib.request.Request(
        API_URL,
        headers={"User-Agent": "Beginner-Developer-Portfolio"}
    )
    with urllib.request.urlopen(request, timeout=15) as response:
        data = json.loads(response.read().decode("utf-8"))

    print("API response received:")
    print(json.dumps(data, indent=2))

if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        print(f"Request failed: {error}")
        print("Check your internet connection and try again.")
