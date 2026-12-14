# riyan-durrani.com: agent rules

Read this file first. Every agent follows it.

## Stack
- Framework: Nuxt 4 (Vue 3, TypeScript).
- Dev server: `npm run dev`. Static build: `npm run generate`, output in `.output/public/`.
- Host: UNCONFIRMED (Netlify, Vercel or Cloudflare Pages).

## Commands
- Install: `npm ci`
- Lint: `npm run lint`
- Build (static site): `npm run generate`
- Test: `npm test` (runs only if the script exists)
- Performance audit: `npx @lhci/cli autorun --config=lighthouserc.json` (after build)

## Ownership (one owner per path, no overlap)
- **frontend**: `app/` (pages, components, layouts, styles).
- **optimizer**: `public/assets/`, media, image and video config, SEO meta and tags.
- **backend**: `server/`, `server/api/`, data models, migrations, env schema. Writes its own `*.test.*` files next to the code.
- **qa**: read-only on source. Writes only to `qa-reports/` and `tests/`.
- **lead (human)**: priorities, branch protection, merges, dependency approvals.

## Working rules
- One issue = one branch = one PR. Branch name: `task/<issue>-<slug>`.
- Make the smallest change that meets the acceptance criteria.
- No new dependency without lead approval.
- Never edit `.github/`, `lighthouserc.json`, or `CLAUDE.md` unless the issue says so.
- Never commit secrets or `.env` files.
- No agent merges. Only the lead merges to `main`.

## Definition of done (every PR)
- Every acceptance criterion in the issue is met, with evidence in the PR description.
- `npm run lint` and `npm run generate` pass with no new warnings.
- Lighthouse, mobile: Performance, Accessibility, Best Practices and SEO each at 90 or above.
- Largest Contentful Paint under 2.5 s on mobile.
- Headings in order, one `h1` per page, no skipped levels.
- Real links only (no `#` or `#_` placeholders). Interactive menus work by keyboard.
- Every meaningful image has alt text. Decorative images use `alt=""`.
- Images: WebP or AVIF, explicit width and height, lazy-loaded below the fold.
- Video: compressed, has a poster image, `preload="none"`, and a captions or transcript alternative.

## Report format (every agent ends with this)
- Branch and PR number
- Files changed
- Each acceptance criterion: met or not met, with evidence
- Risks
- "Not checked:" line
