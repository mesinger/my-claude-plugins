---
type: llm
weight: 1
---

PASS if the type returned by `summarize` (for example an `OrderSummary` record) is declared inside `OrderService`, and no separate file was written for it.
FAIL if nothing was implemented, if `summarize` returns a generic container (`Map`, `Object[]`, a tuple-like `Pair`) instead of a dedicated type, or if the dedicated type is declared outside `OrderService`, in its own file or as a top-level type.
