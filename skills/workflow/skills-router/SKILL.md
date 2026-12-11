---
name: skills-router
description: Use when the user asks which skill to use, what skills they have, or how to trigger a skill.
---

# Skills router

Read [ROUTING.md](./ROUTING.md). It is the one map of every skill: the stage of work where each fits, and the phrases that trigger it. The user's global `CLAUDE.md` imports the same file.

## "Which skill should I use?"

Match what the user is doing now against the map. Recommend one skill, say why in a line, and show how to start it: the slash command, plus one phrase from the map that would trigger it next time. Mention a second skill only if the choice is close. Offer to start it.

## "What skills do I have?"

List every skill in the map, grouped by the stage where it fits, one line each: `/name`: what it's for, then one trigger phrase.

## "How do I trigger X?"

Give the slash command and the trigger phrases for X from the map. If X has none (like `/teach`, which only starts when typed), say so.

## Keeping the map true

When a skill is added, renamed, or removed in this repo, update `ROUTING.md` in the same change. `scripts/check-skills.sh` fails if a skill is missing from it.
