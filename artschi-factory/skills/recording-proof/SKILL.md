---
name: recording-proof
description: Record a GIF that shows an Artschi idea working in the headset game. Use when the headset part of an idea is implemented.
argument-hint: <idea number or slug>
---

Record the proof for the idea `$ARGUMENTS`, whose folder is in `~/artschi/ideas/`. If the idea changes nothing visible, say so and stop: it needs no proof.

1. **Run the game** from `~/artschi/artschi-godot` with `/Applications/Godot_mono.app/Contents/MacOS/Godot`, against `og/server` running locally with the idea's changes. For the recording only, switch `host` in `GodotGameClient.cs` to `localhost`, and switch it back afterwards.
2. **Record the feature** while `artschi-cli` triggers it. If something cannot be triggered for real, simulate it and label it as simulated in the picture.
3. **Make a GIF** with `ffmpeg` and save it in the idea's folder as `proof/<slug>.gif`. Keep the file small, below 5 MB: only the seconds and the part of the picture that matter, few frames per second, a reduced size and palette.
4. **Look at frames of the GIF** and check that every visible part of the idea can be recognised. If not, record again.

Reply with the path of the GIF and what is simulated in it, if anything.
