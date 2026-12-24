## Project Philosophy: Tool-Agnostic AI Agent Toolkit

This repository is intended to serve as a generic, tool-agnostic AI agent toolkit designed to establish a centralized, reusable, and shareable knowledge base for AI-assisted development.

The project must remain independent of any specific AI provider, coding assistant, agent runtime, or development environment.

## Paths To look at

- `./__OLD__`
- `~/Documents/GitHub/rust-sql-controller`
- `~/Documents/GitHub/opencode-notes`
- `~/Documents/GitHub/go-crawling`

### Core Principles

**1. Tool Agnosticism**

All knowledge, instructions, workflows, conventions, and agent capabilities should be defined using generic terminology rather than being tied to a particular AI tool.

The toolkit should be compatible with different AI development environments, including but not limited to:

- OpenAI Codex
- Anthropic Claude Code
- OpenCode
- Other current and future AI coding agents.

Tool-specific integrations are acceptable when necessary, but the underlying knowledge and functionality must remain portable.

**2. Markdown-First Documentation**

Markdown (`.md`) should be the primary format for documenting:

- Agent instructions and behavioral guidelines.
- Skills and reusable capabilities.
- Workflows and operational procedures.
- Architectural principles and development conventions.
- Knowledge bases and reference documentation.
- Context and project-specific instructions.

Documentation should be structured, modular, composable, and easy for both humans and AI agents to understand.

**3. YAML-Based Configuration**

YAML (`.yaml` / `.yml`) should be used for structured configuration and metadata wherever appropriate.

Examples include:

- Agent definitions and metadata.
- Tool and capability declarations.
- Workflow configurations.
- Skill metadata.
- Reusable configuration profiles.
- Integration mappings.

Configuration should remain declarative and independent of any specific agent implementation whenever possible.

**4. Generic Naming Conventions**

Use neutral, descriptive naming conventions across the entire repository.

Avoid embedding vendor names, product names, or specific agent identities into shared resources.

For example:

- `agents/` instead of `claude/` or `codex/`.
- `skills/` instead of tool-specific skill directories.
- `workflows/` instead of provider-specific commands.
- `instructions/` instead of vendor-specific instruction files.
- `knowledge/` instead of tool-specific context directories.

Provider-specific adapters and compatibility layers should be isolated from the shared core.

**5. Centralized and Reusable Knowledge**

The repository should act as a single source of truth for reusable AI knowledge.

Instructions, development standards, workflows, and capabilities should be defined once and made available to multiple compatible AI agents.

Avoid duplicating the same knowledge across different tool-specific configuration files.

When an integration requires a different format or structure, use lightweight adapters or references to expose the shared knowledge without creating competing sources of truth.

**6. Interoperability and Extensibility**

The architecture should make it possible to introduce additional AI agents, tools, and runtimes without restructuring the core repository.

New integrations should consume the existing shared resources rather than requiring the knowledge base to be rewritten for each platform.

### Architectural Direction

The repository should follow a shared-core architecture:

```text
                    AI AGENT TOOLKIT
                           |
                  SHARED KNOWLEDGE
                           |
             +-------------+-------------+
             |             |             |
          Agents         Skills       Workflows
             |             |             |
             +-------------+-------------+
                           |
                  TOOL INTEGRATIONS
                           |
             +-------------+-------------+
             |             |             |
           Codex         Claude       OpenCode
```

The shared knowledge layer is the source of truth. Integrations are responsible for adapting and exposing that knowledge to their respective environments.

### Development Guidelines

When contributing to this repository:

1. Prefer Markdown for human-readable knowledge and instructions.
2. Prefer YAML for structured metadata and declarative configuration.
3. Use generic naming throughout the shared core.
4. Avoid unnecessary dependencies on specific AI providers.
5. Keep provider-specific integrations isolated.
6. Favor composition and references over duplicated instructions.
7. Design every reusable resource with cross-agent compatibility in mind.
8. Document assumptions, dependencies, and compatibility requirements.
9. Ensure shared resources remain understandable without requiring a particular AI runtime.

### Long-Term Vision

Build a portable AI knowledge and capability ecosystem where multiple AI agents can share the same instructions, workflows, skills, conventions, and accumulated knowledge.

The goal is to make the knowledge portable, the integrations replaceable, and the toolkit independent of the underlying AI technology.

**The knowledge belongs to the repository, not to the AI tool.**
