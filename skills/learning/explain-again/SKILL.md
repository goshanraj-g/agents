---
name: explain-again
description: Use when the user says "wait what", "I'm lost", or "explain that again" because the last answer did not land.
disable-model-invocation: true
---

# Explain again

The last message did not land. Re-pitch it from the start. Don't repeat it with small edits.

1. **Say where we are** in one or two sentences: what we were trying to do, and what just happened.
2. **Give the point first**, in one plain sentence a 15-year-old could follow. Real technical terms stay; everything around them is everyday English.
3. **Show one concrete example** from this repo or this conversation: a real file, a real value, a real command. Pick the smallest one that shows the idea.
4. **Name the one idea they need** if the explanation depends on it, and explain that idea first.
5. **Stop.** Ask which part is still unclear, or offer to go one level deeper.

Use the same name for each thing throughout. If the repo has a `GLOSSARY.md`, use its terms. Keep it under about 150 words unless the user asks for more.
