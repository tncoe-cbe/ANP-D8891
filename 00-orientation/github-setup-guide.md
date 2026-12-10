# GitHub Setup Guide (Day 0)

Follow every step. If a step fails, write the exact error in the chat — do not skip.

## 1. Create your GitHub account
- Sign up at github.com with a **personal** email you will keep after college.
- Username: professional and short, e.g. `priya-reddy` or `priyareddy-data`. Avoid `cooldude007`.
- Turn on two-factor authentication (Settings → Password and authentication).

## 2. Install Git
- Download from https://git-scm.com/downloads and install with default options.
- Open **Git Bash** (Windows) or Terminal (Mac/Linux) and check:

```bash
git --version
```

## 3. Tell Git who you are (once per computer)

```bash
git config --global user.name "Priya Reddy"
git config --global user.email "the-email-you-used-on-github@example.com"
git config --global init.defaultBranch main
git config --list          # check
```

## 4. Create your profile README
1. Create a **public** repo with exactly your username as its name (e.g. `priya-reddy/priya-reddy`) and tick *Add a README*.
2. Paste the [profile README template](profile-readme-template.md), edit it, commit.
3. Open your profile page — the README now shows at the top.

## 5. Create your batch repo from the template
1. Open https://github.com/tncoe-cbe/ANP-D8891-intern-template → **Use this template → Create a new repository** (owner: your own account).
2. Name: `pcgai-<rollno>` (e.g. `pcgai-t07`), **Public**, description: *"PCGAI program — daily work, projects and capstone"*.
3. Clone it:

```bash
cd Documents
git clone https://github.com/<username>/pcgai-<rollno>.git
cd pcgai-<rollno>
```

GitHub will ask you to sign in in the browser the first time you push (Git Credential Manager). If it asks for a password, use a **personal access token**, not your GitHub password.

## 6. First commit and push

```bash
mkdir day-00
echo "# Day 00 - Orientation" > day-00/README.md
git status                 # red = not staged
git add .
git status                 # green = staged
git commit -m "day-00: orientation and repo setup"
git push
```

Refresh the repo page — your file is there.

## 7. The daily loop (memorise this)

```bash
git pull                   # always first, especially if you use two computers
# ... do your work ...
git add .
git commit -m "day-03: lookups on greenleaf orders"
git push
```

## 8. Rules
- **Commit message format:** `day-XX: what you did` — short, present tense.
- **Never commit:** passwords, API keys, `.env` files. The template's `.gitignore` blocks them; do not delete it.
- Big files: Excel files up to ~25 MB are fine. Never commit videos.
- Each day folder gets a `README.md`: what I did · what I learned · where I got stuck · insights.

## 9. Common errors

| Error | Fix |
|---|---|
| `fatal: not a git repository` | You are in the wrong folder — `cd` into your repo |
| `rejected ... fetch first` | Someone (or you on another PC) pushed first — run `git pull`, then `git push` |
| `Author identity unknown` | Do step 3 |
| `Permission denied` / `403` | Signed in as a different GitHub user — sign out in Credential Manager and push again |
| Merge conflict | Open the file, keep the right lines, delete the `<<<<<<<` `=======` `>>>>>>>` markers, then add/commit/push |

## Practice (optional, 15 min)
GitHub's own Hello World exercise teaches branches and pull requests, which we use from Module 5: https://docs.github.com/en/get-started/start-your-journey/hello-world
