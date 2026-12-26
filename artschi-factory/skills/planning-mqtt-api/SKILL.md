---
name: planning-mqtt-api
description: Plan the MQTT topics, Proto messages and breaking changes of an Artschi idea. Use when planning-implementation decides that an idea needs MQTT, or when an MQTT API plan was rejected.
argument-hint: <idea number or slug> [reason the last plan was rejected]
---

Input: `$ARGUMENTS`: an idea in `~/artschi/ideas/`, by number or slug, and the reason if the last plan was rejected.

The result is `mqtt-api-plan.md` in the idea's folder, the only file you write. Which repository owns which part of the idea is already decided: by `planning-implementation` earlier in this conversation, or in the idea's `implementation-plan.md`. If you find neither, stop and say that `planning-implementation` has to run first.

## Where the API is defined

Paths are relative to `~/artschi/`. Every other project there is ignored: leave it unread and out of the plan.

| Repository | Topics and QoS | Messages |
|---|---|---|
| `og/server` | `src/main/kotlin/com/artschi/mqtt/topics/`: `Events.kt` (inbound), `Notifications.kt` (outbound) | `api/*.proto` |
| `artschi-godot` | `mqtt/Topics.cs` | `mqtt/Models/`, copied from `og/server` |
| `artschi-cli` | `src/topics/topics.ts` | loaded from `og/server/api` at runtime |
| `hardware` | `artschi_client.h` and `artschi_client.c` of each firmware | `*.pb.h`, generated copies |

**The server code is the single source of truth for topic definitions and QoS levels**, and its `.proto` files are for messages. The clients only hold copies, and some already differ. Where a copy differs, the server is right and the client gets corrected.

## Rules

- **Existing first**: use an existing topic or message if it carries the fact, then extend one with a field, and only then add a new one.
- **Game facts only**: a message says what happened in the game. What to display, add up or animate is decided by the client.
- **One fact per message**: the server publishes each event on its own and never a sum the client can build itself.
- **Names** follow their neighbours: `event/...` goes to the server, `notification/...` comes from it, what concerns only one player goes below `notification/game/myGame/{playerId}/`, and messages start with `Proto`.
- **QoS** of an existing topic is what the server code says. A new topic takes it from the closest existing topic in the server code. Clients use the same level.
- **Field numbers** are permanent: a new field gets the next free number, and the number of a removed field becomes `reserved`.

## Steps

1. **Read the input**: the idea, the decided parts with their repositories, and the existing `mqtt-api-plan.md` with the rejection reason if there is one. Done when you can list every game fact that has to cross MQTT, with its sender and receiver.
2. **Read the API as the server defines it** in `og/server`, to understand the status quo. Done when you know, for every topic close to the idea, its payload, QoS, direction and what makes the server publish or handle it.
3. **Work out how the idea changes the API**: map every fact from step 1 to a topic and a message with the rules above. Done when each fact is carried by an existing, extended or new topic.
4. **Check the clients** `artschi-godot`, `artschi-cli` and `hardware`: how each one uses these topics and messages today, and how the new API would be integrated there. Where its topic names or QoS differ from the server code, the plan corrects the client. Decide what happens to a build that is not updated. If the new API does not fit a client well, go back to step 3. Done when every client is either covered by the plan or confirmed not to use these topics.
5. **Write the plan** from the template. If one exists, replace it, so that it reads as one current plan.
6. **Verify** that every fact from step 1 is carried by a topic, that every payload in the topics table exists in the `.proto` files or under Messages, and that the topic names, QoS and field numbers of everything existing match the server code.

Reply with the plan's full path and the open questions only rico can decide, each with your suggestion. If the plan contradicts `implementation-plan.md`, say where. When `planning-implementation` invoked you, continue there with its next step.

## Template

````markdown
# MQTT API plan: [idea title]

[One or two sentences: what is new or changes.]

## Topics

| Topic | Payload | QoS (server / client) | Publisher | Subscriber | Change |
|---|---|---|---|---|---|

## Messages

`og/server/api/[file].proto`:

```proto
```

## Breaking changes
````

- **Topics**: one row per topic the idea uses, including existing ones that stay as they are. Publisher and subscriber are repository names, with the player if it matters (`artschi-godot` of the shooter). Change is `new`, `none` or what changes. Below the table: whether messages are retained, and what a client has to handle, such as two topics arriving in either order.
- **Messages**: one code block per `.proto` file, showing each new or changed message in full, with `// new` or `// changed` and the meaning behind the field. Below it, one bullet per field whose value is not obvious: where it comes from, its unit and its limits. If no message changes, write "No changes" and name the existing messages the idea uses.
- **Breaking changes**: which existing client stops working and what has to be updated together, or "None for existing clients" and why. A new `artschi-godot` that subscribes to a new topic needs the new `og/server`, because its WebSocket broker throws on unknown topics. Name everything you could not check.

## Example

From the damage points idea:

| Topic | Payload | QoS (server / client) | Publisher | Subscriber | Change |
|---|---|---|---|---|---|
| `notification/game/myGame/{playerId}/iHitSomeone` | `ProtoIHitSomeone` | 1 / 1 | `og/server` | `artschi-godot` of the shooter | two new fields |
| `notification/game/myGame/{playerId}/iKilledSomeone` | `ProtoIKilledSomeone` | 1 / 1 | `og/server` | `artschi-godot` of the killer | new |

```proto
message ProtoIHitSomeone {
  ProtoVector3 position = 1;
  int32 damage = 2;        // new: damage of this one hit
  string hitEntityId = 3;  // new: player or target id, same values as in ProtoHitNotification
}
```

- `damage` is the weapon's configured damage. It is not capped at the remaining HP, so the sum can exceed 100.
