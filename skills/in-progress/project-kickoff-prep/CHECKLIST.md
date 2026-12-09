# Pre-kickoff readiness checklist

The internal "are we actually ready" list, for the top of the internal page. Where [QUESTIONS.md](QUESTIONS.md) turns gaps in what we know about the client into questions, this turns gaps in our own readiness into owned actions to close before the call.

A checked box is a claim about us, not about the client. It is only `✓` when a source proves it.

## States

- `✓` **Ready** — the sources prove it. Name the evidence in the row (Linear member, SOW section, document, Granola meeting and date).
- `☐` **Open** — not proven. Every open item names an owner on our side, the action, and the date it is due before the call.
- `?` **To confirm** — only a person can answer it. Name the person, and whether it is on the call or before it.

Never mark `✓` from assumption, or from the project merely existing. When a whole group cannot be assessed from the sources, keep its items `?` with the person who can answer, and say so in the report — do not leave the group out and do not fill it with generic ticks.

Drop an item that does not apply (no design role on a pure integration build) rather than marking it ready, and list the drops in the report.

## The checklist

Ownership first, then the plan, then the build approach, then dependencies, then the call itself.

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

## After building it

Every `☐` and `?` is a to-do on our side, not a question for the client. When closing one needs the client, it also goes in **What we need from the client** or **Open questions** — say which on the checklist row.

Open items that block the call come first on the page, then the rest by due date.
