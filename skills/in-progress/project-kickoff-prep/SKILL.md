---
name: project-kickoff-prep
description: Prepare a client kickoff from its Linear project, SOW and client calls. Publish a concise internal readiness checklist and a client-safe agenda as two Linear project documents.
---

# Project kickoff prep

The kickoff call aligns the client's product team and ours on what is critical: the dates that matter, what we need from them and when, what is still open, and how we will both know the project worked. This skill turns what we already know into prep for that call, and sorts every **gap** in what we know into the side that owns it: a gap in what we know about the client becomes a question for the call, a gap in our own readiness becomes an owned action to close before it.

It writes two native documents in the resolved Linear project:

- **Internal page**: a short readiness checklist for the team, with links to the client agenda, project milestones and relevant internal evidence.
- **Client page**: the share-safe subset, to screen-share or send. [EXT] dates, what we need from them, questions, success criteria, and the agenda.

## Rules

- **[INT] stays internal.** No [INT] milestone, readiness item, internal note, risk, billing gate, estimate, or rate ever goes on the client page. When unsure whether a fact is client-safe, keep it internal.
- **Gaps become questions or to-dos.** A date, owner, measure, or dependency the sources leave open is a question on the page, never a guess. A readiness item without evidence is an open checklist item with an owner, never a tick.
- **Cite sources.** Every date, commitment, success criterion, and checked item on the internal page names where it came from (milestone, SOW section, document, or Granola meeting and date).
- **Write scope.** Update only the two kickoff documents in the resolved Linear project. Preserve access settings and never contact the client.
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

Review these topics across the sources. Use the audience-specific layouts in PAGES.md to decide where each finding belongs.

1. **Readiness checklist** (internal only): use [CHECKLIST.md](CHECKLIST.md) to select and consolidate the decisions that matter before this call.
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

Use the internal and client titles in [PAGES.md](PAGES.md).

1. List documents with `list_documents(projectId=<resolved project ID>)`, following pagination. Match each title within that project. If several match, ask which document to update.
2. Read each existing document first and preserve team edits and current checkbox states when consolidating items. Save each document’s complete Markdown with `save_document`. For an existing match, pass its `id` to preserve its link. For a missing document, pass `project=<resolved project ID>`, `title`, and `content`. The client version is prepared for screen-sharing; publishing it in Linear does not authorize external sharing.
3. Verify both documents appear in the project's document list. Read each back with `get_document`, confirm its content and audience, verify that the internal task list round-trips with the intended count and checked states, and retain its Linear URL. If a write has an uncertain outcome, re-list the project before retrying. If publishing fails, report which documents were saved and what remains.

### 6. Report

Reply with:

- both verified Linear document links, internal first
- counts: readiness items ready / open / to confirm, dates, things we need, open questions (on the call / later), success criteria
- up to three decisions that affect whether the call can go ahead, with owners
- milestones you marked internal because they had no prefix
- any source you could not read
