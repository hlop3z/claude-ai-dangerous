# Design: separate tool integrations from the canon

Status: approved

## Goals

- The canon is complete with no optional tool installed.
- With both tools installed, each has one job and they never produce duplicate documents.
- Adding or removing a tool touches that tool's files only.

**This fails if** an agent has to work out for itself which tool wins, or if the core gets tool
names again.

## Approaches considered

| Approach | Trade-off |
| --- | --- |
| **Core plus integration files (chosen)** | Clear split with little upkeep. Costs one extra file to read per tool. |
| Separate packages | Strictest split, but versioning and releases for two short files. |
| Customize the tools | Tightest fit, but upstream updates could break it. |

## Structure

```mermaid
flowchart TD
    A[AGENTS.md: entry point] --> C[Canon core: rules, stages, outputs]
    A --> I[".canon/integrations/"]
    O[openspec.md: where work is recorded] --> C
    S[superpowers.md: how work is done] --> C
    I --- O
    I --- S
```

Integrations depend on the core. The core never names an integration, and integrations never name
each other.

## The core

`.canon/README.md` defines the stages by output:

| Stage | Must produce |
| --- | --- |
| Explore | an agreed design |
| Plan | one task list, plus the required behavior |
| Decide | build-or-adopt decisions, recorded in the design |
| Implement | tested code, with tasks ticked as they pass |
| Review | findings, fixed in the same change |
| Verify | results of the commands in `.canon/checks.md` |
| Close | lasting behavior recorded, the change archived, then merged |

It also defines default locations, so it works alone:

| Record | Default location |
| --- | --- |
| Change folder | `docs/changes/<name>/`, holding `proposal.md`, `design.md`, `tasks.md` |
| Lasting behavior | `docs/specs/` |
| Closed changes | `docs/changes/archive/` |

## The integration contract

Every integration file has the same four parts:

1. **Role:** `records` (where things are written) or `methods` (how work is done).
2. **Stages:** which command or skill to use at each stage.
3. **Locations:** any default locations it replaces. Only a `records` integration may do this.
4. **Overrides:** the tool's own behavior that must be ignored to follow the canon.

Rules for combining them, stated once in the core:

- Precedence is: the user's request, the canon, the integration files, then the tools' own
  instructions.
- At most one `records` integration is active. It owns the change folder and the task list.
- A `methods` integration does the work and writes its results to the current locations.
- If an integration is installed but its tool is missing, follow the core and say so.

| | `openspec.md` | `superpowers.md` |
| --- | --- | --- |
| Role | records | methods |
| Stages | Plan: propose. Implement: apply. Close: sync, then archive. | Explore: `brainstorming`. Implement: `test-driven-development`, `systematic-debugging`. Review: `requesting-code-review`. Verify: `verification-before-completion`. |
| Locations | `openspec/changes/`, `openspec/specs/`, `openspec/changes/archive/` | none |
| Overrides | none | Never write to `docs/superpowers/`. `writing-plans` runs only when no `records` integration is active, and writes to the change's `tasks.md`. |

## Resulting combinations

| Installed | Design and tasks live in | Plan written by |
| --- | --- | --- |
| Neither | `docs/changes/<name>/` | the agent, following the core |
| OpenSpec | `openspec/changes/<name>/` | OpenSpec propose |
| Superpowers | `docs/changes/<name>/` | `writing-plans` |
| Both | `openspec/changes/<name>/` | OpenSpec propose |

## File changes

- `.canon/README.md`: stages, default locations, and combining rules. Tool details move out.
- `.canon/integrations/openspec.md` and `superpowers.md`: new.
- `AGENTS.md`: neutral stages, plus "read every file in `.canon/integrations/`".
- `.canon/workflows/decide.md`, `.canon/rules/03-commits.md`, `.canon/guidelines.md`: replace tool
  names and paths with the core's terms. Rule 10 stays as is, because `design.md` is now a core
  file name.
- `.canon/checks.md`: the OpenSpec validation command moves to `openspec.md`.
- `openspec/config.yaml`: belongs to the OpenSpec integration. Remove its Superpowers references
  and point to the canon's stages instead.
- `README.md`: the canon first, then the optional integrations.

## Installer

- `install.sh` installs the core only.
- `--with openspec,superpowers` adds integrations. An unknown name is an error, raised before
  anything is written.
- `openspec/config.yaml` is added only with `openspec`, and is never overwritten.
- `--update` refreshes the core and the integrations already installed. If it finds an
  `openspec/` folder without the integration, it prints the command to add it.

## Checks

Both are for this repository and are not installed into projects:

- `scripts/check-core.sh`: fails if the core or `AGENTS.md` names either tool, or if one
  integration names the other.
- `scripts/test-install.sh`: tests all four combinations, an update with real changes, an unknown
  integration name, and that project-owned files are kept.

Both get listed in `.canon/checks.md`. Because the installer currently copies that file as the
starting template for new projects, the blank template moves to `templates/checks.md`.

## Decisions

None. This adds no dependency; everything is Markdown, YAML, and POSIX shell.

## Calls made while writing

- Both tools are optional.
- Installing without `--with` gives the core only. Today every install includes OpenSpec's config.
- The default locations are under `docs/`.
- This repository uses both integrations itself.
