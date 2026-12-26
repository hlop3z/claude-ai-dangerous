# Rule 2: Pure core, adapters at the edges

**Trigger:** code touches a framework, network, database, filesystem, queue, or external API, or
you are starting a system.

Dependencies point inward: infrastructure may depend on the core, never the reverse.

- **Keep the core free** of framework, database, and I/O imports. Inject the clock, randomness,
  and IDs. It must be testable with no infrastructure running.
- **Reach outside through a port:** define the interface in the core, implement it in an adapter,
  and wire them together in one place.
- **Keep entry points thin.** A CLI, UI, or API translates requests and responses. It holds no
  business logic.
- **Map at the adapter.** Database and driver objects never reach the core.
- **Default to a modular monolith:** one deployable, one package per business area. Use
  microservices only when the user asks for them.

Don't force the full pattern on a small script. But never let framework types into a core that
already exists.
