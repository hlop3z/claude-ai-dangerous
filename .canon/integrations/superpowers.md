# Superpowers

**Role:** methods. Superpowers decides how the work is done, not where it is written.

## Stages

| Stage     | Use                                                                                     |
| --------- | --------------------------------------------------------------------------------------- |
| Explore   | `brainstorming`                                                                         |
| Plan      | `writing-plans`, only when no `records` integration is active                           |
| Implement | `test-driven-development`, and `systematic-debugging` when something fails unexpectedly |
| Review    | `requesting-code-review`                                                                |
| Verify    | `verification-before-completion`                                                        |
| Close     | `finishing-a-development-branch`, after the change is archived                          |

## Locations

None. Use the ones in effect.

## Overrides

- **Never create `docs/superpowers/`.** The design from `brainstorming` goes in the change's
  `proposal.md` and `design.md`, and the user approves it there.
- **After the design is approved**, go to the Plan stage. If a `records` integration is active,
  use its Plan command, even though `brainstorming` says to run `writing-plans` next.
- **When `writing-plans` does run**, its plan is the change's `tasks.md`.
- **`executing-plans` and `subagent-driven-development`** execute `tasks.md` and tick progress
  there.
