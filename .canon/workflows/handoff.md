# Handoff: stop here, continue elsewhere

**Use when** the user asks for a handoff, or `docs/HANDOFF.md` exists when a session starts.

`docs/HANDOFF.md` is a private note that lets another session or agent on this machine continue the
work. It is a snapshot, not a log, and nothing lasting lives only there.

## Write

1. **Keep it out of git.** `.gitignore` needs the line `/docs/HANDOFF.md`. Add it if it is missing. If
   there is a bare `HANDOFF.md` line, replace it: where git ignores case, it hides this workflow too.
2. **Move lasting facts to their home first:** decisions to the change's `design.md` or
   `docs/DECISIONS.md`, and open tasks to the change's `tasks.md`. With no change folder, open tasks
   stay in the handoff; don't create a `tasks.md` for them.
3. **Replace the whole file.** Never append. Link to what is recorded elsewhere instead of copying it,
   leave out secrets, and write only what happened:

   ```markdown
   # Handoff

   Written <date and time>, on branch `<branch>` at `<commit>`.

   ## Done

   <what this session did, and which checks ran, with their results>

   ## Where it stopped

   <what is half done, uncommitted, or blocked>

   ## Next

   <the next steps, in order>

   ## Links

   <the change folder, its task list, decisions, and the main files>
   ```

4. Report the path. If nothing is in progress, say so in the file instead of padding it.

## Continue

1. Read it, then compare it with `git status` and the commits since the one it names. **Git wins**
   where they disagree.
2. Tell the user in a line or two where the work stopped and what is next. If they asked for something
   else, do that and leave the file alone.
3. Delete it once its next steps are done or recorded elsewhere, so it can't mislead a later session.
