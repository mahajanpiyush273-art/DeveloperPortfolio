# API Interaction Summary

**Name:** Piyush Mahajan  
**Roll Number:** 2601730165  
**GitHub:** [mahajanpiyush273-art](https://github.com/mahajanpiyush273-art)

---

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) lets different programs talk to a web server over HTTP using standard URLs and methods like `GET`, `POST`, `PUT`, and `DELETE`. Instead of sending a full webpage, the server sends structured data, usually in JSON format. This makes it easy for terminal tools, scripts, and web apps to read and use live data from a server.

---

## 2. HTTP Status Codes Observed

- **200 OK:** The request worked and the server sent back the requested data. I saw this when fetching my GitHub profile (`https://api.github.com/users/mahajanpiyush273-art`) and the posts list (`https://jsonplaceholder.typicode.com/posts`).
- **404 Not Found:** The requested URL or resource does not exist on the server. I saw this when testing a non-existent post (`https://jsonplaceholder.typicode.com/posts/9999`) with `curl -i`.

---

## 3. `jq` Filter Used

Command run in terminal:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

How each part works:

- `{ ... }` creates a new smaller JSON object instead of printing all fields from GitHub.
- `name:.name` reads the `.name` field (`"Piyush Mahajan"`) and keeps the key `name`.
- `repos:.public_repos` reads `.public_repos` (`10`) and renames the key to `repos`.
- `followers:.followers` reads `.followers` (`0`) and outputs it under `followers`.
- `joined:.created_at` reads `.created_at` (`"2026-08-25T05:35:58Z"`) and renames the key to `joined`.
