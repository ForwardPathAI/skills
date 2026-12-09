# Pre-kickoff readiness checklist

Use the topics below as prompts when reviewing evidence. Choose the outstanding decisions that matter for this kickoff and combine tasks that have the same outcome. Put blockers and other open actions first, then completed items. Use at most 10 checkboxes **in total** across both groups; use fewer when they suffice.

Write each item as a native Markdown task on its own line:

- [ ] **Action** — owner and due date. State what will close it. For an unconfirmed decision, name the person who can confirm it and when.
- [x] **Completed outcome** — cite the evidence briefly. An explicit update from the team counts as evidence.

On a rerun, read the saved tasks and the team's latest updates before changing them. Keep completed work checked. If a combined outcome still depends on an open action, leave it unchecked and acknowledge the completed part. Keep the client's questions in their agenda. Link to supporting detail instead of adding status tables, subtasks or duplicate summaries.

## Topics to consider

### Team and ownership

- Project lead named: one person accountable for delivery, and they know it.
- Build engineers named and their time blocked: who, and how much of the week, for the whole build — not "the team".
- Rest of the roles covered: design, QA, platform or infra, and who supports the app after hypercare.
- Cover for absence: who picks up if the lead or an engineer is away during the build window.
- Client roles known: product owner with the final say, day-to-day contact, and who signs each gate.

### Scope and plan

- SOW signed, and the version we build against is the signed one.
- Scope and out of scope written for the building team in our words, not only in SOW language.
- Every milestone has a date, an `[INT]` or `[EXT]` tag, an owner, and one line of "done".
- Timeline signed off internally by engineering and delivery — not accepted because the SOW says so.
- Dates sanity-checked against real capacity: holidays, the Christmas break, PTO, other client builds.
- Estimate reconciled with SOW hours; any variance understood before the call, not during it.

### Architecture and technical approach

- Architecture alignment done and written where the build team will find it: shape, stack, hosting, tenancy.
- The build pair has seen and agreed that approach — alignment is with the engineers doing the work, not only the lead.
- Sign-in decided (Entra ID, Google, other) and confirmed possible on the client's side.
- Data understood: sources, volume, PII or regulated data, and what a real sample looks like.
- Integrations named, with the owner and the access path on each side.
- Environments and infra planned: what exists, what we provision, what the client provisions, and whether ACR, Key Vault, and CI are ready or scheduled.
- Security and compliance: whether a review is needed, who runs it, how long it takes, and whether it has started.
- Technical risks listed, each with a mitigation and an owner — including anything the SOW assumes we solve for free.
- Build standards agreed: repo, branch model, review, CI gates, and definition of done.

### Client dependencies

- The ask list is complete and specific — system, access level, format, the person who grants it, the date due — never "IT access".
- Access requests sent, lead times confirmed, and week one not waiting on a request we have not filed.
- Client security or change process length known; where it is slow, the request is already with them.
- Client blockers tracked in Linear and visible to the client.
- Sample data and any data transfer arranged or scheduled.

### Commercial and logistics

- Billing gates mapped to milestones; invoicing dates and who triggers each are known.
- Kickoff logistics set: date, duration, invitees, link, agenda, and both pages sent ahead of the call.
- Working rhythm agreed internally: channel with the client, cadence, demo dates, who writes the updates.

### On the call

- Open questions prioritized: which must be answered on the call to start, which can wait for a date.
- Success criteria drafted, so the call confirms them instead of inventing them.
- A note-taker assigned, and a time within one working day to turn notes into decisions and follow-ups.
