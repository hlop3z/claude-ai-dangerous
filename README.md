# AI Agent Toolkit

A small set of rules, the **canon**, that makes AI coding agents work the same way in every
project. It connects two existing tools instead of replacing them:

- [OpenSpec](https://github.com/Fission-AI/OpenSpec) keeps the specs, designs, and task lists.
- [Superpowers](https://github.com/obra/superpowers) supplies the working methods:
  brainstorming, testing, debugging, and review.

The two overlap, so the canon says which one owns each stage. It is plain Markdown and YAML, and
works with Claude Code, Codex, OpenCode, and other agents that read `AGENTS.md`.

## Install

1. Install [OpenSpec](https://github.com/Fission-AI/OpenSpec) 2 or later (needs Node 22.20+):

   ```sh
   npm install -g @fission-ai/openspec@latest
   ```

2. Install [Superpowers](https://github.com/obra/superpowers#installation) in each agent you use.

3. In your project, add the canon and then set up OpenSpec:

   ```sh
   curl -sSL https://raw.githubusercontent.com/hlop3z/claude-ai-dangerous/main/install.sh | sh
   openspec init --scope project --tools claude,codex,opencode
   ```

   Without `--scope project`, OpenSpec installs its skills in your home folder, for every project.

4. Fill in `.canon/checks.md` with your project's test and build commands.

From a local checkout, run `sh /path/to/this-repo/install.sh` inside your project instead.

## Update

Commit your work, then:

```sh
curl -sSL https://raw.githubusercontent.com/hlop3z/claude-ai-dangerous/main/install.sh | sh -s -- --update
git diff
```

## What gets installed

| File                   | Purpose                                     | On update                       |
| ---------------------- | ------------------------------------------- | ------------------------------- |
| `.canon/README.md`     | Precedence, and who owns each stage         | replaced                        |
| `.canon/rules/`        | The numbered rules                          | replaced; your own rules stay   |
| `.canon/workflows/`    | Procedures, such as build or adopt          | replaced; your own files stay   |
| `.canon/guidelines.md` | Reference the rules cite                    | replaced                        |
| `AGENTS.md`            | Entry point, with an index of the rules     | only the marked block           |
| `CLAUDE.md`            | Points Claude Code to `AGENTS.md`           | kept                            |
| `.canon/checks.md`     | Your validation commands                    | kept                            |
| `openspec/config.yaml` | Condensed canon that OpenSpec injects       | kept                            |

Start with [`.canon/README.md`](.canon/README.md) to see how the pieces fit together.
