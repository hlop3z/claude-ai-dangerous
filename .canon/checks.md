# Validation commands

For Rule 6. Run this exact command from the root of the repository:

```sh
sh scripts/check.sh
```

It runs these at the same time:

- **Core separation:** `scripts/check-core.sh`
- **Installer tests:** `scripts/test-install.sh`
- **Markdown format:** `scripts/check-markdown.sh`. To fix it, run
  `sh .canon/scripts/format-markdown.sh`.

Not yet defined, so report as **unverified**: shell formatter, linter.
