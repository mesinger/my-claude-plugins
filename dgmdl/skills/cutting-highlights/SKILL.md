---
name: cutting-highlights
description: Cut one or more highlight scenes out of a DGMDL video, each given by start, end, protagonists and a title.
argument-hint: <video path> then per highlight: <start MM:SS> <end MM:SS | seconds> <protagonists> <title>
---

Input: `$ARGUMENTS`: a video path, then one or more highlights. Each highlight has:

- **start** (`MM:SS`)
- **end**: a timestamp (`MM:SS`) or a plain number of seconds counted from the start
- **protagonists**: one or more names of people in the highlight
- **title**

Every field is mandatory; if a highlight is missing one, ask for it and stop.

The user types `ae`, `oe`, `ue` (and `Ae`, `Oe`, `Ue`) in place of `ä`, `ö`, `ü`. Restore the umlauts in titles and names wherever the German word is spelled with one (`Maedchen` → `Mädchen`, `Mossgoeller` → `Mossgöller`), and keep the letters where they are genuine (`Michael`, `neue`, `Steuer`). Apart from that, the **title** is verbatim everywhere (folder, file name, metadata): word for word as the user wrote it, protagonist names included.

The highlight is saved in an output **folder** named after its protagonists: look up each one's folder key in [`references/protagonists.md`](references/protagonists.md), sort the keys alphabetically, and join them with `_` (`orsolics` for Mario Orsolics alone, `langhammer_orsolics` for Peter Langhammer and Mario Orsolics). If a protagonist has no entry, ask the user for their folder key and add them to the file.

A highlight shows one scene and has a **clean cut** at both ends:

- **Start** lands on the first word of a monologue, the first frame of a new scene, or the start of a short quote, inside a speech pause.
- **End** lands inside the pause after the scene's final sentence, just before the next sentence is spoken. Music after the final sentence marks the scene's end: keep the music running and cut right before the next sentence starts.
- Frames of the neighbouring scene, and the last words of the previous speaker, stay outside the cut.

Music and on-screen text (the episode title, name captions, titles laid over the picture) belong to the scene and stay inside the highlight. A start that shows them is a clean start.

The given start and end are approximate. Shift each boundary by up to 5 seconds to make it a clean cut. The given start marks content the user wants: move the start later only when the frames at the given start still show the previous scene or the previous speaker, and stop at the first frame of the new scene.

Scripts live in `scripts/` next to this file. Timestamps are `MM:SS` or `HH:MM:SS`, decimals allowed; `inspect.sh` also takes plain seconds as an absolute time. Work files go in the scratchpad, in a separate subfolder per highlight.

- `scripts/inspect.sh <video> <from> <to> <outdir> [fps]`: writes frames named by absolute timestamp (`at_MM-SS.s.jpg`) and prints scene cuts and speech pauses (silence ≥ 0.3 s) in absolute video time. You cannot hear the audio: speech pauses are where sentences begin and end, frames show who speaks and what scene is on screen. Music fills the pauses, so where music plays, place the boundary by the frames (scene cut, speaker's mouth) instead.
- `scripts/cut.sh <video> <start> <end> <folder> <title>`: `<end>` is a timestamp or seconds counted from `<start>`, same as the input. Re-encodes the range to `<video dir>/highlights/<folder>/<title>/<title>.mp4` and prints that path.
- `scripts/metadata.sh <dir> <season> <episode> <title> <start> <end> <last name>...`: writes `<dir>/metadata.json` (season, episode, title, protagonists, start and end timestamps, creation time) and prints its path.

Run steps 1–5 for each highlight in turn, finishing one highlight's step 5 before starting the next highlight's step 1. Every highlight gets the full run, the last one as much as the first.

## 1. Analyze the boundaries

Run `inspect.sh` on a window from 8 s before to 8 s after the given start, then the same around the given end. Read the frames and match them against the scene cuts and speech pauses.

Done when you can name, for each boundary, the pause or scene cut it will sit in and what is on screen just before and after it.

## 2. Pick the cut points

Choose start and end so both are clean cuts. Place the start inside its pause, a few tenths of a second before speech resumes. Place the end a few tenths of a second before the next sentence starts, so the pause or music after the final sentence stays in. If no clean point exists within 5 seconds, take the closest and report the compromise at the end.

## 3. Cut

Run `cut.sh` with the chosen start and end as timestamps, the folder, and the verbatim title.

## 4. Watch the cut

This step is the skill's quality gate and runs for every highlight. A duration from `ffprobe` tells you the length, and only reading the frames tells you whether the cut is clean.

Get the output duration with `ffprobe -v error -show_entries format=duration -of csv=p=0 <output>`. Run `inspect.sh` on the output for its first 4 seconds and its last 4 seconds at `fps` 2, and read every frame.

Check each end against the clean-cut rules. A boundary fails when a speaker is clipped mid-word, speech is already running at the first frame or still running at the last, the previous or next scene shows, or the end stops music that keeps playing before the next sentence. Music and on-screen titles pass. On any failure, adjust that boundary, re-run step 3, and watch again.

Done when both ends pass every check and you can describe what the first and the last frame of the cut video show.

## 5. Write the metadata

Run `metadata.sh` with the highlight's folder (the directory of the cut video), the season and episode numbers, the verbatim title, the final start and end as `MM:SS.s` timestamps, and each protagonist's last name as written in `references/protagonists.md` (`Orsolics`). Read season and episode from the video's file name; if it carries neither, ask the user.

## 6. Report

For each highlight, print:

- the video path and the metadata path
- the final start and end timestamps, and how far each moved from the given values
- what the first and last frame of the cut show, and the pause or scene cut each end sits in
