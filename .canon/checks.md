# Validation commands

For Rule 6. Run this exact command from the root of the repository:

```sh
sh scripts/check.sh
```

It runs these at the same time:

- **Core separation:** `scripts/check-core.sh`
- **Core separation tests:** `scripts/test-core.sh`
- **Installer tests:** `scripts/test-install.sh`
- **Shell linter:** `scripts/check-shell.sh`. It needs
  [ShellCheck](https://github.com/koalaman/shellcheck#installing), and says `unverified` without it.
- **Markdown format:** `scripts/check-markdown.sh`. To fix it, run
  `sh .canon/scripts/format-markdown.sh --canon`.

Not yet defined, so report as **unverified**: shell formatter, and the format of `AGENTS.md`,
which opts out of Prettier so that each project's own settings don't rewrite it.
