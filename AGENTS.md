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

| Rule                                       | When                                 | In short                                                        |
| ------------------------------------------ | ------------------------------------ | --------------------------------------------------------------- |
| [1](.canon/rules/01-diagrams.md)           | explaining or changing architecture  | Draw it in Mermaid, in `docs/architecture/`, as it is now.      |
| [2](.canon/rules/02-architecture.md)       | code touches an external system      | Pure core, adapters at the edges, dependencies point inward.    |
| [3](.canon/rules/03-commits.md)            | finishing a multi-file task          | Review the diff, split by intent, no AI attribution.            |
| [4](.canon/rules/04-merges.md)             | merging a branch                     | A clean merge is not proof of a correct one. Review it.         |
| [5](.canon/rules/05-cleanup.md)            | a merge just landed                  | Delete what it replaced.                                        |
| [6](.canon/rules/06-validation.md)         | about to say something is done       | Run the checks. Report what you couldn't run as unverified.     |
| [7](.canon/rules/07-coherence.md)          | code sits beside an existing pattern | Consolidate duplicates; flag mess outside the task.             |
| [8](.canon/rules/08-docs.md)               | architecture or an API changed       | Update the docs in the same change.                             |
| [9](.canon/rules/09-standards.md)          | defining schemas, IDs, vocabularies  | Use the global standard.                                        |
| [10](.canon/rules/10-system-shape.md)      | starting a system or context         | Modular monolith by default.                                    |
| [11](.canon/rules/11-object-registry.md)   | naming or registering system objects | `kind:namespace.object_name`, in one registry.                  |
<!-- canon:end -->
