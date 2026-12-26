# AI Agent Toolkit

A small set of rules, the **canon**, that makes AI coding agents work the same way in every
project. It is plain Markdown, works on its own, and suits Claude Code, Codex, OpenCode, and other
agents that read `AGENTS.md`.

The canon says what each stage of a change must produce. Optional integrations connect the tools
that help you do it, and each has one job:

| Integration                                        | Its job                                                 |
| -------------------------------------------------- | ------------------------------------------------------- |
| [OpenSpec](https://github.com/Fission-AI/OpenSpec) | where specs, designs, and task lists are recorded       |
| [Superpowers](https://github.com/obra/superpowers) | how work is done: brainstorming, testing, debugging, review |

Use neither, one, or both. With both, there is still one design and one task list per change.

```mermaid
flowchart TD
    Agent[AI agent] --> Entry[AGENTS.md]
    Entry --> Core["Canon: rules, stages, record locations"]
    Entry --> O["OpenSpec integration: records"]
    Entry --> S["Superpowers integration: methods"]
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

Then fill in `.canon/checks.md` with your project's test and build commands. From a local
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

The update never deletes files. It lists retired rules that you can delete yourself.

To remove an integration, delete its file from `.canon/integrations/`.

## What gets installed

| File                   | Purpose                                     | On update                     |
| ---------------------- | ------------------------------------------- | ----------------------------- |
| `.canon/README.md`     | Precedence, stages, and where records go    | replaced                      |
| `.canon/rules/`        | The numbered rules                          | replaced; your own rules stay |
| `.canon/workflows/`    | Procedures, such as build or adopt          | replaced; your own files stay |
| `.canon/integrations/` | The integrations you asked for              | replaced; your own files stay |
| `AGENTS.md`            | Entry point, with an index of the rules     | only the marked block         |
| `CLAUDE.md`            | Points Claude Code to `AGENTS.md`           | kept                          |
| `.canon/checks.md`     | Your validation commands                    | kept                          |
| `openspec/config.yaml` | Points OpenSpec to the canon; only with it  | kept                          |
