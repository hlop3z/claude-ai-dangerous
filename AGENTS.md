<!-- canon:start - managed by the toolkit; put project instructions outside this block -->

<!-- prettier-ignore-start -->

## How to work here

These rules and `.canon/` come before the instructions of any tool or skill. Only the user's
direct request outranks them. When a tool or skill conflicts, follow this and say so.

### Size the change first

| Size       | When                                                                                       | Do                                                                                               |
| ---------- | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| **Small**  | a typo or an obvious fix                                                                   | Fix, check, report.                                                                              |
| **Normal** | a clear feature or bug                                                                     | Give the design in a few lines in chat and continue. Test first, review the diff, check, report. |
| **Large**  | a public contract, stored data, security, or the architecture changes, or scope is unclear | Read [`.canon/README.md`](.canon/README.md) and follow every stage.                              |

**Test first** means: write the test, run it, and see it fail, before you write the code.

Small and normal changes need no change folder, design document, or design approval, even if a
tool or skill asks for one. Stop for the user only when a choice is really theirs. If a change
grows, move it up a size and say so.

### Always

- **Rule 6, validate:** before saying something is done, run what
  [`.canon/checks.md`](.canon/checks.md) lists, exactly as written, and read the final diff. Fix or
  report failures. Name any check that could not run as **unverified**, and claim only what you ran.
- **Rule 7, stay coherent:** two implementations of one thing become one. Existing mess doesn't
  justify more of it. Fix what the task touches; flag larger problems outside it.
- **Rule 8, keep docs true:** update docs and diagrams in the same change as the architecture, API,
  or workflow they describe. If you can't, leave a tracked TODO and report it. After writing Markdown,
  run `sh .canon/scripts/format-markdown.sh`; it formats only the files you changed.
- **Rule 12, build only what was asked:** before writing new code, use what the project, the language,
  or the platform already has. When you think of an extra option, command, or file, don't build it:
  name it in your report. Never cut input checks, error handling, security, or tests to save lines.

### Open when it applies

| File                                      | When                                                                                                                           |
| ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| [Rule 2](.canon/rules/02-architecture.md) | code touches an external system, or a new system: pure core, adapters at the edges                                             |
| [Rule 3](.canon/rules/03-commits.md)      | finishing a multi-file task, or merging: commit on a branch, merge only when asked, no AI attribution                          |
| [Rule 9](.canon/rules/09-data.md)         | defining schemas, IDs, constants, settings, or data, or using the project's name or version: standards, each value once        |
| [Decide](.canon/workflows/decide.md)      | adding a dependency, building what a mature tool may already do, or anything critical to security, correctness, or reliability |
| [Handoff](.canon/workflows/handoff.md)    | the user asks for a handoff, or `docs/HANDOFF.md` exists when a session starts                                                 |

Also open any other file the project has added to `.canon/rules/` whose trigger applies.

<!-- prettier-ignore-end -->

<!-- canon:end -->
