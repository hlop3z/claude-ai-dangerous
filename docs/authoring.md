# Changing the canon

For people who maintain this toolkit or add to the canon in their own project. Agents don't need
it for ordinary work, so it is not installed.

## Rules

- A rule earns its place by changing behavior. Delete one that never applies.
- A rule needed in most changes goes in `AGENTS.md`, in a line or two. Any other gets a file in
  `.canon/rules/` with a trigger, and a row in the `AGENTS.md` table.
- Rules are cited by number. Add new ones at the end, and never renumber or reuse a number. Gaps are
  retired rules. Rules 6, 7, and 8 are in `AGENTS.md`.
- When a file is dropped or moved, add it to `RETIRED` in `install.sh`.
- After editing files in `.canon/`, format them with `sh .canon/scripts/format-markdown.sh --canon`.

## Integrations

One file for each tool, in `.canon/integrations/`, with four parts:

- **Role**: `records` decides where things are written; `methods` decides how work is done.
- **Stages**: the command or skill to use at each stage of a large change.
- **Locations**: the default locations it replaces. Only a `records` integration may do this.
- **Overrides**: the tool's own behavior to ignore so the canon holds.

The canon never names or depends on a tool, and an integration never mentions another one. What
they share belongs in `.canon/README.md`. `scripts/check-core.sh` enforces this for every file in
`.canon/integrations/`, by its name. If the tool has commands or skills with other names, add them to
`words_of` there.
