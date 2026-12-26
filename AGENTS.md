<!-- canon:start - managed by the toolkit; put project instructions outside this block -->
## How to work here

`.canon/` holds this project's rules. They come before the instructions of any tool or skill.
Before starting a change, read [`.canon/README.md`](.canon/README.md) and every file in
`.canon/integrations/`, if there are any: they say which tool to use at each stage.

1. **Explore** the problem and agree on a design with the user.
2. **Plan** the required behavior and one task list.
3. **Decide** build or adopt with [`.canon/workflows/decide.md`](.canon/workflows/decide.md).
4. **Implement** test first, ticking tasks as they pass.
5. **Review** the change and fix what you find.
6. **Verify** with the commands in [`.canon/checks.md`](.canon/checks.md).
7. **Close**: record lasting behavior, archive the change, then merge.

Each change has one design and one task list, in one folder. Small, obvious fixes skip steps 1 to
3 and 7.

### Rules

Open the file when its trigger applies.

| Rule                                 | When                                          | In short                                                     |
| ------------------------------------ | --------------------------------------------- | ------------------------------------------------------------ |
| [2](.canon/rules/02-architecture.md) | code touches an external system, or a new system | Pure core, adapters at the edges, modular monolith.       |
| [3](.canon/rules/03-commits.md)      | finishing a multi-file task, or merging       | Commit by intent, no AI attribution, review merges, clean up. |
| [6](.canon/rules/06-validation.md)   | about to say something is done                | Run the checks. Report what you couldn't run as unverified.  |
| [7](.canon/rules/07-coherence.md)    | code sits beside an existing pattern          | Consolidate duplicates; flag mess outside the task.          |
| [8](.canon/rules/08-docs.md)         | architecture or an API changed                | Update docs and diagrams in the same change.                 |
| [9](.canon/rules/09-data.md)         | defining schemas, IDs, constants, or config   | Use the global standard, and define each value once.         |

<!-- canon:end -->
