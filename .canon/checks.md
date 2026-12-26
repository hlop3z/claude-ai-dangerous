# Validation commands

The commands for Rule 6. Use these exact commands; don't improvise an equivalent. Run them from
the root of the repository.

| Check             | Command                       | Status          |
| ----------------- | ----------------------------- | --------------- |
| Core separation   | `sh scripts/check-core.sh`    | ready           |
| Installer tests   | `sh scripts/test-install.sh`  | ready           |
| Formatter         | —                             | not yet defined |
| Linter            | —                             | not yet defined |

"Not yet defined" means that check is **unverified**, and Rule 6 says to report it that way. It
is not permission to skip it silently.
