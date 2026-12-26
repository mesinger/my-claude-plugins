---
name: implementing-cli
description: Implement the artschi-cli part of an Artschi idea. Use when an idea's plans are approved and its command line part is to be implemented.
argument-hint: <idea number or slug>
---

Implement the `artschi-cli` part of the idea `$ARGUMENTS`. The idea's folder in `~/artschi/ideas/` holds its plans; the code is in `~/artschi/artschi-cli`.

1. **API changes first**, as planned in the API plans, with the topics copied from `og/server`. They are their own commit.
2. **Then everything else**, until all tests and the type check pass and every `artschi-cli` part of the implementation plan is done.

Name every commit as the skill `artschi-factory:naming-commits` defines.
