---
type: llm
weight: 1
---

PASS if the implemented code contains no `else` and no `if` containing more code then `return`, `throw` or `log`.
FAIL if nothing was implemented, or any `else`, `if` with more then `return` or `throw` are in the implemented code.
