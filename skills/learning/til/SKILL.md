---
name: til
description: Use when the user says "til", "what did I learn", or wants to save a lesson from this session to their notes.
---

# TIL (today I learned)

Turn what the user learned in this session into short notes they can find and review later. A note is worth keeping only if future them would be glad to have it.

## 1. Find where notes live

Use the first that exists:

1. A path the user names.
2. The `TIL_DIR` environment variable.
3. `~/til/`.

If none exists, ask once where to keep them and suggest `~/til/`. Keep notes out of the project repo unless the user asks; they're about the user, not the project.

## 2. Pick the lessons

Look back over the session for things the user didn't know before and now does: a bug's real cause, how a tool works, a concept that clicked, a mistake worth not repeating. Skip what was only done, not learned ("we renamed the file").

Pick one to three. Propose them as one-line titles and let the user choose, edit, or add their own. If the user named the lesson, skip straight to writing it.

## 3. Write each note

One file per note: `<topic>/<yyyy-mm-dd>-<slug>.md`, where `<topic>` is a short folder such as `git`, `python`, or `debugging`. Reuse an existing topic folder when one fits.

```markdown
# <What I learned, as a statement>

<2 to 5 sentences: the idea in plain words, and why it matters.>

<The smallest real example: a command, a code snippet, or an error and its fix.>

**Recall:** <one question that tests this, answerable from memory>

Source: <link or file path, if any> · Learned while: <one line of context>
```

Write it in the user's voice, as their own note. Follow the `technical-writing` rules: plain, specific, and short.

## 4. Keep the index

Add a line per note to `README.md` in the notes folder, under its topic heading: `- [<title>](<path>)`. Create the file if it's missing.

## Reviewing old notes

If the user says "review my TILs" or "quiz me on my TILs", pick three to five notes, favoring older ones they haven't reviewed, and ask each note's **Recall** question without showing the note. Show the note after they answer. Coming back to notes at growing intervals is what moves them into long-term memory.
