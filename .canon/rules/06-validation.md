# Rule 6: Validate before claiming done

**Trigger:** you are about to say something is finished.

- Run every command in `.canon/checks.md`, exactly as written. Add any that are missing.
- Read the final `git diff`, and confirm the docs still match the code (Rule 8).
- Fix or report a failing check. Never bury or soften it.
- Report a check that could not run as **unverified**, by name.
- Say what you actually ran. "Tests pass" when only the formatter ran is a false report.
