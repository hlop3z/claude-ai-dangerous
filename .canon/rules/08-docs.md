# Rule 8: Docs are part of the change

**Trigger:** architecture, a public API, data flow, deployment, or a major workflow changed.

- Update the docs in the same branch and merge. A doc that contradicts the code is a defect.
- If one can't be updated now, leave a tracked TODO and say so in your report.
- Explain architecture with a Mermaid diagram when it is clearer than prose. Keep diagrams in
  `docs/architecture/`, or in the README of a small project.
- Diagrams show the system as it is now. Label anything else "proposed". One concern each, and
  check that it renders.
