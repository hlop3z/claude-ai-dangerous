# The Canon

The rules this project lives by, and the bridge between the tools that help build it. It is
plain Markdown, owned here, and independent of any AI tool.

## Precedence

1. The user's direct request.
2. **`.canon/`**.
3. OpenSpec and Superpowers instructions.

When a tool's instructions conflict with the canon, the canon wins. Say so out loud rather than
silently following the tool.

## Who owns each stage

OpenSpec owns **what gets written down**. Superpowers owns **how the work is done**. The canon
decides where they overlap. Every change has one spec, one task list, and one folder:
`openspec/changes/<name>/`.

| Stage            | Use                                                     | Result goes to                                      |
| ---------------- | ------------------------------------------------------- | --------------------------------------------------- |
| Explore          | Superpowers `brainstorming`                             | the change's `proposal.md` and `design.md`          |
| Plan             | OpenSpec propose                                        | `proposal.md`, `specs/`, `design.md`, `tasks.md`    |
| Build or adopt   | [`workflows/decide.md`](workflows/decide.md)            | `## Decisions` in the change's `design.md`          |
| Implement        | OpenSpec apply, with Superpowers `test-driven-development` and `systematic-debugging` | code, and ticked boxes in `tasks.md` |
| Review           | Superpowers `requesting-code-review`                    | fixes in the same change                            |
| Prove it works   | Superpowers `verification-before-completion`            | the commands in [`checks.md`](checks.md)            |
| Close            | OpenSpec sync and archive, then merge (Rules 3 to 5)    | `openspec/specs/` and `openspec/changes/archive/`   |

### Where this overrides Superpowers

- **Design document:** `brainstorming` does not write to `docs/superpowers/specs/`. Its design
  becomes the change's `proposal.md` and `design.md`, and the user approves it there.
- **Plan:** after the design is approved, the next step is OpenSpec propose, **not**
  `writing-plans`. `tasks.md` is the plan. Don't create `docs/superpowers/plans/`.
- **Execution:** if the user picks `executing-plans` or `subagent-driven-development`, the plan
  they execute is `tasks.md`, and progress is ticked there.
- **Closing:** archive on the change's branch before merging (Rule 3), so
  `finishing-a-development-branch` runs last.

### When to skip the pipeline

A typo, a small obvious fix, or a question needs no OpenSpec change. Make the fix, run the
checks, and report. Use the pipeline when behavior, a contract, or the architecture changes.

### When a tool is missing

The canon still applies. Without Superpowers, follow the rules directly. Without OpenSpec, write
the same files by hand in the same folder. Say which tool was missing.

## Where findings go

Each durable finding gets one home. Everything else is discarded, not accumulated.

| Finding                              | Home                                                       |
| ------------------------------------ | ---------------------------------------------------------- |
| Required behavior                    | `openspec/specs/`                                          |
| A decision and its reason            | the change's `design.md`, or `DECISIONS.md` outside a change |
| The shape of the system              | a diagram in `docs/architecture/` (Rule 1)                 |
| A rule about how we work             | `.canon/rules/`                                            |
| A validation command                 | `.canon/checks.md`                                         |
| Notes for work in progress           | `openspec/changes/<name>/`                                 |
| Something the code already says      | nowhere; leave it in the code                              |

## What's here

- **`rules/`**: numbered rules. Each says when it applies and what to do. The index is in
  `AGENTS.md`, which loads every session.
- **`workflows/`**: step-by-step procedures any agent can follow.
- **`guidelines.md`**: the reference the rules cite.
- **`checks.md`**: this project's validation commands.

`openspec/config.yaml` is a condensed copy of the canon that OpenSpec injects into its
instructions. If the two disagree, fix the config.

## Changing the canon

A rule earns its place by changing behavior; delete one that never applies. Rules are cited by
number, so add new ones at the end and never renumber.
