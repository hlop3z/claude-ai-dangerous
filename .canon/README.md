# The Canon

The rules this project lives by. It is plain Markdown, owned here, and complete on its own.
Optional tools plug in through [`integrations/`](integrations/), and the canon never depends on
them.

## Precedence

1. The user's direct request.
2. **The canon**: the rules, workflows, and stages here.
3. The files in `integrations/`.
4. A tool's or skill's own instructions.

When a lower level conflicts with a higher one, the higher one wins. Say so out loud rather than
silently following the tool.

## Stages

Each stage is defined by what it must produce. How to produce it is up to you, unless an
integration names a command or skill for that stage.

| Stage     | Must produce                                                                    |
| --------- | ------------------------------------------------------------------------------- |
| Explore   | a design the user agreed to, in `proposal.md` (why, scope) and `design.md` (how) |
| Plan      | one task list in `tasks.md`, and the required behavior in `specs/`              |
| Decide    | build-or-adopt decisions in `design.md`, using [`workflows/decide.md`](workflows/decide.md) |
| Implement | tested code, with each task ticked as it passes                                 |
| Review    | findings, fixed in the same change                                              |
| Verify    | results of the commands in [`checks.md`](checks.md) (Rule 6)                    |
| Close     | lasting behavior recorded, the change archived, then merged (Rules 3 to 5)      |

Every change has one design and one task list, in one folder.

### When to skip stages

A typo, a small obvious fix, or a question needs no change folder. Make the fix, run the checks,
and report. Use every stage when behavior, a contract, or the architecture changes.

## Where records go

| Record                               | Default location                                             |
| ------------------------------------ | ------------------------------------------------------------ |
| The change folder                    | `docs/changes/<name>/`                                       |
| Closed changes                       | `docs/changes/archive/`                                      |
| Lasting required behavior            | `docs/specs/`                                                |
| A decision and its reason            | the change's `design.md`, or `DECISIONS.md` outside a change |
| The shape of the system              | a diagram in `docs/architecture/` (Rule 1)                   |
| A rule about how we work             | `.canon/rules/`                                              |
| A validation command                 | `.canon/checks.md`                                           |
| Something the code already says      | nowhere; leave it in the code                                |

Each durable finding gets one home. Everything else is discarded, not accumulated.

## Integrations

Read every file in `integrations/` before starting a change. If there are none, the canon is all
you need. Each file describes one tool, in four parts:

- **Role**: `records` decides where things are written; `methods` decides how work is done.
- **Stages**: the command or skill to use at each stage.
- **Locations**: the default locations it replaces. Only a `records` integration may do this.
- **Overrides**: the tool's own behavior to ignore so the canon holds.

To combine them:

- At most one `records` integration is active. It owns the change folder and the task list. If
  you find two, stop and ask the user which one to keep.
- A `methods` integration writes its results to the locations in effect. It never creates a
  second design or task list.
- If an integration is here but its tool is not available, follow the canon directly, keep the
  same locations, and say which tool was missing.

An integration never mentions another one. What they share belongs here.

## What's here

- **`rules/`**: numbered rules. Each says when it applies and what to do. The index is in
  `AGENTS.md`, which loads every session.
- **`workflows/`**: step-by-step procedures any agent can follow.
- **`integrations/`**: one file for each optional tool this project uses.
- **`guidelines.md`**: the reference the rules cite.
- **`checks.md`**: this project's validation commands.

## Changing the canon

A rule earns its place by changing behavior; delete one that never applies. Rules are cited by
number, so add new ones at the end and never renumber.
