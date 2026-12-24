# Validation commands

The commands for Rule 6. Use these exact commands; don't improvise an equivalent.

This file belongs to the project. Fill in a row as soon as you find the real command, so the
next session doesn't have to.

| Check             | Command                            | Status          |
| ----------------- | ---------------------------------- | --------------- |
| Formatter         | —                                  | not yet defined |
| Linter            | —                                  | not yet defined |
| Type checker      | —                                  | not yet defined |
| Unit tests        | —                                  | not yet defined |
| Integration tests | —                                  | not yet defined |
| Build             | —                                  | not yet defined |
| OpenSpec files    | `openspec validate --all --strict` | ready           |

"Not yet defined" means that check is **unverified**, and Rule 6 says to report it that way. It
is not permission to skip it silently.

If the project already defines these somewhere (`package.json`, a `Makefile`, a `justfile`),
point there instead of copying the commands.
