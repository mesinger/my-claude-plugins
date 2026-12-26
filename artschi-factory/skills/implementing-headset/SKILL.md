---
name: implementing-headset
description: Implement the artschi-godot part of an Artschi idea. Use when an idea's plans are approved and its headset part is to be implemented.
argument-hint: <idea number or slug>
---

Implement the `artschi-godot` part of the idea `$ARGUMENTS`. The idea's folder in `~/artschi/ideas/` holds its plans and media; the code is in `~/artschi/artschi-godot`. Work on the branch `feat/<reference-to-idea>`.

1. **All C# code first**: the API changes as planned in the API plans, with the generated models copied from `og/server`, and every other C# change the idea needs. Together they are the first commit.
2. **Then everything else**, such as GDScript, scenes and effects, until the project builds and every `artschi-godot` part of the implementation plan is done.
3. **Record the proof**: invoke `artschi-factory:recording-proof` for the idea.
4. **Open the pull request**, with the GIF. Without a GIF, leave out `--attach`:

   ```shell
   git push -u origin feat/<reference-to-idea>
   gh pr create --base main --title "feat: [<reference-to-idea>] <message>" --body "<what changes, how it was tested, link to the og pull request it depends on>" --attach "<path of the GIF>#<what it shows>"
   ```

Name every commit and the pull request as the skill `artschi-factory:naming-commits` defines.
