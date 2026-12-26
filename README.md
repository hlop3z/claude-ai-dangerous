# AI Agent Toolkit

A small set of rules, the **canon**, that makes AI coding agents work the same way in every
project. It is plain Markdown, works on its own, and suits Claude Code, Codex, OpenCode, and other
agents that read `AGENTS.md`.

The process matches the size of the change. Small fixes and normal features need no documents;
large changes go through stages, each with a result to produce. Optional integrations connect the tools
that help with large changes, and each has one job:

| Integration                                        | Its job                                                     |
| -------------------------------------------------- | ----------------------------------------------------------- |
| [OpenSpec](https://github.com/Fission-AI/OpenSpec) | where specs, designs, and task lists are recorded           |
| [Superpowers](https://github.com/obra/superpowers) | how work is done: brainstorming, testing, debugging, review |

Use neither, one, or both. With both, there is still one design and one task list per large change.

```mermaid
flowchart TD
    Agent[AI agent] --> Entry[AGENTS.md]
    Entry --> Core["Canon: rules, and stages for large changes"]
    Core --> O["OpenSpec integration: records"]
    Core --> S["Superpowers integration: methods"]
    O -->|replaces default locations| Core
    S -->|writes to the locations in effect| Core
```

## Install

In your project, install the canon alone:

```sh
curl -sSL https://raw.githubusercontent.com/hlop3z/claude-ai-dangerous/main/install.sh | sh
```

Or with integrations:

```sh
curl -sSL https://raw.githubusercontent.com/hlop3z/claude-ai-dangerous/main/install.sh | sh -s -- --with openspec,superpowers
```

Then fill in `.canon/checks.md` with the one command that runs all your project's checks. From a local
checkout, run `sh /path/to/this-repo/install.sh` inside your project instead.

The integrations are instructions only. Install the tools themselves too:

- **OpenSpec** 2 or later (needs Node 22.20+). Without `--scope project`, it installs its skills
  in your home folder, for every project.

  ```sh
  npm install -g @fission-ai/openspec@latest
  openspec init --scope project --tools claude,codex,opencode
  ```

- **Superpowers**, in [each agent you use](https://github.com/obra/superpowers#installation).

## Update

Commit your work, then:

```sh
curl -sSL https://raw.githubusercontent.com/hlop3z/claude-ai-dangerous/main/install.sh | sh -s -- --update
git diff
```

This refreshes the canon and the integrations you already have. If your project was set up
before integrations existed, add `--with openspec,superpowers` once to keep using those tools.

The update lists rules the toolkit has retired. Agents keep following them while they are there, so
delete the ones you don't use. To delete them all, use `--update --prune`. It keeps any file that git
couldn't restore.

`.canon/VERSION` holds the toolkit commit and date your project has. Compare it with the
[latest commits](https://github.com/hlop3z/claude-ai-dangerous/commits/main) to see if you are behind.

To remove an integration, delete its file from `.canon/integrations/`.

## Hand off work

To stop partway and continue in another session or agent, ask for a handoff, or type `/ai:handoff` in
Claude Code. The agent writes `docs/HANDOFF.md`, which git ignores, and the next session starts from it.

## What gets installed

| File                             | Purpose                                        | On update                     |
| -------------------------------- | ---------------------------------------------- | ----------------------------- |
| `.canon/README.md`               | Stages and record locations, for large changes | replaced                      |
| `.canon/rules/`                  | Rules that apply only sometimes                | replaced; your own rules stay |
| `.canon/workflows/`              | Procedures, such as handoff, or build or adopt | replaced; your own files stay |
| `.canon/scripts/`                | Markdown formatter (Prettier; needs Node.js)   | replaced; your own files stay |
| `.canon/integrations/`           | The integrations you asked for                 | replaced; your own files stay |
| `.canon/VERSION`                 | The toolkit commit you have                    | replaced                      |
| `.claude/commands/ai/handoff.md` | Claude Code's `/ai:handoff`                    | replaced                      |
| `AGENTS.md`                      | Sizing, the everyday rules, and an index       | only the marked block         |
| `CLAUDE.md`                      | Points Claude Code to `AGENTS.md`              | kept                          |
| `.canon/checks.md`               | Your validation command                        | kept                          |
| `openspec/config.yaml`           | Points OpenSpec to the canon; only with it     | kept                          |

To change the canon or add an integration, see [`docs/authoring.md`](docs/authoring.md).
