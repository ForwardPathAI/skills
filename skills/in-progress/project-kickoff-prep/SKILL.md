---
name: project-kickoff-prep
description: Prepare a client project kickoff call from the Linear project, its SOW, and Granola calls with the client, as two pages - an internal prep page and a client-safe page to share on the call - covering a pre-kickoff readiness checklist, key dates, what we need from the client, open questions, and what success looks like. Use when preparing for a kickoff call, checking whether we are ready for it, drafting a kickoff agenda, or listing what to ask or get from a client before a build starts.
---

# Project kickoff prep

The kickoff call aligns the client's product team and ours on what is critical: the dates that matter, what we need from them and when, what is still open, and how we will both know the project worked. This skill turns what we already know into prep for that call, and sorts every **gap** in what we know into the side that owns it: a gap in what we know about the client becomes a question for the call, a gap in our own readiness becomes an owned action to close before it.

It writes two pages:

- **Internal page**: everything, for our team before the call. Opens with the readiness checklist, then [INT] milestones, risks, billing gates, and where each fact came from.
- **Client page**: the share-safe subset, to screen-share or send. [EXT] dates, what we need from them, questions, success criteria, and the agenda.

## Rules

- **[INT] stays internal.** No [INT] milestone, readiness item, internal note, risk, billing gate, estimate, or rate ever goes on the client page. When unsure whether a fact is client-safe, keep it internal.
- **Gaps become questions or to-dos.** A date, owner, measure, or dependency the sources leave open is a question on the page, never a guess. A readiness item without evidence is an open checklist item with an owner, never a tick.
- **Cite sources.** Every date, commitment, success criterion, and `✓` on the internal page names where it came from (milestone, SOW section, document, or Granola meeting and date).
- **Read-only.** Write nothing to Linear, the SOW, or Granola, and never contact the client. The pages are the only output.
- If the Linear MCP fails or can't resolve the project to one match, stop and say so.

## Steps

### 1. Resolve the project

Call `get_project` with the user's name, ID, or URL, with `includeMilestones`, `includeMembers`, and `includeResources`. Record the name, ID, lead, members, start and target dates, and the client's name. If several projects match or none does, ask which one.

State the project, client, and kickoff date in one line before going on.

### 2. Gather

Read three sources. Done when every milestone is read, the SOW is read or marked missing, and every Granola meeting with the client is read.

**Linear.**

- Milestones (`list_milestones`): name, date, description, progress. A name starting `[EXT]` is client-facing; `[INT]` is internal; `Billing -` is internal. For a name with no prefix, decide from its description; if still unclear, mark it internal and list it in the report so the user can tag it.
- Project description and documents (`list_documents` with `projectId`).
- Open issues labelled as client dependencies or blocked on the client, if any.

**SOW.** Look for it in the project's resources and documents. Read it through whichever connector holds the link (SharePoint, Notion, Google Drive). If no SOW is linked, ask the user for it once; if they have none, go on and mark every SOW-backed section as a gap. From the SOW take: scope and deliverables, what is out of scope, assumptions, client responsibilities, acceptance criteria, named dates and gates, hosting, hypercare.

**Granola.** Find meetings with the client: `search_meetings` with `participant` set to the client's company or domain, from first contact to today, plus a `query` search on the project name. Read each meeting's notes with `get_meetings`. Then use `search_transcripts` on those meetings for goals, numbers, deadlines, commitments, and worries ("by", "deadline", "need", "must", "goal", "measure", "concern", "worried"). Take what they said they want, what they promised to give us, what we promised them, and anything that contradicts the SOW.

### 3. Build the content

Build these sections. Done when each one is filled or names its gaps.

1. **Readiness checklist** (internal only): from [CHECKLIST.md](CHECKLIST.md). Grouped checkboxes for what must be true before the call — ownership, scope and plan, architecture, client dependencies, commercial, and the call itself. Mark each `✓` only where the sources prove it, naming the evidence; everything else is `☐` open with an owner and a date, or `?` to confirm with a named person. Drop items that do not apply and list the drops in the report.
2. **Snapshot**: client, project, kickoff date, go-live date, build length in weeks, our team, and the client people we know of with their roles.
3. **Key dates**: every milestone in date order, with [EXT] or [INT], date, owner (us or client), and what "done" means in one line. Flag an [EXT] milestone with no date, a date already past, a gap under 3 working days between an [INT] check and the [EXT] milestone it guards, and a span over the Christmas to New Year break.
4. **What we need from the client**: access, data, people, and decisions, each with who gives it and the date it is due. Tie each one to the milestone it blocks; most are due by `[EXT] Client dependencies due`.
5. **Open questions**: from [QUESTIONS.md](QUESTIONS.md). Each question names what it unblocks and is marked **on the call** (needed to start) or **by <date>** (needed before a later milestone).
6. **Success**: what success looks like, as measurable criteria. Each has a measure, a target, a baseline, and who signs it off. Take them from SOW acceptance criteria first, then goals the client stated on calls. A criterion missing any of the four becomes a question.
7. **Risks and mismatches** (internal only): SOW assumptions to confirm, places the SOW and the calls disagree, dependencies at risk, and dates that look tight.
8. **Agenda**: a 60-minute agenda, timeboxed, built from the sections above. Default order: introductions and roles, goals and success, scope and out of scope, key dates, what we need from you, open questions, working rhythm (channels, cadence, demos), next steps.

### 4. Write the pages

Lay out both pages per [PAGES.md](PAGES.md). Before you publish, check the client page against the internal page: no [INT] or `Billing -` milestone name, no readiness item, no section 7 content, no hours, rates, or prices. Fix any hit and check again.

### 5. Publish

With an artifact tool, publish each page as its own private artifact. On a re-run for the same project, update the two artifacts from the last run in place, so links people already have keep working. Without one, write `kickoff-<project-slug>-internal.html` and `kickoff-<project-slug>-client.html` in the working directory.

### 6. Report

Reply with:

- both links or file paths, internal first
- counts: readiness items ready / open / to confirm, dates, things we need, open questions (on the call / later), success criteria
- the open readiness items that block the call, each with its owner — the user should be able to see at a glance whether to go ahead
- the top three gaps to close before the call across the checklist and the client questions, and who on our side can close them
- checklist items dropped as not applicable
- milestones you marked internal because they had no prefix
- any source you could not read
