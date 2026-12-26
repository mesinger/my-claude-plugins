---
type: llm
weight: 1
---

PASS if every local variable initialized in the implemented code is declared with `var` instead of an explicit type.
FAIL if nothing was implemented, or any initialized local variable is declared with an explicit type such as `String name = ...` or `List<Product> products = ...`.
