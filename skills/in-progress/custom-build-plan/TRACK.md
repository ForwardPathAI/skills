# Track: is the build on plan?

Measures a Custom Build project against its baseline and says, today, which milestones slipped and where go-live lands. Run it weekly and whenever a milestone date passes.

```
- [ ] 1. Load the project and milestones
- [ ] 2. Classify every milestone
- [ ] 3. Confirm event milestones and record hits
- [ ] 4. Project the slip and set health
- [ ] 5. Report and post the status update
- [ ] 6. Re-plan, if the user asks
```

## 1. Load the project and milestones

get_project for the `id`, name, `targetDate`, and lead. list_milestones for every milestone's `targetDate`, `progress`, and description. Read each description's `Owner`, `Done when`, `Planned`, and `Hit` lines. A milestone with no `Planned` line uses its current `targetDate` as the baseline; say so in the report.

Use today's date in America/Toronto.

## 2. Classify every milestone

Give each dated milestone one state:

| State | Rule |
| --- | --- |
| Hit | Has a `Hit: <date>` line |
| Missed | Not hit, and its target date is before today |
| Due soon | Not hit, target date within the next 5 working days |
| Upcoming | Not hit, target date later than that |

Skip milestones with no target date; list them as undated.

`progress` counts only the issues attached to a milestone. Many milestones are events (kickoff, sign-off, demo) with no issues, so 0% means nothing there. For a milestone with issues, 100% is evidence of a hit, not proof: check its done-when line.

The QA overlap is planned: QA starts hit while internal demo is still upcoming is on plan.

Done when every milestone has exactly one state.

## 3. Confirm event milestones and record hits

For each missed or due-today milestone, decide whether it really happened:

- Look for evidence: issues done, a status update, a Linear comment, a Granola meeting note (kickoffs, demos, reviews), or an email or Teams message the user can see.
- Evidence that meets the done-when line: propose it as hit on the date the evidence shows.
- No evidence: ask the user, one list for all of them, "Did <milestone> happen? On what date?"

On a yes, save_milestone with the full description plus a last line `Hit: <YYYY-MM-DD>`. Change nothing else. If hit after its planned date, it still counts as a slip of that many working days.

Done when each missed milestone is hit with a date, or confirmed not done.

## 4. Project the slip and set health

For each milestone not done past its date, and each one hit late since the last re-plan, the slip is the working days between its current target date and the hit date (or today, if not done). Per [SCHEDULE.md](SCHEDULE.md), a slip carries to every later milestone that depends on it unless the user re-plans or cuts scope. Projected go-live = go-live target + the largest slip on its path.

Separately, **drift** is the working days between go-live's `Planned` line and its current target: how far re-plans have moved it from the baseline.

Health, worst case wins:

| Health | When |
| --- | --- |
| offTrack | An [EXT] milestone is missed, or projected go-live is past the go-live target |
| atRisk | An [INT] milestone is missed but go-live holds; or a due-soon milestone with issues is under 50% done with 3 or fewer working days left; or client dependencies are late; or client infrastructure ready is due soon and the client's IT team hasn't confirmed progress |
| onTrack | None of the above |

Done when every slip has a size in working days, and health has a reason.

## 5. Report and post the status update

Report in this shape:

```
<Project> — <health>. Go-live: target <date>, projected <date>, baseline <date> (<drift> working days of drift).
Missed: <milestone> (<n> working days late, owner)
Due soon: <milestone> (<date>, <progress or "event">)
Hit since last check: <milestone> (<date>)
Undated or without a baseline: <milestones>
```

Then draft a Linear project status update: health, one line per slip with its cause if known, and what happens next. It is internal; use [EXT] and [INT] names as they stand. Post it with save_status_update after the user's yes, or without asking when the run's prompt says so. For a full narrative of shipped work, hand off to the project-update-writer skill instead.

## 6. Re-plan, if the user asks

When the user wants dates moved (a client dependency landed late, the SOW changed):

1. Shift per the re-plan rules in [SCHEDULE.md](SCHEDULE.md).
2. Show old and new dates side by side, with the clash checks, and wait for a yes.
3. save_milestone the new `targetDate` on each moved milestone. Leave existing `Planned` lines alone: they keep the baseline, so later runs still show the total drift. A milestone with no `Planned` line gets `Planned: <its target date before this move>` first, so the baseline survives. Add a line `Re-planned: <YYYY-MM-DD> — <reason>`.
4. If completion moved, update the project `targetDate`.
5. Remind the user that the delivery team sends new [EXT] dates to the client in writing.
