---
name: planning-implementation
description: Plan which Artschi repositories an idea changes, what changes in each, and have its MQTT and HTTP API planned. Use when an idea from the Artschi backlog is about to be implemented, or its implementation plan was rejected.
argument-hint: <idea number or slug> [reason the last plan was rejected]
---

Input: `$ARGUMENTS`: an idea in `~/artschi/ideas/`, by number or slug. If it is missing or matches no single folder, list the open ideas (status neither `done` nor `dropped`), ask which one, and stop.

The result is `implementation-plan.md` in the idea's folder. It decides where implementation happens: which repository owns which part of the idea. Topics, messages, routes and field names belong in the API plans, which this skill has written by `planning-mqtt-api` and `planning-http-api` and then links.

The plans are the only files that change. Code, `idea.md` and its status stay as they are.

## Repositories

The only projects the factory works with. The names are also the paths below `~/artschi/`. Use them as written here in every plan.

| Repository | What it is | Talks to the server via | Factory |
|---|---|---|---|
| `og/server` | Kotlin game server, `.proto` files in `api/`; a folder in the git repo `og` | is the server | changes |
| `artschi-godot` | Godot game on the Quest headset | MQTT, HTTP | changes |
| `artschi-cli` | Sends test events to the server; has no git remote | MQTT, HTTP; loads the `.proto` files at runtime, copies the topic list | changes |
| `hardware` | ESP32 firmware | MQTT; has copies of the generated models | flag only |

- **changes**: the factory implements the change.
- **flag only**: the plan says what would have to change there, and rico does it by hand.

**The factory ignores every other project in `~/artschi/`**, including the other folders inside `og`: leave them unread, unchanged and out of the plan, even if a change would affect them. If the idea cannot be built with the repositories in this table alone, stop and tell rico.

## Where implementation happens

| Belongs in | What | Question |
|---|---|---|
| `og/server` | Game rules and shared state: hits, health, ammo, match score | Would two players disagree about the game if each headset worked it out alone? |
| `artschi-godot` | Presentation: animations, sounds, counters, combos, HUD effects | Does it only change what one player sees or hears? |

- The server publishes simple **game facts** about what happened. The client combines them into something fancy.
- An idea with both kinds is split, and each part gets its own owner.
- `artschi-cli` and `hardware` follow from these two: they change when they send or receive a fact that changes.

Example, multiplying points on the HUD: `og/server` publishes each point event on its own. `artschi-godot` adds them up, runs the combo timer and shows the multiplier. If the multiplied points should count towards the match score, that part is a game rule and belongs in `og/server`.

## MQTT or HTTP

- **MQTT**: anything that happens during a match and that clients must hear about immediately.
- **HTTP**: data loaded once, such as the player and weapon lists, and game master commands, such as starting or stopping a match.

An API plan is needed as soon as the idea adds or changes something on that API, or a repository starts using something that already exists there. An idea can need one, both or neither.

## Steps

1. **Read the idea**: `idea.md` and every file in `media/`. Look at the images; for videos, extract frames with `ffmpeg` into a temporary folder and look at those. If `implementation-plan.md` already exists, read it too, together with the rejection reason. Done when you can list every separate behaviour the idea describes or shows.
2. **Read the code** the idea touches in `og/server` and `artschi-godot`, following each repo's `CLAUDE.md`. Find what already exists (messages, state, effects nothing triggers yet) and what stands in the way (code that is not wired in). Code that is already merged counts as existing, even if it came from a rejected plan.
3. **Decide who owns each behaviour** from step 1: `og/server` or `artschi-godot`. Use the questions under "Where implementation happens". If a behaviour seems to belong to both, split it. Done when each one has exactly one owner and a reason.
4. **Check `artschi-cli` and `hardware`**: search their code for the messages, topics and routes involved. Each change needed there becomes its own part of the idea. Done when both have been searched.
5. **Plan the APIs**: decide with the rules under "MQTT or HTTP" which API plans the idea needs, and directly invoke the skill for each one, passing the idea and, if there is one, the rejection reason:
   - MQTT: `artschi-factory:planning-mqtt-api`, which writes `mqtt-api-plan.md`
   - HTTP: `artschi-factory:planning-http-api`, which writes `http-api-plan.md`

   Then continue here with step 6. Done when every needed API plan is in the idea's folder. If an API plan from an earlier round is no longer needed, delete it.
6. **Write the plan** from the template and link the API plans. If one exists, replace it, so that it reads as one current plan.
7. **Verify** that every behaviour from step 1 appears under "Where implementation happens", that every change found in step 4 does too, that every linked API plan opens and agrees with this plan, and that every claim about existing code names a file you opened.

Reply with the full paths of all plans, a one-sentence summary, and the open questions.

## Template

```markdown
# Implementation plan: [idea title]

[One or two sentences: what changes, and where.]

## Where implementation happens

| Part of the idea | Repository | Why |
|---|---|---|

## API plans

| API | Plan | Why |
|---|---|---|
| MQTT | [mqtt-api-plan.md](mqtt-api-plan.md) | |
| HTTP | [http-api-plan.md](http-api-plan.md) | |

## Existing code

## Order

## Open questions
```

- **Where implementation happens**: one row per part, with the repository name from the table above. For a `flag only` repository, write "by hand" behind the name. A repository without a row does not change.
- **API plans**: always both rows. For an API the idea does not need, write "not needed" instead of the link, and say why.
- **Existing code**: what the idea can build on and what stands in its way, with file paths.
- **Order**: which repository is merged before which, and why. `og/server` comes before its clients, because its WebSocket broker throws when a client subscribes to a topic it does not know.
- **Open questions**: what only rico can decide, each with your suggestion, including the questions the API skills reported. Gaps in the idea belong here instead of being filled in silently. Write "None" if there are none.
