# Plan: SOW to a dated Linear project

Builds the baseline. The output is one Linear project from the **Custom Build** template with every kept milestone dated, an owner, and a "done when" line.

```
- [ ] 1. Read the SOW and gather inputs
- [ ] 2. Date the milestones (SCHEDULE.md)
- [ ] 3. Show the plan; get a yes
- [ ] 4. Build it in Linear
- [ ] 5. Report
```

## 1. Read the SOW and gather inputs

Take the SOW as a file, URL, or Notion page. If the user only names a client, search Notion for "<client> SOW" and "<client> effort estimate". Pull the inputs below, then ask for the gaps in one short set of questions (AskUserQuestion where available).

| Input | Default |
| --- | --- |
| Client and project name | none: ask. Linear name is `[Client] Project name` |
| SOW signed date | none: ask |
| Client kickoff date (K) | SOW signed + 10 working days |
| Build length N | from the SOW or effort estimate; else ask |
| QA and UAT length, QA overlap | the SCHEDULE.md defaults, unless the SOW or estimate says otherwise |
| Two owning engineers, and the lead | ask |
| Linear team | the one the user names; else the team of the most recent custom build project (list_projects) |
| Client hosts the app, or we deploy into their cloud? | ask |
| Formal UAT window with named client testers? | yes |
| Hypercare, and length | yes, 30 calendar days |
| Dates the SOW fixes | none |
| Payment gates, and the milestone each pays on | none |
| Extra gates the SOW names | none |

Done when every input has a value from the SOW, the estimate, the user, or a stated default.

## 2. Date the milestones

Apply [SCHEDULE.md](SCHEDULE.md): dates, SOW overrides, clash checks, then the fit-to-SOW rules. Give each kept milestone:

- **Owner**: the lead engineer for [INT] milestones, build work, and both deployment packages; the client for client dependencies, sign-offs, and UAT; the client's IT team for client infrastructure ready; the delivery lead for kickoff, demos, and completion.
- **Done when**: one or two checkable lines (for example "QA complete: every P1 and P2 bug closed; regression pass green on staging").

Done when every kept milestone has a date, owner, and done-when line, and every clash check passes or sits in a list for the user.

## 3. Show the plan; get a yes

Show one table: milestone, date, week number, owner, kept or removed. Under it, list the inputs you assumed and any clash. Wait for the user's OK. Change what they ask and show the table again.

## 4. Build it in Linear

1. Check the project doesn't exist: list_projects with the client name. If it does, ask whether to switch to Track instead.
2. Create it with save_project: `name`, `template` = "Custom Build", `addTeams`, `lead` = lead engineer, `startDate` = internal kickoff, `targetDate` = project completion. Leave `description` out so the template's setup note stays. Copy the customer label from a recent custom build project (get_project) so it groups with the rest.
3. list_milestones on the new project. Create every kept milestone from SCHEDULE.md that the template lacks, with save_milestone and the exact name from the table.
4. For each kept milestone, save_milestone with its `id`, `targetDate`, and a description of this shape:

   ```
   Owner: <name or "Client">
   Done when: <lines>
   Planned: <YYYY-MM-DD>
   ```

   `Planned` is the baseline. Track mode reads it to measure slip, so it never changes after this step.
5. Create extra SOW gates and billing milestones the same way.
6. The connector can't delete milestones or add members. Set `targetDate` to null on each removed milestone, then tell the user which ones to delete in Linear and to add the second engineer as a member.

Done when list_milestones shows every kept milestone with its date and a `Planned:` line.

## 5. Report

Give the project link, go-live and completion dates, the open manual steps, and a line suggesting a weekly Track run (for example with the schedule skill). Skip the full table; the user saw it in step 3.
