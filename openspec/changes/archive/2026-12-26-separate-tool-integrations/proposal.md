# Separate tool integrations from the canon

## Why

The canon is meant to stand on its own, but its process is written in terms of two specific
tools. Remove either tool and the stages no longer make sense. The two tools are also described
in terms of each other, so changing one means editing text about both.

## What changes

- The canon describes stages and what each must produce, without naming any optional tool.
- Each optional tool is described in its own integration, separate from the canon and from other
  integrations.
- A project chooses which integrations to install: none, one, or both.
- When two tools could do the same stage, one stated rule decides, so there is never a second
  design or a second task list.
- An automated check fails if a tool name gets back into the core.

## Out of scope

- New rules, agents, or skills.
- Porting the old commands and scripts from `__OLD__`.
- Changing or forking either tool.
