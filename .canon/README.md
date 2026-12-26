# Large changes

How to run a large change. [`AGENTS.md`](../AGENTS.md) says which changes are large, and holds the
rules for every change.

First read every file in `integrations/`, if there are any. Each connects one optional tool: the
command or skill to use at each stage, and any locations it replaces.

## Stages

How to produce each result is up to you, unless an integration names a command or skill for it.

| Stage     | Must produce                                                                                  |
| --------- | --------------------------------------------------------------------------------------------- |
| Explore   | a design the user agreed to, in `proposal.md` (why, scope) and `design.md` (how)              |
| Plan      | one task list in `tasks.md`, and the required behavior in `specs/`                            |
| Decide    | when it applies, decisions in `design.md`, using [`workflows/decide.md`](workflows/decide.md) |
| Implement | tested code, test first, with each task ticked as it passes                                   |
| Review    | findings, fixed in the same change                                                            |
| Verify    | results of [`checks.md`](checks.md) (Rule 6)                                                  |
| Close     | lasting behavior recorded, the change archived and committed; merged when asked (Rule 3)      |

Every change has one design and one task list, in one folder.

## Where records go

| Record                          | Default location                                                   |
| ------------------------------- | ------------------------------------------------------------------ |
| The change folder               | `docs/changes/<name>/`                                             |
| Closed changes                  | `docs/changes/archive/`                                            |
| Lasting required behavior       | `docs/specs/`                                                      |
| A decision and its reason       | the change's `design.md`, or `docs/DECISIONS.md` outside a change  |
| The shape of the system         | a Mermaid diagram in `docs/architecture/`, showing it as it is now |
| Something the code already says | nowhere; leave it in the code                                      |

## Integrations

- At most one integration with the `records` role is active. It owns the change folder and the
  task list. If you find two, stop and ask the user which one to keep.
- One with the `methods` role writes to the locations in effect. It never creates a second design
  or task list.
- If an integration's tool is not available, follow the stages directly, keep the same locations,
  and say which tool was missing.
