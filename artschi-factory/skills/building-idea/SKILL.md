---
name: building-idea
description: Orchestrate an Artschi idea from the backlog to merged pull requests by delegating to the other factory skills, stopping for rico's approvals. Use when rico says to implement an idea, approves or rejects its plans or pull requests, has added its acceptance.feature, or has merged its pull requests.
argument-hint: <idea number or slug> [approved | rejected, because ... | merged]
---

**You are only the orchestrator.** You do none of the work yourself: planning, proposing tests, writing code and recording are all delegated to other skills. If something is missing or wrong in their results, send it back to the skill that made it. All you do yourself is the bookkeeping: read and set the status, check the pull requests, commit and push the idea's folder, and tell rico what you need.

Take the idea `$ARGUMENTS` in `~/artschi/ideas/` one step further in its lifecycle. The `status` in the frontmatter of its `idea.md` says where it stands. Only this skill changes the frontmatter, and only rico approves and merges.

## Lifecycle of an idea

| Status | What to do | Skills invoked | Then | If rico rejects |
|---|---|---|---|---|
| `idea` | Start the planning subagent, with the reason if rico rejected something. Skip this if the plans are already there and not rejected | `planning-implementation`, `planning-mqtt-api`, `planning-http-api` | Set `api-proposed`, **stop**: rico approves the plans | |
| `api-proposed` | When rico approves: set `approved`, invoke `artschi-factory:proposing-acceptance-test` | `proposing-acceptance-test` | **Stop**: rico saves `acceptance.feature`, or confirms the one left from an earlier round. If the idea needs none, continue | The plans: `idea`<br>The idea: `dropped` |
| `approved` | Set `in-progress` and start the implementation subagents | `implementing-backend`, `implementing-cli`, `implementing-headset`, `recording-proof`, `naming-commits` | Add the pull requests to `prs`, set `in-review`, **stop**: rico reviews and merges | |
| `in-progress` | Continue with what is not finished yet. If rico rejected code, have a subagent for that component fix its pull request; plans and test stay as they are | `implementing-backend`, `implementing-cli`, `implementing-headset`, `recording-proof`, `naming-commits` | As for `approved` | |
| `in-review` | When `gh` shows all pull requests as merged: set `done` and commit the idea's folder in the `ideas` repo directly on `main`, without a feature branch, and push it with `git push origin main` | `naming-commits` | Finished | The code: `in-progress`<br>The API: `idea`<br>The idea: `dropped` |
| `dropped` | Write the reason into `dropped_because` and close the open pull requests | | Finished | |

The last column says which status the idea goes back to. Set it, then continue with that row. If it is unclear what rico rejects, ask.

## Subagents

Planning and implementation run in Opus 5.6 subagents. Start each one with the Agent tool and `model: "opus"`, and tell it which skill to invoke, for which idea, and the reason if rico rejected something.

- **Planning**: one subagent for `artschi-factory:planning-implementation`.
- **Implementation**: one subagent per component, only for repositories that appear in `implementation-plan.md`:
  - `og/server`: `artschi-factory:implementing-backend`
  - `artschi-cli`: `artschi-factory:implementing-cli`
  - `artschi-godot`: `artschi-factory:implementing-headset`

Start the implementation subagents in the order given in `implementation-plan.md`, each one after the previous one has finished successfully. If one fails, stop and tell rico.

Name every commit as the skill `artschi-factory:naming-commits` defines. When you stop, say what you need from rico, with links to the plans or pull requests, the merge order, and what has to be done by hand.
