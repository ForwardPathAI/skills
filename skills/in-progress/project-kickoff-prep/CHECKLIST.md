# Pre-kickoff readiness checklist

Pick the decisions that matter for this kickoff from the topics below, and merge tasks that share an outcome. At most 10 tasks in total; fewer when they suffice. Open tasks first, blockers at the top, then completed ones.

Each is a native Markdown task on one line:

- [ ] **Action** — owner, due date, what closes it. For an unconfirmed decision: who confirms it, and when.
- [x] **Outcome** — short source tag. An explicit team update counts.

On a rerun, read the saved tasks and the team's latest updates first, and keep completed work checked. A merged task with any part still open stays unchecked and names the done part. Client questions belong in the agenda. Link to detail; a task carries no tables, subtasks, or summaries.

## Topics

### Team

- Project lead named and aware
- Build engineers named, time blocked for the whole build
- Design, QA, infra, and post-hypercare support covered
- Cover named for the lead and engineers during the build
- Client roles known: product owner, day-to-day contact, sign-off per gate

### Scope and plan

- Building against the signed SOW version
- Scope and out of scope restated for the build team
- Every milestone dated, tagged, owned, with a done line
- Timeline signed off internally by engineering and delivery
- Dates checked against holidays, PTO, and other builds
- Estimate reconciled with SOW hours

### Architecture

- Approach written down (shape, stack, hosting, tenancy) and agreed by the build engineers
- Sign-in method chosen and feasible on the client side
- Data known: sources, volume, PII, a real sample
- Integrations named, with owner and access path on each side
- Environments planned: who provisions what; ACR, Key Vault, CI status
- Security review: needed, owner, lead time, started
- Technical risks each have a mitigation and owner
- Build standards set: repo, branching, review, CI gates, definition of done

### Client dependencies

- Ask list specific: system, access level, format, grantor, due date
- Access requests filed, so week one is unblocked
- Client security or change process length known; slow ones already started
- Client blockers tracked in Linear

### Commercial and logistics

- Billing gates mapped to milestones, with who triggers each
- Invite sent; client agenda shared ahead
- Working rhythm set: channel, cadence, demos, who writes updates

### The call

- Questions split into on the call and later
- Success criteria drafted for the call to confirm
- Note-taker named; follow-ups out within one working day
