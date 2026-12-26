---
name: proposing-acceptance-test
description: Propose a Cucumber acceptance test for an Artschi idea, for rico to turn into the final one. Use when the plans of an idea have been approved, or when its acceptance test has to change.
argument-hint: <idea number or slug>
---

Input: `$ARGUMENTS`: an idea in `~/artschi/ideas/`, by number or slug. If its `implementation-plan.md` or an API plan linked there is missing, stop and say that `planning-implementation` has to run first.

The result is a **handover message** to rico, sent as your reply. rico writes the final test and saves it as `acceptance.feature` in the idea's folder. Only that file counts, so the proposal stays in the message and you write no file at all.

## What the test covers

The test covers `og/server` from the outside: a client publishes over MQTT, and an expected message comes back. What `artschi-godot` shows has no Cucumber test; the proof clip and rico's review cover it.

If `og/server` does not change, there is nothing to propose: reply in one sentence that this idea needs no `acceptance.feature`, and stop.

## The test setup

Paths are relative to `~/artschi/og/server/src/test/`.

| What | Where |
|---|---|
| Steps, and how long they wait for a message | `java/com/artschi/cucumber/PublishedEventsUpdateTheGameSteps.java` |
| Topics the steps can publish and read | `java/com/artschi/cucumber/helper/EventPayloads.java`, `NotificationPayloads.java` |
| Which clients are connected | `java/com/artschi/cucumber/MqttServersRunner.java` |
| Players and weapons of the test server | `resources/cucumber-*.json` |
| Existing scenarios | `resources/acceptanceTests/*.feature` |

The expected JSON is a subset: fields left out are not checked.

## Steps

1. **Read the input**: `idea.md`, `implementation-plan.md` and the API plans. If `acceptance.feature` already exists, read it too and propose changes to it instead of a new test. Done when you can list every behaviour `og/server` gains or changes.
2. **Read the test setup** in the table above, including two or three existing scenarios for their style.
3. **Decide what can be tested**: for each behaviour from step 1, whether a client can trigger it and see it in a message. Done when each one is either in a scenario or under "Not covered" with a reason.
4. **Write the scenarios**, one per behaviour and as few as possible. Use the existing steps. Suggest a new step only when they cannot express the behaviour, and word it so that other ideas can reuse it.
5. **List what the test setup is missing** to run them: new topics in the helpers, new test data, new steps, a longer wait.
6. **Verify** that every topic and field is in the approved plan or in the server code, that every expected value follows from the test data and the plan, that every id exists in the test data or is listed as missing, and that no expected message arrives later than the step waits.

## Handover message

````markdown
The plans for [idea title] are approved. Please save the acceptance test as
`[full path of the idea's folder]/acceptance.feature`. Implementation starts when the file is there.

**Proposed test**

```gherkin
Feature: [idea title]

  Scenario: [what the players or the server can rely on]
```

**What I add to the test setup**

**Not covered**
````

- **What I add to the test setup**: one bullet per missing piece from step 5, with its file. The factory adds these during the implementation. Write "Nothing" if the setup is enough.
- **Not covered**: one bullet per behaviour without a scenario, and what covers it instead, such as a unit test. Leave the section out if everything is covered.
