---
name: custom-build-plan
description: Turn a signed SOW into a dated Linear project from the Custom Build template, then track its milestones against the plan. Use when setting up a custom build in Linear from a SOW, checking whether a custom build is on track or late, or re-planning dates after a missed milestone.
---

# Custom build plan

A custom build runs on one Linear project made from the **Custom Build** project template. The template holds the milestones listed in [SCHEDULE.md](SCHEDULE.md): [EXT] ones the client sees and [INT] ones they never see. This skill does two jobs on that project:

- **Plan**: read the SOW, date every milestone, fit the set to the SOW, and create the project. Follow [PLAN.md](PLAN.md).
- **Track**: compare each milestone with today, mark what was hit, flag what slipped, and say where go-live lands now. Follow [TRACK.md](TRACK.md). Run it weekly, by hand or on a schedule.

Both use the date rules in [SCHEDULE.md](SCHEDULE.md). The plan is the baseline; tracking measures against it, so a late milestone shows up the day it slips, not at go-live.

## Rules for both jobs

- Every Linear write (create the project, set a date, mark a milestone hit, post a status update) waits for the user's yes, unless the run's prompt says to write without asking.
- Never contact the client. When [EXT] dates move, tell the user the delivery team must send the new dates in writing.
- [INT] milestone names, dates, and notes stay out of anything written for the client.
- Dates are working days (Mon to Fri) in America/Toronto. Skip Canadian statutory holidays; a date that lands on one moves to the next working day.
- If the Linear MCP fails or can't resolve the project or template, stop and report it. Never write a guessed plan.

## Mode choice

| The user says | Mode |
| --- | --- |
| "set up the project for <client>", "plan this SOW in Linear", "create the custom build project" | Plan |
| "are we on track", "check milestones", "status of <project>", a scheduled run | Track |
| "the client is late", "move the dates", "re-plan" | Track, then its re-plan step |
| The project already exists and has dated milestones | Track, even if the user said "plan" |
