---
name: deslop
description: Use when the user asks to deslop, clean up, or make text sound less AI-written, or to review a PR, doc, or message for machine-sounding writing.
---

# Deslop

Find the parts of a piece of text that sound machine-written and rewrite them, keeping the author's meaning and voice. The rules are in the `technical-writing` skill. Load it first and apply it.

## 1. Get the text

Use the text, file, or PR the user names. For a PR, read its body with `gh pr view <number> --json body`. If the text describes code, read the code too, so rewrites stay accurate.

## 2. Mark the problems

Go through every sentence. Flag each one that has any of these:

- **AI vocabulary:** leverage, utilize, robust, seamless, comprehensive, enhance, streamline, facilitate, ensure, delve, crucial, pivotal.
- **Filler:** "This PR introduces...", "It's important to note that...", "In order to".
- **Hedging stacks:** "may potentially help to".
- **Vague claims:** "significantly faster", "improves performance", with no number or example.
- **Formatting tells:** bold phrases scattered through prose, emoji headers, lists of three where one item would do, a closing summary that repeats the top.
- **Wrong names:** a synonym where the code has a real name for the thing.
- **Flat rhythm:** every sentence the same length and shape.

Leave sentences that are already fine alone. Not every sentence needs a change.

## 3. Rewrite

Rewrite only the flagged parts. Keep facts, meaning, and the author's tone. If a vague claim needs a number you don't have, leave a placeholder like `<N ms>` and point it out instead of inventing one.

## 4. Show the changes

Give the full rewritten text, ready to paste. Then list the biggest changes, up to five, as before and after pairs with a few words on why:

> - "This PR leverages a robust caching layer to significantly enhance performance" → "Cache rendered pages for 60 seconds. Page loads drop from 900 ms to 120 ms." (Vague claim and AI vocabulary; used the numbers from the benchmark in the PR.)

End with the word count before and after. If the user wants, apply the rewrite to the file or PR.
