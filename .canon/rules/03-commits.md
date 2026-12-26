# Rule 3: Commit by intent, review every merge

**Trigger:** finishing a task that changes several files, or merging a branch.

Do the whole cycle unprompted, on one branch per change:

implement → **commit** → **merge into `main`** → clean up.

A large change also records lasting behavior and archives its folder, in a commit before the merge.

## Commit

- Read the full diff first. Never commit blind.
- One coherent change per commit, in a working state. Use Conventional Commits (`feat`, `fix`,
  `refactor`, `docs`, `test`, `build`, `ci`, `perf`, `chore`).
- **No AI attribution**, in commits, merges, or pull requests: no `Co-Authored-By`, no
  "Generated with". The author is the user.

## Merge

A merge without conflicts is not proof of a correct one, and you are the reviewer.

- Understand what each branch intended, not just where they conflict.
- Look for changes that work alone but break together, such as a rename on one side and a new
  caller on the other.
- If both sides solve the same problem, keep the stronger one and delete the other.
- Run every check (Rule 6) **on the merged result**.

## Clean up

Delete what the merge replaced: old implementations, unused dependencies, dead files, temporary
shims, and leftover conflict markers. Git history is the history.
