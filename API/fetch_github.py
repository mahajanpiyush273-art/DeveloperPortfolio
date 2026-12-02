import json
import urllib.request

API_URL = "https://api.github.com/users/mahajanpiyush273-art"


def main():
    req = urllib.request.Request(
        API_URL, headers={"User-Agent": "DeveloperPortfolio-Script"}
    )
    with urllib.request.urlopen(req, timeout=15) as resp:
        data = json.load(resp)

    summary = {
        "name": data.get("name"),
        "repos": data.get("public_repos"),
        "followers": data.get("followers"),
        "joined": data.get("created_at"),
    }
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
