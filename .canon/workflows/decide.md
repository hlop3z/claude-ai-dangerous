# Decide: build or adopt

**Use when** a change adds a dependency, needs something critical to correctness, security, or
reliability, or would build what a mature tool might already do. Run it before implementation.
Skip it when the project has already decided.

## Order of preference

**Rent > Adopt > Extend > Fork > Build.** Moving right needs a reason.

- **Rent** infrastructure: compute, storage, networking.
- **Adopt** open source that covers about 90% of the need. Configure it; don't rewrite it.
- **Extend** it with a plugin or wrapper when it covers most of the need.
- **Fork** only when upstream is unmaintained or can't be extended.
- **Build** only when nothing fits, or it is what makes the project different.

**Never hand-roll:** cryptography, authentication and authorization, secrets management,
telemetry (use OpenTelemetry), parsers for standard formats, or time, locale, and money. For
these, decide which tool, not whether to use one.

**Reject outright:** active security risks, incompatible licenses, and abandoned projects.

## Steps

1. **Name the concern** to decide. In a large change, list them all in the proposal.
2. **Search the web** for current, maintained options. Don't rely on memory.
3. **Present at most three**, one line of trade-offs each, and recommend one. Weigh fit,
   maintenance, security history, and upkeep, not just the first build.
4. **Wait for the user to choose.** Until then the decision is `draft`.
5. **Record it** under `## Decisions` in the change's `design.md`, or in `docs/DECISIONS.md` when
   there is no change folder. If the project has one in its root, move it there:

   ```markdown
   ### Decision: <concern>: <Rent|Adopt|Extend|Fork|Build> <tool or "hand-written">

   - **Status**: approved
   - **Why**: <one line>
   - **Considered**: <the other options, one line each>
   - **Isolation**: <the adapter it sits behind>
   ```

Tool names go in the decision, never in `specs/`. If this exposes a scope problem, go back to the
proposal.
