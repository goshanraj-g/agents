---
name: challenge
description: Use when the user asks "is this worth building", "poke holes in this", or wants an idea or feature pushed back on before any code is written.
---

# Challenge

Push back on an idea before it gets built. Understand the problem first, question the premises, then suggest the simplest version worth trying. Write no code in this skill.

## 1. Get the context

If this is about a repo, read `README.md`, `CLAUDE.md` or `AGENTS.md`, and recent `git log` first. Find what already exists that partly solves the problem.

Then ask one question: **what's the goal?** Shipping something people use, learning a technology, or having fun. The goal changes how hard you push. For learning or fun, keep it light and keep the excitement. For a product, push hard on whether anyone needs it.

## 2. Challenge the premises

Write the premises you think the idea rests on as a numbered list, and ask the user if they hold:

> Here's what I think this idea assumes:
> 1. <premise>
> 2. <premise>
> 3. <premise>
>
> Do these hold, or should we rethink any?

Check each premise against these questions:

- **Is this the right problem?** Could a different framing give a much simpler or bigger result?
- **What happens if we do nothing?** Is the pain real today, or hypothetical?
- **What already exists?** In this codebase, in the user's tools, or as an existing product. Search before building.
- **Is this the smallest version?** Are we building a platform before proving a feature?

If the user pushes back, update the premises and confirm again. Ask one question at a time and wait for the answer.

## 3. Offer two or three approaches

For each approach: what it is, what it costs, and what it leaves out. Always include the smallest version that could be useful this week. Recommend one, and say why.

For a fun or learning project, also offer the most exciting version: what would make someone say "whoa" when they see it.

Wait for the user to pick.

## 4. Close with one concrete next step

End with:

- **Build first:** the smallest slice to build, in one or two sentences.
- **Success looks like:** a test that can be checked, with a date or a number ("5 friends use it twice in the first week").
- **Kill it if:** the signal that means stop.

If the user wants, write this up as a one-page design note. The `grill-me` skill can then stress-test the details.

Inspired by gstack's `/office-hours` skill by Garry Tan (MIT). See `THIRD_PARTY_NOTICES.md`.
