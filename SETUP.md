# Setup: from zero to a working agent team

## 0. Confirm the stack (one message to the lead)
Tell me the framework, build command and output folder, and where it is hosted. Then fill in the UNCONFIRMED lines in CLAUDE.md.

## 1. Put the site in a GitHub repo
Copy this kit into the repo root. Commit it to `main`.

## 2. Lock down `main`
GitHub → Settings → Branches → add a rule for `main`:
- Require a pull request before merging.
- Require the `quality` status check to pass.
- Require 1 approval (you).
- Block force pushes.

## 3. Get a baseline
Open Claude Code in the repo and run:
> Use the qa agent to audit the current site against the definition of done in CLAUDE.md. Report only. Change nothing.

Its report becomes your backlog.

## 4. Create the first issues
Use the task template. Starter backlog, based on the live page:

| # | Owner | Goal | Acceptance criteria |
|---|---|---|---|
| 1 | frontend | Replace the "Work" menu `#_` placeholder with a real, keyboard-operable menu | Menu opens and closes by keyboard, `aria-expanded` is set, no `#_` links remain |
| 2 | frontend | Fix heading order on every page | One `h1` per page, no skipped levels |
| 3 | frontend | Make project titles the link text | Each project link has its title as its accessible name |
| 4 | frontend | Add alt text to all images | No image without `alt`; decorative images use `alt=""` |
| 5 | optimizer | Compress the homepage video and add captions | MP4 smaller than before (report both sizes), poster image, `preload="none"`, captions or transcript |
| 6 | optimizer | Convert images to WebP or AVIF, add width and height, lazy-load | Lighthouse image metrics pass, no layout shift from images |
| 7 | optimizer | Per-page title, meta description, Open Graph tags | Every page has unique title and description, valid Open Graph tags |
| 8 | qa | Set the Lighthouse budgets in `lighthouserc.json` from the baseline | Budgets set, CI fails on regression |

Order matters: 1 to 4 first (they touch different files), then 5 to 7 in parallel, then 8.

Optional backend issue, only if you want a contact form:

| 9 | backend | Contact form endpoint | Validates input, honeypot field, rate limit per IP, no personal data in logs, tests for happy path, bad input and abuse |

Run it with: `scripts/new-task.sh 9 contact-form`, then ask Claude to use the backend agent for issue #9.

## 5. Run one issue end to end
```bash
scripts/new-task.sh 1 work-menu
cd ../<repo-name>-task-1
claude
```
Then in Claude Code:
> Use the frontend agent to do issue #1. Report in the format from CLAUDE.md.

When the PR opens:
> Use the qa agent to review PR #<n> against issue #1.

Read the QA report. If it passes and you agree, merge. If not, send the QA report back to the same agent.

## 6. Run agents in parallel
Each issue gets its own worktree, so you can open one terminal per issue. Two agents never edit the same branch. Keep to one owner per folder (see CLAUDE.md).

## 7. Ongoing
- New project page: create an issue, let frontend build it, optimizer optimize its media, qa review it.
- Monthly: run the qa audit again and open issues for regressions.

## Known limits
- Subagents are defined by the files in `.claude/agents/`. Edit those to change the team's behavior.
- The `frontend`, `optimizer` and `backend` agents can run commands, so review their diffs before merging. QA is read-only on source, but its shell can still write files. Keep QA's Bash commands to checks.
- Lighthouse is a sample, not a guarantee. Check real-device speed too.
- The stack in CLAUDE.md is a guess until you confirm it. Commands in the workflow and Lighthouse config assume a Nuxt project that generates a static site to `.output/public/`.
