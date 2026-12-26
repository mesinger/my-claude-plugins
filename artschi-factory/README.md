# artschi-factory

Skills for Artschi, my AR shooter. Every skill in this plugin is solely for Artschi and not meant for any other project.

## Skills

- `capturing-ideas`: writes an idea for Artschi, with optional media, into the backlog in `~/artschi/ideas`. Only grammar and spelling mistakes are corrected; nothing is added.
- `planning-implementation`: decides which Artschi repositories an idea changes and invokes `planning-mqtt-api` and `planning-http-api` for the API plans it needs. Holds the list of all repos the factory knows. Writes `implementation-plan.md` into the idea's folder and links the API plans in it.
- `planning-mqtt-api`: plans the MQTT topics, Proto messages and breaking changes of an idea. Writes `mqtt-api-plan.md` into the idea's folder. Usually invoked by `planning-implementation`.
- `planning-http-api`: plans the HTTP routes, JSON bodies and breaking changes of an idea. Writes `http-api-plan.md` into the idea's folder. Usually invoked by `planning-implementation`.
- `proposing-acceptance-test`: proposes a Cucumber test for an idea with approved plans, as a message. You turn it into the final `acceptance.feature`; the skill writes no file.
- `building-idea`: the orchestrator. Takes an idea from the backlog to merged pull requests and only delegates to the other skills. Stops for your approval of the plans, for `acceptance.feature` and for your review. The only skill that changes an idea's status.
- `implementing-backend`: implements the `og/server` part of an idea. The API changes come first, as their own commit. Opens the pull request.
- `implementing-cli`: implements the `artschi-cli` part of an idea. The API changes come first, as their own commit.
- `implementing-headset`: implements the `artschi-godot` part of an idea. The first commit contains the API changes and all other C# code. Invokes `recording-proof`, then opens the pull request and uploads the GIF to it.
- `recording-proof`: records a small GIF of a visible change. Invoked by `implementing-headset`.
- `naming-commits`: defines the commit format of the factory, `feat: [<reference-to-idea>] <message>`.
