# DeveloperPortfolio

Beginner Developer Ecosystem Portfolio created by **Piyush Mahajan** (Roll No: `2601730165`, B.Tech CSE AI & ML, K.R. Mangalam University, Gurugram).

- **GitHub:** [github.com/mahajanpiyush273-art](https://github.com/mahajanpiyush273-art)
- **LinkedIn:** [linkedin.com/in/piymahajan](https://www.linkedin.com/in/piymahajan)
- **Portfolio Website (Vercel):** [https://portfolio-website-ruddy-beta-54.vercel.app/home.html](https://portfolio-website-ruddy-beta-54.vercel.app/home.html)
- **Portfolio Website (GitHub Pages):** [https://mahajanpiyush273-art.github.io/portfolio-website/](https://mahajanpiyush273-art.github.io/portfolio-website/)
- **Portfolio Website Repo:** [github.com/mahajanpiyush273-art/portfolio-website](https://github.com/mahajanpiyush273-art/portfolio-website)
- **Capstone Pages Site:** [https://mahajanpiyush273-art.github.io/DeveloperPortfolio/](https://mahajanpiyush273-art.github.io/DeveloperPortfolio/)
- **Technical Resume (PDF):** [Open Portfolio/resume.pdf](https://mahajanpiyush273-art.github.io/DeveloperPortfolio/Portfolio/resume.pdf)

---

## Repository Layout

```text
DeveloperPortfolio/
├── Linux/             # Q1 (CO1) - System profile, binary conversion, command outputs
├── ShellScripts/      # Q2 (CO2) - sysinfo.sh, sysinfo_output.txt, backup.sh
├── API/               # Q3 (CO3) - GitHub & JSONPlaceholder JSON responses + Python script + summary
├── Portfolio/         # Q4 (CO4) - Resume PDF, learning roadmap, and full portfolio website
│   └── website/       # Multi-page portfolio website (home, about, skills, projects, achievements, contact)
├── Screenshots/       # Supporting screenshots for backup script, GitHub, and LinkedIn
├── assets/            # Static website assets
├── .gitignore         # Ignores cache, venv, .env, OS files, backups, and temp files
├── index.html         # GitHub Pages capstone portfolio summary page
└── README.md          # Project overview & links
```

---

## Sections Included

1. **Linux Commands & System Documentation ([Linux/](Linux/))**
   - [Linux/system_profile.md](Linux/system_profile.md): Workstation hardware/OS table (`lscpu`, `free -h`, `lsblk`, `uname -a`) and manual binary conversions (`75` to binary and `110101` to decimal).
   - [Linux/commands_output.txt](Linux/commands_output.txt): Terminal outputs for `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h`.

2. **Shell Scripting & Automation ([ShellScripts/](ShellScripts/))**
   - [ShellScripts/sysinfo.sh](ShellScripts/sysinfo.sh): Executable script that prints author info, date, CPU model/cores, memory usage, and top 3 processes by CPU usage.
   - [ShellScripts/sysinfo_output.txt](ShellScripts/sysinfo_output.txt): Saved output from running `./ShellScripts/sysinfo.sh`.
   - [ShellScripts/backup.sh](ShellScripts/backup.sh): Executable script that validates the folder argument, creates a timestamped `.tar.gz` backup in `~/DeveloperPortfolio_Backups/`, prints file size, and appends to `backup.log`.

3. **GitHub Repository & API Interaction ([API/](API/))**
   - [API/github_profile.json](API/github_profile.json): JSON fetched from `https://api.github.com/users/mahajanpiyush273-art`.
   - [API/sample_posts.json](API/sample_posts.json): JSON fetched from `https://jsonplaceholder.typicode.com/posts` (100 posts).
   - [API/fetch_github.py](API/fetch_github.py): Python script fetching the GitHub profile summary via standard library `urllib.request`.
   - [API/api_summary.md](API/api_summary.md): Short explanation of REST APIs, HTTP 200 vs 404 status codes, and the `jq` filter used.

4. **Developer Portfolio & Career Roadmap ([Portfolio/](Portfolio/) and [index.html](index.html))**
   - [Portfolio/resume.pdf](https://mahajanpiyush273-art.github.io/DeveloperPortfolio/Portfolio/resume.pdf): One-page technical resume (opens directly in browser; [Download raw PDF](https://raw.githubusercontent.com/mahajanpiyush273-art/DeveloperPortfolio/main/Portfolio/resume.pdf)).
   - [Portfolio/learning_roadmap.md](Portfolio/learning_roadmap.md): Semester-wise plan from Semester 1 through Semester 3+ (AI & ML).
   - [Portfolio/website/](Portfolio/website/home.html): Full multi-page portfolio website ([Vercel](https://portfolio-website-ruddy-beta-54.vercel.app/home.html) | [GitHub Pages](https://mahajanpiyush273-art.github.io/portfolio-website/) | [In-Repo Pages](https://mahajanpiyush273-art.github.io/DeveloperPortfolio/Portfolio/website/home.html)).
   - [index.html](index.html): Capstone portfolio summary page ([Live Site](https://mahajanpiyush273-art.github.io/DeveloperPortfolio/)).

---

## Screenshots

### Backup Script Output
![Backup Demo](Screenshots/backup_demo.png)

### GitHub Profile
![GitHub Profile](Screenshots/github_profile.png)

### LinkedIn Profile
![LinkedIn Profile](Screenshots/linkedin_profile.png)
