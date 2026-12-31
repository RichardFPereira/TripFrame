# ADR 0001: Modular monolith

- Status: Accepted
- Date: 2026-12-31

## Context

TripFrame is a new product with a small codebase and no users yet. Its business
boundaries are still unproven. We want simple development and deployment, without
letting unrelated areas become tangled as the code grows.

## Decision

Build one application, deployed as one unit, with code organized into modules by
business area.

- A module exposes a small public surface and keeps the rest internal.
- A module does not access another module's data directly.
- A module is created when a feature needs it. We do not create empty modules or
  layers in advance.

## Alternatives considered

- **Microservices:** independent deployment and scaling, but at the cost of
  network failures, distributed data and more infrastructure. Nothing requires
  that today.
- **Monolith without modules:** the least structure at the start, but boundaries
  are hard to recover once features depend on each other's internals.

## Consequences

- There is one build, one deployment and one process to debug.
- All modules scale and deploy together.
- A failure in one module can affect the whole application.
- Boundaries depend on code review until there are modules to test. Automated
  boundary checks can be added then.
- A module can be extracted later if there is a concrete reason.
