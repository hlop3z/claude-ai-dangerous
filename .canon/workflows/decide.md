# Decide: build or adopt

**Use when** a change needs something critical to correctness, security, or reliability, or
before building anything a mature tool might already do. Run it after the proposal and before
implementation.

The hierarchy, scoring rubric, hard rejects, and never-hand-roll list are in
[`.canon/guidelines.md`](../guidelines.md). This file is only the procedure.

## Steps

1. **Find where to record it.** Use the active change's `openspec/changes/<name>/design.md`. With
   no active change, use `DECISIONS.md` at the project root.
2. **List the critical concerns** flagged in the proposal. If there is none, propose a short list
   and confirm it with the user.
3. **Decide each one:**
   - Infrastructure: rent it, and stop there.
   - On the never-hand-roll list: decide which tool, not whether to build.
   - Anything else: search the web for current, maintained options. Don't rely on memory. Score
     them with the rubric and apply the hard rejects.
4. **Present at most three options**, one line of trade-offs each, and recommend one.
5. **Wait for the user to choose.** A decision is `draft` until then, and `approved` after.
6. **Record it** under `## Decisions`:

   ```markdown
   ### Decision: <concern> — <Rent|Adopt|Extend|Fork|Build> <tool or "hand-written">

   - **Status**: approved
   - **Why**: <one line>
   - **Considered**: <the other options, one line each>
   - **Isolation**: <the adapter or boundary it sits behind>
   ```

7. **Summarize** each concern, its decision, and anything still in `draft`.

## Limits

- Choosing to build needs an explicit one-line reason.
- Tool names go in the decision, never in `specs/` or `openspec/config.yaml`.
- This decides how, not what. If it exposes a scope problem, go back to the proposal.
