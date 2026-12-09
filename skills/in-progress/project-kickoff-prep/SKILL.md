---
name: project-kickoff-prep
description: Prepare a client kickoff from its Linear project, SOW and client calls. Publish a concise internal readiness checklist and a client-safe agenda as two Linear project documents. Use when preparing for a kickoff call, checking we are ready for one, or drafting its agenda.
---

# Project kickoff prep

Turn what we know into two **scannable** Linear project documents for the kickoff call, and route every **gap** to the side that owns it: a gap about the client becomes a question for the call; a gap in our own readiness becomes an owned to-do before it.

- **Internal brief**: at most 10 readiness tasks, linked to evidence.
- **Client agenda**: the share-safe subset, agenda first.

## Rules

- **Scannable.** One line per item, fragments over sentences, tables over paragraphs, no intro or summary prose. Link to a record instead of restating it.
- **Internal stays internal.** The client agenda carries no [INT] or `Billing -` milestone, readiness task, risk, estimate, hour, rate, or price. Unsure → internal.
- **Gaps, not guesses.** An unknown date, owner, measure, or dependency becomes a question or an open task.
- **Cite** every date, commitment, success criterion, and checked task on the internal brief with a short source tag: milestone, SOW §, doc, Granola meeting + date, or team update.
- **Write scope.** Touch only the two kickoff documents in the resolved project, keep their access settings, and contact no one. Saving the client agenda in Linear does not authorize sharing it.
- Linear MCP fails, or the project resolves to zero or several matches → stop and say so.

## Steps

### 1. Resolve the project

`get_project` with the user's name, ID, or URL, plus `includeMilestones`, `includeMembers`, `includeResources`. State project, client, and kickoff date in one line.

### 2. Gather

Done when every milestone is read, the SOW is read or marked missing, and every Granola meeting with the client is read.

- **Linear**: milestones (`list_milestones`), project description, documents (`list_documents` with `projectId`), issues blocked on the client. `[EXT]` is client-facing; `[INT]` and `Billing -` are internal; an untagged milestone is internal unless its description says otherwise, and goes in the report.
- **SOW**: from the project's resources or documents, read through whichever connector holds the link. None linked → ask once; still none → mark SOW-backed items as gaps. Take scope, out of scope, assumptions, client responsibilities, acceptance criteria, dates and gates, hosting, hypercare.
- **Granola**: `search_meetings` with `participant` = client company or domain from first contact to today, plus a `query` on the project name; read notes with `get_meetings`; then `search_transcripts` on those meetings for goals, numbers, deadlines, commitments, and worries ("by", "deadline", "need", "must", "goal", "measure", "concern", "worried"). Take what they want, what each side promised, and anything that contradicts the SOW.

### 3. Build the content

[PAGES.md](PAGES.md) decides which document each piece lands in. Done when each piece is filled, says "None", or names its gaps.

1. **Readiness tasks** (internal): per [CHECKLIST.md](CHECKLIST.md).
2. **Snapshot**: client · project · kickoff · go-live · weeks · our team · client contacts and roles. Four lines at most.
3. **Key dates**: milestone, date, owner, done when, in date order. Flag an undated [EXT] milestone, a past date, under 3 working days between an [INT] check and the [EXT] milestone it guards, and a span over Christmas to New Year.
4. **What we need**: item (access, data, person, decision), from whom, due, milestone it blocks. Most are due by `[EXT] Client dependencies due`.
5. **Open questions**: per [QUESTIONS.md](QUESTIONS.md). At most 8 marked **on the call**; the rest **by <date>**.
6. **Success**: at most 5 criteria, each with measure, target, baseline, and sign-off. SOW acceptance criteria first, then goals stated on calls. A missing part shows "to confirm" and becomes a question.
7. **Risks** (internal): SOW assumptions, SOW-vs-call mismatches, shaky dependencies, tight dates. Each lands on the readiness task it affects.
8. **Agenda**: 60 minutes, timeboxed: introductions and roles, goals and success, scope, key dates, what we need, open questions, working rhythm, next steps.

### 4. Write the documents

Lay out both per [PAGES.md](PAGES.md). Then scrub the client agenda against **Internal stays internal**; fix any hit and scrub again.

### 5. Publish

1. `list_documents(projectId=<resolved ID>)`, every page; match the titles in [PAGES.md](PAGES.md). Several matches → ask which.
2. Existing document: read it, keep team edits and checked states, then `save_document` with its `id` so the link holds. Missing: `save_document` with `project`, `title`, and `content`.
3. Read each back with `get_document`: right audience, task count and checked states intact. Uncertain write → re-list before retrying. Failure → report what saved and what remains.

### 6. Report

Six lines at most:

- both verified links, internal first
- `Ready n of m`, then up to three decisions that gate the call, each with its owner
- assumptions made: untagged milestones marked internal, sources not read
