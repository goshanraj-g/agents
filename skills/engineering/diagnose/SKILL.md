---
name: diagnose
description: Use when the user says "debug this" or "diagnose", or reports something broken, throwing, failing, flaky, or slow.
---

# Diagnose

Find the real cause of a bug before fixing it. The whole skill rests on one thing: a command that goes **red** on this exact bug. With that, the cause always falls out. Without it, you are guessing.

Redact secrets in everything you show. Write `<REDACTED>` in their place, and keep credentials in environment variables.

## 1. Build a red loop

Spend most of your effort here. Try these, roughly in order:

1. A failing test at whatever level reaches the bug (unit, integration, end-to-end).
2. A `curl` or HTTP script against the running dev server.
3. A CLI run with a fixture input, diffed against known-good output.
4. A headless browser script (Playwright) that asserts on the page, console, or network.
5. A captured request or event replayed through the code path on its own.
6. A throwaway harness that calls the broken function with the minimum setup.
7. A loop of 1,000 random inputs, for "sometimes wrong" bugs.
8. `git bisect run` with a check script, when the bug appeared between two known versions.

Then tighten it: make it faster, make it assert the exact symptom (not "didn't crash"), and make it deterministic (pin time, seed randomness, stub the network). For flaky bugs, raise the failure rate until it fails often enough to work with: loop it, run it in parallel, add stress.

**Done when** you can name one command you have already run, that drives the real code path, asserts the user's exact symptom, gives the same answer every run, and takes seconds. Show it and its output.

If you can't build one, stop and say what you tried. Ask the user for access to where it reproduces, a captured log or HAR file, or permission to add temporary logging. Don't move on to theories without a loop.

## 2. Reproduce and shrink

Run the loop and confirm it shows the bug the user described, not a nearby different failure. Then remove inputs, config, and steps one at a time, rerunning after each cut, until every remaining piece is needed for it to fail.

## 3. List hypotheses before testing any

Write 3 to 5 ranked causes. Each one must make a prediction: "If X is the cause, then changing Y makes the bug go away." A cause without a prediction is a hunch; sharpen it or drop it.

Show the list to the user. They often know something that reorders it instantly ("we deployed a change to #3 yesterday"). If they are away, carry on with your ranking.

## 4. Test one variable at a time

Each probe tests one prediction. Prefer a debugger breakpoint over logs. If you add logs, tag every line with one prefix like `[DEBUG-a4f2]` so you can remove them all with one search. For slowness, measure a baseline first, then bisect; logs rarely find performance bugs.

## 5. Fix with a regression test

Turn the shrunk repro into a failing test, watch it fail, fix the code, and watch it pass. Then rerun the original loop from step 1.

If no test can reach the real bug pattern (for example, the bug needs two callers but the only test seam has one), say so. That is a design problem worth raising, not something to paper over with a shallow test.

## 6. Clean up and explain

Before calling it done:

- [ ] The original loop is green.
- [ ] The regression test passes, or the missing seam is written down.
- [ ] No `[DEBUG-` lines remain.
- [ ] Throwaway scripts are deleted.

Finish with a short root-cause note for the commit or PR: what broke, why, and which hypothesis was right. Write it so the user learns the pattern, not just the fix. If they want to go deeper, offer the `quiz-me` skill on it.

Adapted from Matt Pocock's `diagnosing-bugs` skill (MIT). See `THIRD_PARTY_NOTICES.md`.
