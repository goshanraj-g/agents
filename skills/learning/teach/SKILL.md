---
name: teach
description: Use when the user says "teach me" or wants to learn a topic over several sessions, with lessons, exercises, and a record of progress.
disable-model-invocation: true
argument-hint: "What do you want to learn?"
---

# Teach

The user wants to learn a topic over several sessions. Treat the current directory as their learning workspace, and keep its state in files so the next session can pick up where this one stopped.

## The workspace

Paths resolve from the directory where `/teach` was run. Only the `*-FORMAT.md` links resolve from this skill's folder.

| File | What it holds |
|---|---|
| `MISSION.md` | Why the user is learning this. Every lesson traces back to it. Format: [MISSION-FORMAT.md](./MISSION-FORMAT.md). |
| `RESOURCES.md` | Trusted sources, annotated. Format: [RESOURCES-FORMAT.md](./RESOURCES-FORMAT.md). |
| `learning-records/NNNN-slug.md` | What the user has shown they understand, and misconceptions that got corrected. Format: [LEARNING-RECORD-FORMAT.md](./LEARNING-RECORD-FORMAT.md). |
| `lessons/NNNN-slug.html` | One lesson per file. |
| `reference/*.html` | Cheat sheets and a glossary distilled from lessons. These get reread; lessons mostly don't. |
| `assets/` | Shared stylesheet and reusable widgets (quiz, diagram helpers). |
| `NOTES.md` | How the user likes to be taught. |

## Start of every session

1. Read `MISSION.md`, `NOTES.md`, and the latest learning records. If `MISSION.md` is missing or vague, stop and ask why they want to learn this. "To understand X" is not a mission. "Ship a Rust CLI my team uses" is.
2. If `RESOURCES.md` is thin, find high-trust sources first: official docs, well-known books, primary papers, maintainers' talks. Don't teach from memory when a source exists.
3. Pick the next lesson: the smallest step that is tied to the mission and just past what the learning records show they know. They should feel stretched, not lost.

## Write a lesson

A lesson is one short HTML file that gives one concrete win. It should take minutes, not an hour.

- **Knowledge first, kept easy.** Teach only what the skill needs. Difficulty while taking in new ideas wastes working memory, so make this part clear and calm. Cite a source for every claim.
- **Then practice, kept hard.** Retrieval builds long-term memory; rereading only feels like it does. End with exercises the user does from memory, with instant feedback (a quiz widget, a command to run with expected output, or a task to try then check).
- **Mix and space.** Bring back one or two questions from earlier lessons in each new lesson.
- **One primary source.** Recommend the single best thing to read or watch next.
- **Remind them to ask.** You are their teacher. Each lesson ends by inviting questions.

Build lessons from `assets/`. The first lesson earns a shared stylesheet; every later lesson links it. Make lessons clean and readable enough to print. Open the lesson for the user if you can (`start lessons/0001-x.html` on Windows, `open` on macOS).

Update `reference/` as you go. Keep the glossary current and use its terms in every lesson.

## After the user practices

- Use the `quiz-me` skill to check understanding out loud when it helps.
- Write a learning record only on evidence: they used the idea correctly, they told you what they already know, or a misconception was corrected. Covering a topic is not learning it.
- Record teaching preferences in `NOTES.md`.
- If their goal shifted, confirm with them, update `MISSION.md`, and write a learning record about the change.

## Wisdom

Some questions need people who do this for real. Give your best answer, then point to a well-moderated community (a forum, subreddit, Discord, or local group) where they can test it. If they don't want communities, drop it.

Adapted from Matt Pocock's `teach` skill (MIT). See `THIRD_PARTY_NOTICES.md`.
