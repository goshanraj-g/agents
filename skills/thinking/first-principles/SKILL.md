---
name: first-principles
description: Use when the user asks to think from first principles, asks "why is it done this way", or wants to understand a problem from the ground up instead of copying the usual answer.
---

# First principles

Break a problem down to the facts that must be true, then build an answer back up from them. The point is understanding why, not just picking what. Keep it short: a page, not an essay.

## 1. State the goal

Write in one sentence what the user is trying to achieve, in terms of the result, not the method. "Make page loads under 1 second for users in Asia", not "add a CDN". Confirm it with the user if it's unclear.

## 2. Split facts from habits

List what everyone usually assumes about this problem. Sort each item into one of three groups:

- **Fact:** physics, math, a hard limit, a measured number. ("Light takes about 100 ms to round-trip Tokyo to Virginia.")
- **Constraint:** true for this user right now, but chosen. ("We only have one server." "The team knows Python.")
- **Habit:** done because others do it. ("Everyone uses Redis for this.")

Check facts where you can: run a measurement, read a spec, look up the number. Mark anything you couldn't check as unverified.

## 3. Rebuild from the facts

Ignore the habits for a moment. Using only facts and real constraints, ask: what is the simplest thing that achieves the goal? Write it out in a few steps.

Then compare with the usual answer:

- If they match, good. Now the user knows why the usual answer works, which is the real win.
- If they differ, say what the usual answer assumes that isn't true here.

## 4. Teach the key fact

End with the one fact that decided the answer, in a sentence the user could repeat to someone else. Ask them one question that applies it to a slightly different situation, to check it landed.

If the result is a choice between options, hand it to the `decide` skill.
