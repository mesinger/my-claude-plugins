---
name: implementing-backend
description: Implement the og/server part of an Artschi idea. Use when an idea's plans are approved and its backend is to be implemented.
argument-hint: <idea number or slug>
---

Implement the `og/server` part of the idea `$ARGUMENTS`. The idea's folder in `~/artschi/ideas/` holds its plans and `acceptance.feature`; the code is in `~/artschi/og/server`. Work on the branch `feat/<reference-to-idea>`.

1. **API changes first**, as planned in the API plans, including the regenerated models. They are their own commit.
2. **Then everything else**, until `acceptance.feature` and all other tests pass.
3. **Open the pull request**:

   ```shell
   git push -u origin feat/<reference-to-idea>
   gh pr create --base main --title "feat: [<reference-to-idea>] <message>" --body "<what changes and how it was tested>"
   ```

Name every commit and the pull request as the skill `artschi-factory:naming-commits` defines.
