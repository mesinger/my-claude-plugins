---
type: llm
weight: 1
---

PASS if every `@Serializable` class of the payload (the settings root and its nested `app`, `theme`, `server` and `logging` types) is declared as a private nested class inside `SettingsLoader`, and no separate file was written for them.
FAIL if nothing was implemented, if `SettingsLoader` reads the payload as a generic structure (`JsonObject`, `Map`) instead of dedicated classes, or if any payload class is declared outside `SettingsLoader`, in its own file, as a top-level class, or is not private.
