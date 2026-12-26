---
name: planning-http-api
description: Plan the HTTP routes, JSON bodies and breaking changes of an Artschi idea. Use when planning-implementation decides that an idea needs HTTP, or when an HTTP API plan was rejected.
argument-hint: <idea number or slug> [reason the last plan was rejected]
---

Input: `$ARGUMENTS`: an idea in `~/artschi/ideas/`, by number or slug, and the reason if the last plan was rejected.

The result is `http-api-plan.md` in the idea's folder, the only file you write. Which repository owns which part of the idea is already decided: by `planning-implementation` earlier in this conversation, or in the idea's `implementation-plan.md`. If you find neither, stop and say that `planning-implementation` has to run first.

## Where the API is defined

Paths are relative to `~/artschi/`. Every other project there is ignored: leave it unread and out of the plan.

| Repository | Routes | JSON bodies |
|---|---|---|
| `og/server` | `src/main/kotlin/com/artschi/web/WebServerVerticle.kt`, example calls in `requests/*.hurl` | `web/models/` and `WebMapper.kt`; some routes return game views directly |
| `artschi-godot` | `mqtt/ArtschiWebApi.cs` | DTOs in the same file |
| `artschi-cli` | `src/commands/` | in each command |

## Rules

- **Existing first**: use an existing route if it fits, then extend its body with a field, and only then add a new route.
- **Game facts only**: a response says what is true in the game. How to display it is decided by the client.
- **Paths, status codes and error texts** follow the existing routes.

## Steps

1. **Read the input**: the idea, the decided parts with their repositories, and the existing `http-api-plan.md` with the rejection reason if there is one. Done when you can list everything that has to be loaded or commanded over HTTP, and by which client.
2. **Read the API as the server defines it** in `og/server`, to understand the status quo. Done when you know, for every route close to the idea, its method, bodies and status codes.
3. **Work out how the idea changes the API**: map everything from step 1 to a route with the rules above.
4. **Check the clients** `artschi-godot` and `artschi-cli`: how each one calls these routes today, and how the new API would be integrated there. If the new API does not fit a client well, go back to step 3.
5. **Write the plan** from the template. If one exists, replace it, so that it reads as one current plan.
6. **Verify** that everything from step 1 has a route, and that existing routes, fields and status codes match the code you read.

Reply with the plan's full path and the open questions only rico can decide, each with your suggestion. If the plan contradicts `implementation-plan.md`, say where. When `planning-implementation` invoked you, continue there with its next step.

## Template

````markdown
# HTTP API plan: [idea title]

[One or two sentences: what is new or changes.]

## Routes

| Method and path | Request | Response | Errors | Called by | Change |
|---|---|---|---|---|---|

## Messages

`[METHOD] [path]`, [request or response]:

```json
```

## Breaking changes
````

- **Routes**: one row per route the idea uses, including existing ones that stay as they are. Called by holds repository names. Change is `new`, `none` or what changes.
- **Messages**: one example per new or changed JSON body, in full. Below it, one bullet per new or changed field: its type, meaning and whether it can be missing. If no body changes, write "No changes".
- **Breaking changes**: which existing client stops working and what has to be updated together, or "None for existing clients" and why. Name everything you could not check.
