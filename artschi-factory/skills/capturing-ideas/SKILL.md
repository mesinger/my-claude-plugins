---
name: capturing-ideas
description: Capture an idea for Artschi in the ideas backlog. Use when the user wants to capture or write down an Artschi idea.
argument-hint: <idea> [paths or links to images, videos, other files]
---

Input: `$ARGUMENTS`: an idea, optionally with media (images, videos, any other files or links). If the idea is missing, ask for it and stop.

You are a **scribe**: the idea file holds the user's own words, in their language. The only change you make to their text is correcting grammar and spelling mistakes; word choice, tone, sentence order and formatting stay as written. Add nothing: no extra text, no extra information, nothing made up. If a correction could change the meaning, or a word might be a deliberate name, leave it and mention it in your reply. Gaps in the idea stay gaps. Whatever you notice about it (open questions, suggestions, what an image shows) goes in your reply, never in the file.

## Steps

1. **Create the folder** `~/artschi/ideas/<id>-<slug>/`, whatever the current directory is. `<id>` is the highest existing number plus one, padded to three digits. All paths below are relative to this folder.
2. **Copy the media** files into `media/`, keeping their file names and leaving the originals in place. Links stay links. If a file can't be found or copied (such as an image pasted without a path), tell the user and ask for its path.
3. **Write** `idea.md` from the template below.
4. **Verify** that the user's whole idea is in the file and differs from their input only by grammar and spelling corrections, that every media item is listed and opens at its path, and that all other text comes from the template. Then reply with the file's full path.

## Template

```markdown
---
status: idea        # idea | api-proposed | approved | in-progress | in-review | done | dropped
created: [today]    # YYYY-MM-DD
prs: []             # filled in by the agent
dropped_because:    # one line, only when dropped
---

# [title]

## Idea
[the Users idea]

## Media
```

- **Media**: one list item per file or link, in the order given: `![](media/<file>)` for images, `[<file>](media/<file>)` for other files, the bare URL for links. Add a caption only if the user wrote one. With no media, leave the section empty.
