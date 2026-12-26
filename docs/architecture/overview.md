# How the parts fit together

```mermaid
flowchart TD
    Agent[AI agent] --> Entry[AGENTS.md]
    Entry --> Core[Canon core: rules, stages, record locations]
    Entry --> Int[".canon/integrations/"]
    Int --> O[openspec.md: records]
    Int --> S[superpowers.md: methods]
    O -->|replaces default locations| Core
    S -->|writes to the locations in effect| Core
```

The core never names an integration, and an integration never names another one.
`scripts/check-core.sh` enforces both. The combining rules are in
[`.canon/README.md`](../../.canon/README.md).
