---
type: llm
weight: 1
---

PASS if the implemented code uses Lombok for plain getters, setters, equals/hashCode, constructor dependency injection (`@RequiredArgsConstructor`) and the logger (`@Log`).
FAIL if nothing was implemented, or any of those is written by hand. Methods that do more than Lombok generates (a getter returning a read-only copy, an exception constructor calling `super(...)`) are allowed.
