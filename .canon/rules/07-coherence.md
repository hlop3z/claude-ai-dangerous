# Rule 7: Coherence beats the smallest change

**Trigger:** changing code that sits beside an existing pattern.

- "It was already like that" doesn't justify a pattern that contradicts the architecture.
- When choices conflict, prefer in order: correctness, consistent architecture, maintainability,
  testability, then simplicity.
- Two implementations of one thing become one. Keep both only as a recorded migration with a
  removal plan.
- Fix what the task touches. Flag larger problems outside it; don't silently rewrite them.
