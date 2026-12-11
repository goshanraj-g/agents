---
name: tour
description: Use when the user is new to a codebase or folder and asks for a tour, an overview, "how does this work", or "where do I start".
---

# Tour

Give the user a guided walk through an unfamiliar codebase, so that afterward they can find their way around alone. Aim for a mental map, not a file listing.

## 1. Look before talking

Read, in this order, and stop when you have the picture:

1. `README.md`, `AGENTS.md` or `CLAUDE.md`, and any `docs/` index.
2. The manifest (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`) for the language, scripts, and main dependencies.
3. The top two levels of the folder tree.
4. The entry points: `main`, the server start, the CLI command, the route table, or the app root.
5. `git log --oneline -20` to see what's actively changing.

Then follow one real request or command from entry point to result, reading each file on the path. This trace is the core of the tour.

## 2. Ask one question

Ask why they're here: fixing a bug, adding a feature, reviewing, or just learning. Point the tour at that. If they already said, skip the question.

## 3. Give the tour

Keep it to one screen.

- **What it is:** one or two sentences, in plain words.
- **The map:** a short tree of the folders that matter, one comment each. Leave out the rest.
  ```text
  src/
  ├── routes/     # HTTP handlers, one file per resource
  ├── services/   # business logic; routes call these
  └── db/         # queries and migrations
  ```
- **One trip through the code:** the trace from step 1 as a call tree with real file paths, so the user can open each one.
- **Words to know:** up to five project-specific terms, each defined in one line.
- **Where to start:** for their goal, the first file to open and what to look for in it.
- **How to run it:** the real commands from the manifest or README to install, run, and test.

Only include what you actually read. If you are guessing about a part you didn't open, say so.

## 4. Check the map stuck

Ask three short questions, one at a time, each answerable from the tour. For example: "A request to `/users/3` comes in. Which file handles it first?" Give a hint on a miss, as in the `quiz-me` skill.

Offer to save the tour as `docs/TOUR.md` if the repo lacks one, so the next person gets it too.
