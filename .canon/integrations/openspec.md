# OpenSpec

**Role:** records. OpenSpec decides where designs, tasks, and required behavior are written.

## Stages

| Stage     | Use                                                                             |
| --------- | ------------------------------------------------------------------------------- |
| Plan      | OpenSpec propose. If a design is already agreed, carry it in; don't start over. |
| Implement | OpenSpec apply, ticking `tasks.md`                                              |
| Verify    | `openspec validate --all --strict`, as well as the project's own checks         |
| Close     | OpenSpec sync, then archive, on the change's branch before merging              |

## Locations

| Record                    | Location                    |
| ------------------------- | --------------------------- |
| The change folder         | `openspec/changes/<name>/`  |
| Closed changes            | `openspec/changes/archive/` |
| Lasting required behavior | `openspec/specs/`           |

If OpenSpec is not available, write the same files by hand in these folders.

## Overrides

None. OpenSpec adds `openspec/config.yaml` to its instructions. It points to the canon; if the two
disagree, the canon is right: fix the config.
