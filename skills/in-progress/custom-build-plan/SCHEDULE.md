# Schedule rules

How to date the Custom Build milestones. Plan mode uses this to build the baseline; Track mode uses it to re-plan. Work in working days as set out in [SKILL.md](SKILL.md).

## Terms

- **K**: client kickoff date. Week 1 is the Mon-to-Fri week that holds K. Mon(n), Tue(n), Wed(n), Thu(n), Fri(n) are that day of week n.
- **N**: build length in weeks, from client kickoff to production go-live.
- **Q**: QA weeks after code complete. **U**: UAT weeks.

  | N | Q | U |
  | --- | --- | --- |
  | up to 12 | 1 | 1 |
  | 13 to 20 | 2 | 2 |
  | over 20 | 2 | 2, and tell the user to consider phases |

- **O**: QA overlap, the weeks QA runs alongside the last of the build. Default 1. QA tests features as they land; it does not wait for code complete. Set O = 0 only if the user asks.
- **P**: internal POC review week = round(N / 3), at least 3.
- **Code complete**: the day every feature is built. The [INT] Internal demo marks it: the team demos the whole build to itself.
- **Client hosted**: the client hosts the app, or we deploy into their cloud or systems. Their IT team then builds the infrastructure, and slow IT is the usual cause of a late go-live.

A SOW or effort estimate that states N, Q, U, or a QA length wins over these defaults.

## Two deployment packages

A client-hosted build sends the client's IT team two packages, so infrastructure work starts early instead of at the end:

- **Infrastructure instructions** (early, right after architecture confirmation): the bones. Terraform for the resource groups, networking, identity, registry, database, and an empty Key Vault, plus a list of what is still open. No app code. The azure-infra-setup skill holds the conventions.
- **Client deployment instructions** (late, with the client demo): the full package. Additions to the Terraform, secrets and app config to load, images, and deploy steps.

## Milestone dates

Set 1 to 11 forward from the SOW and kickoff. Set 12 to 21 backward from go-live, in the order shown.

| # | Milestone | Date |
| --- | --- | --- |
| 1 | [EXT] SOW signed and deposit received | given |
| 2 | [INT] Internal kickoff | SOW signed + 2 working days |
| 3 | [INT] Internal architecture review | K - 3 working days |
| 4 | [EXT] Client project kickoff | K (default: SOW signed + 10 working days) |
| 5 | [EXT] Client dependencies due | Fri(2) |
| 6 | [EXT] Use cases and wireframes sign-off | Fri(2) |
| 7 | [EXT] Architecture confirmation | Fri(2) |
| 8 | [INT] Infrastructure instructions review | Tue(3) |
| 9 | [EXT] Infrastructure instructions delivered | Fri(3) |
| 10 | [INT] Internal POC review | Fri(P) |
| 11 | [EXT] External POC review and confirmation | Fri(P + 2); week P + 1 is buffer |
| 21 | [EXT] Production go-live | Thu(N) |
| 20 | [EXT] UAT sign-off | go-live - 1 working day |
| 19 | [EXT] UAT starts | UAT sign-off - (5U - 1) working days |
| 17 | [EXT] Client demo | UAT starts - 1 working day |
| 18 | [EXT] Client deployment instructions delivered | same day as client demo |
| 15 | [INT] QA complete | client demo - 3 working days |
| 16 | [INT] Deployment dry run | same day as QA complete |
| 13 | [INT] Internal demo (code complete) | QA complete - 5Q working days |
| 14 | [INT] QA starts | internal demo - 5O working days |
| 12 | [EXT] Client infrastructure ready | same day as QA starts |
| 22 | [EXT] Project completion | Wed(N + 1) |
| 23 | [INT] Internal retro | Fri(N + 1) |
| 24 | [EXT] Hypercare ends | completion + hypercare length (default 30 calendar days), moved to a working day |

QA starts **before** the internal demo on purpose. QA's full span is Q + O weeks. Client infrastructure is ready by QA start so the deployment dry run can target it.

Self-check with O = 1. N = 12: infrastructure instructions week 3, POC reviews weeks 4 and 6, QA starts and client infrastructure ready week 8, internal demo week 9, QA complete week 10, client demo week 11, go-live week 12, completion week 13. N = 16: infrastructure instructions week 3, POC reviews weeks 5 and 7, QA starts and client infrastructure ready week 10, internal demo week 11, QA complete week 13, client demo week 14, go-live week 16. If yours differ, recheck the arithmetic.

## SOW dates win

When the SOW fixes a date for an [EXT] milestone, use it. Then set the [INT] check in front of it: the internal POC review sits 1 week before the external one, and every other [INT] check sits at least 3 working days before the [EXT] milestone it guards. Recompute what depends on it.

## Clash checks

Run these on every plan and re-plan. If one fails, show the clash and offer options (longer build, shorter POC buffer, shorter QA or UAT, less QA overlap, moving an SOW date). Never fix a clash without the user's choice.

- QA starts after the external POC review.
- Internal demo is at least 1 week after the external POC review.
- Internal POC review is after client dependencies due.
- Every [INT] check is at least 3 working days before its [EXT] milestone (1 week for the POC pair).
- Client hosted: the client's IT team gets at least 4 weeks between infrastructure instructions delivered and client infrastructure ready. If the SOW or the client says their IT needs longer, use that.
- N is 10 or more. Under 10 weeks the gaps leave no build time.
- A span crosses Christmas to New Year: ask whether the team is off, and push dates past the break if so.

## Fit the set to the SOW

- Always keep 1, 4, 5, 6, 11, 17, 20, 21, 22, and every [INT] milestone except 8.
- Keep 7, 8, 9, 12, and 18 only if the build is client hosted.
- Keep 19 only if the SOW has a formal UAT window. Without one, keep UAT sign-off; the client tests between client demo and sign-off.
- Keep 24 only if the SOW includes hypercare.
- Each extra gate the SOW names becomes `[EXT] <gate name>`, with `[INT] <gate name> check` 3 working days before it.
- Each payment gate becomes `Billing - <gate name>`, dated the same day as the [EXT] milestone it pays on. Leave the invoice number off; the team adds `INV #xxxxx` when it invoices.

## Re-plan after a slip

1. Take the slip as working days between the missed milestone's current target date and its new date (the date it was hit, or the user's best estimate). Measure from the current target, not `Planned`: earlier re-plans already moved later dates for earlier slips.
2. Shift every later milestone that depends on it by the slip. Keep every gap above; the POC buffer week (P + 1) may absorb up to 5 working days of a POC slip, and only if the user agrees.
3. Leave hit milestones alone. Re-run the clash checks.
