<!-- BEGIN:nextjs-agent-rules -->

## This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` (resolved from this file's directory; in monorepos the `next` package may not be visible from the repo root) before writing any code. Heed deprecation notices.

This block is written and re-added by `next dev` — verify at `node_modules/next/dist/server/lib/generate-agent-files.js`. Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean.

<!-- END:nextjs-agent-rules -->

<!-- bmad:context -->
<!-- Verified 2026-12-02 against 653e82a. Managed by bmad-project-context; edits inside this block are replaced on refresh. Keep anything you want preserved outside the markers. -->

## cmg

Collaborative mockup generator for design workshops: participants upload photos of hand-made mockup drafts, a third-party tool turns them into interactive mockups, and participants test those online. Next.js 16 (App Router, `src/`), React 19, TypeScript, npm. Not a CRISalid app: ignore CRISalid, IKG and Neo4j instructions from other configs here.

## Policy

- Start work only from a clean `main`; on any other branch, stop and ask. Exception: a very quick build may continue on a feature branch created just for it.
- Never commit on `main`. Create the story branch yourself before the first edit: `story-<epic>-<story>-<slug>` (e.g. `story-2-2-add-photo-upload`). Very quick builds may use a short descriptive name without the prefix.
- Local git only (branch, add, commit). Never `git push`, never create or merge PRs; the maintainer pushes and opens the PR every story requires.
- The app never calls an LLM or generation model itself: it submits draft photos, waits for the third-party tool to produce the mockups, and navigates to them. Do not add model SDKs or generation code.
- Every user-facing string ships in French and English; never hard-code UI text in one language. TODO: i18n library not chosen yet.
- UI must meet RGAA accessibility requirements: labelled controls, alt text on images, keyboard navigation, sufficient contrast.

## Where things are

- Design kit: `src/ds/` (TODO: not created yet). Each story regenerates the design system that Claude uses to build interface mockups; Claude syncs it from this repo's GitHub link, so it must be built and committed.
- `src/ds/index.ts` is the kit barrel: export every kit component, `theme`, `ThemeProvider`, `CssBaseline`, `AppBanner`, and every MUI primitive the screens use (Typography, Button, …). A component or primitive missing from the barrel is invisible to the mockup tool.
- `npm run build:ds` (esbuild; TODO: script not written yet) emits `dist/ds/bundle.js` (IIFE assigning `window.Cmg`, with react/react-dom external), `bundle.css` and `index.d.ts`. Run it and commit `dist/ds/` before finishing a story.
- Never move existing components into `src/ds/`; add kit components there and leave existing ones where they are.

## Running and verifying

- Use npm (`package-lock.json`); never yarn, pnpm or bun, despite what the README lists.
- Node >= 20.9 (required by Next 16).

## Conventions that differ from defaults

- UI is MUI: `@mui/material`, `@mui/material-nextjs`, `@emotion/react`, `@emotion/styled`. Build with MUI components and the theme, not CSS modules. TODO: not installed yet.
- Load Geist from the `geist` npm package (`geist/font/sans`), not `next/font/google`, so the font files exist on disk for the design kit, and set it as the MUI theme `fontFamily`. The scaffold's `src/app/layout.tsx` still uses `next/font/google`; replace it when MUI is added.

<!-- /bmad:context -->
