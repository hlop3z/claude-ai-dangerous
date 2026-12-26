# Tasks

## 1. Checks first

- [x] 1.1 Add `scripts/check-core.sh` and see it fail on the current core
- [x] 1.2 Add `scripts/test-install.sh` and see it fail on the current installer

## 2. Split the canon

- [x] 2.1 Rewrite `.canon/README.md` with neutral stages, default locations, and combining rules
- [x] 2.2 Add `.canon/integrations/openspec.md` and `.canon/integrations/superpowers.md`
- [x] 2.3 Make `AGENTS.md`, `decide.md`, Rule 3, and `guidelines.md` neutral
- [x] 2.4 Remove the other tool from `openspec/config.yaml`
- [x] 2.5 Add `templates/checks.md` and list this repository's checks in `.canon/checks.md`
- [x] 2.6 `scripts/check-core.sh` passes

## 3. Installer

- [x] 3.1 Add `--with`, install the core only by default, and refresh installed integrations
- [x] 3.2 `scripts/test-install.sh` passes

## 4. Finish

- [x] 4.1 Update `README.md`
- [x] 4.2 Review the full diff and fix what it finds
- [x] 4.3 Run every command in `.canon/checks.md`, and validate this change
