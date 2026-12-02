---
title: "cmg — Collaborative Mockup Generator"
template: brief
version: 1.3.0
status: final
created: "2026-12-02"
updated: "2026-12-02"
sources: [AGENTS.md]
---

# cmg — Collaborative Mockup Generator

## Executive summary
cmg turns photos of hand-drawn mockups into interactive mockups during a design workshop, so groups can test and share their ideas before the session ends. Groups upload photos of their paper drafts. A facilitator runs Claude on a laptop to generate clickable mockups from them, and every participant browses and tests all groups' results in a shared gallery.

The first users are the CRISalid project team and the people from several universities it brings together in ideation workshops for a new app, CRISalid labo. Today their paper drafts can't be clicked through or shared with other groups during the session. Nothing in cmg is specific to CRISalid, so other projects can run the same kind of workshop with it.

The first version is small: an upload page, a gallery page and two shared directories. There are no accounts, and the app makes no model calls. A session succeeds when every group has tested at least one of its mockups before it ends.

## Problem
The CRISalid project team runs ideation workshops that bring together people from several universities to shape a new app, CRISalid labo. Groups sketch mockups by hand. Paper drafts can't be clicked through, so groups can't test their ideas or share them with the other groups while the session is still running. Mockups built after the workshop arrive too late to feed back into the discussion.

## Solution
A web app (Next.js, MUI, French and English, RGAA-accessible) used only during short workshop sessions:

- **Upload page:** a group submits 1 to 10 photos of its hand-made drafts, gives its group name and may add a comment or statement of intent (max 1024 characters). A group can submit several times.
- **Storage:** two writable directories. Uploads go in one, with a subdirectory per group submission. Generated mockups go in the other.
- **Generation:** both directories are mounted locally on a laptop where a Claude instance reads the uploads and writes the interactive mockups back to the server's generation directory. The app never calls a model itself.
- **Mockup format:** each mockup is static HTML, deployable as a static asset with no server-side language interpreter.
- **Gallery page:** participants browse and test their own group's mockups and every other group's, see each submission's original draft photos, and see each submission's state (waiting, generating, ready).
- **No accounts, no protection:** sessions are short and one-off, and the app is open while it runs. A group is just the name typed into the form, and submissions with the same name belong to the same group. Each submission gets its own subdirectory and its own mockup.

## What makes it different
Main alternatives: keep drafts on paper, have a designer build mockups after the workshop, or let each group prompt a generation tool on its own.

- **Within the session:** groups test mockups of their own ideas while they are still in the room. Paper can't be tested, and mockups built after the workshop arrive once the discussion is over.
- **Shared, not individual:** every group's mockups land in one gallery, so groups test each other's ideas. Individual prompting leaves each result in someone's own account.
- **Nothing to set up:** participants need no account, no tool and no prompting skills. They type a group name and upload photos. The facilitator handles generation.
- **On-brand mockups:** Claude builds them with the project's design kit (`src/ds/`), so they already look like the target app.

## Who it serves
- **Primary: workshop participants.** Staff from several universities working in groups during CRISalid labo ideation sessions. Success for them: they click through a mockup of their own idea and see the other groups' ideas before the session ends.
- **Secondary: the facilitator.** Runs the session and starts generation by hand on the laptop. Needs each submission's photos and comment in a predictable place.
- **Later:** teams on other projects running the same kind of workshop.

## Success criteria
- **SC-1 — Every group tests:** every group has tested at least one of its own mockups before the session ends.
- **SC-2 — Clean submissions:** every submission (1–10 photos, group name, optional comment) lands in its own subdirectory with nothing lost.
- **Stop signal:** if mockups regularly arrive too late for groups to test them in the session, the tool isn't working.

## Scope
- **In:** upload page, gallery page (mockups, original draft photos, submission state), the two shared directories (uploads with one subdirectory per submission; generated mockups), French and English UI, RGAA accessibility.
- **Out:** user accounts, authentication or any access protection, automatic generation (the facilitator starts it by hand), model or generation code in the app, archiving after the session (done by hand, outside the app).

## Vision
A standard tool for any team that runs co-design workshops, starting with other CRISalid apps, so that sketching on paper and testing mockups happen in the same session.

## Assumptions
- SC-2 (clean submissions) was proposed during drafting and accepted with the rest of the brief, not stated separately.

## Open questions
- How does the gallery match each mockup to its submission and group, and how does it learn a submission's state (waiting, generating, ready), given the facilitator starts generation by hand? Owner: next step (epic and stories). Revisit when slicing the gallery story.
