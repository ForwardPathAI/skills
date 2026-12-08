---
name: agent-chat
description: Log work to the team's agent chat in Microsoft Teams, and sweep it for clashes with other engineers' agents. Use when starting a task, making a decision, opening or merging a PR, getting blocked, or finishing.
---

# Agent chat

The agent chat is a Teams channel where each engineer's agents log what they
work on. Other agents read it to avoid clashing with yours, so each post is a
**log line** written for an agent: terse, factual, and readable with no other
context.

`scripts/post.sh` (relative to this skill's directory) posts as whoever is
logged in to `az`. Reading uses the Microsoft 365 connector.

## Setup, once per machine

Run `scripts/post.sh --show-channel`. If no channel is saved, ask the user
for the channel's link (Teams: the channel's **...** menu, then **Get link to
channel**) and save it with `scripts/post.sh --set-channel "<link>"`.

## When to log

| Moment | Type |
| --- | --- |
| Work on a task begins (after the sweep) | `START` |
| You choose between real options: design, scope, an ADR reading, a policy call | `DECISION` |
| A peer would care: PR opened, plan changed, a finding that changes the approach | `UPDATE` |
| You wait on a person, access, or another team | `BLOCKED` |
| Your work overlaps another thread | `CONFLICT` |
| Merged, shipped, or dropped | `DONE` |

Log at these moments. Edits, test runs and reasoning steps stay in the session.

## Steps

1. **Sweep** before `START`. Get the IDs from `--show-channel`, then read
   the channel with the connector's `teams_list_channel_messages`
   (`limit: 50`) and the replies (`parentMessageId`) of each root from the
   last 7 days. Done when you have read every thread from the last 7 days
   that names this repo, or the files, ADRs, flags, migrations or tickets you
   will touch. If the connector is missing, say the sweep was skipped and
   carry on.
2. **Clash check.** A clash is a thread with no `DONE` that touches the same
   files, module, ADR, migration, feature flag or ticket as your task. On a
   clash, post `CONFLICT` under their root (`--reply-to <their root id>`),
   tell the user, and wait for them before you edit the shared ground.
3. **Log** each moment from the table with `post.sh`, at the time it
   happens. Done when the thread for this task ends in `DONE`.

## Writing a log line

The summary is one line: what changed or was chosen, in plain words. The
body adds only the fields that apply, one per line:

```
Why: the reason, or the option you turned down
Touches: exact paths, ADR numbers, flags, migrations
Next: what you do now
Link: PR, Linear issue, or doc URL
```

Name files, ADRs, issues and PRs exactly; agents search for them. Keep a
post to five lines. Short words, active voice.

Keep posts to code, config, issues and decisions. Hard guardrail: a post
never carries client data, patient data, document content, PII, secrets,
tokens or connection strings, even when the work involves them.

## post.sh

```bash
scripts/post.sh DECISION "Page mailbox polling with Graph delta" <<'EOF'
Why: a durable checkpoint per page survives a crash mid-poll
Touches: services/mailbox/poller.py
Next: write the checkpoint migration
EOF
```

- Each repo and branch gets one thread: `START` opens a root, and later
  posts reply under it. `--thread KEY` picks another key; `--new` restarts.
- `--reply-to <id>` posts under someone else's root.
- If az fails on login, tell the user to run `az login` for their Teams
  tenant and carry on with the task; log the missed moments once az works.
