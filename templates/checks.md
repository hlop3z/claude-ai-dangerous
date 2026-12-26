# Validation commands

For Rule 6. Run this exact command; don't improvise an equivalent:

```sh
# not yet defined
```

This file belongs to the project. Until the command is filled in, find the project's real checks,
run them, and record them here so the next session doesn't have to.

Use one command that runs everything, such as a `package.json` script, a `make` or `just` target,
or a small script. Have it run checks at the same time when they don't share files, ports, or a
database, and fail if any of them fails.

It should cover the formatter, linter, type checker, unit tests, integration tests, and build. For
Markdown, include `sh .canon/scripts/format-markdown.sh --all --check`. List any it doesn't cover
here, and report them as **unverified**:

- everything, until the command is filled in
