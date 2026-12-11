---
name: quiz-me
description: Use when the user says "quiz me" or "check I understand", or wants to learn the code, concept, or change from this session instead of just accepting it.
---

# Quiz me

Check that the user understands something, by making them retrieve it. Reading an explanation feels like learning. Recalling it is what makes it stick.

## 1. Pick the target

Take it from the request. If none is named, use the most important thing from this session: the change just made, the bug just fixed, or the concept just explained. Name the target in one line before the first question.

If the user is quizzing on code, read the code first. Every question must be answerable from the real code, not from what you remember writing.

## 2. Ask one question at a time

Wait for each answer before the next question. Climb the ladder, and go up only when the user gets the current rung right:

1. **Recall:** "What does `retryWithBackoff` do when the third attempt fails?"
2. **Explain why:** "Why does it wait longer each time instead of a fixed delay?"
3. **Predict:** "If I set `maxAttempts` to 0, what happens?" Then run it or point at the line that decides it.
4. **Apply:** "Where else in this repo would the same bug show up?"
5. **Transfer:** "How would you solve this in a system without a retry library?"

Prefer open questions. Use multiple choice only for fine distinctions. When you do, make every option the same length and vary where the right one sits.

## 3. Give feedback right away

- Right: say so in a few words, then add the one detail they missed, if any.
- Partly right: say which part is right, then ask a narrower follow-up instead of giving the answer.
- Wrong: don't give the answer yet. Give one hint that points at where to look (a file, a line, a concept), and let them try again. Give the answer after the second miss, and explain the gap in their model, not just the fact.
- "I don't know": that is a good answer. Teach the smallest piece that unblocks them, then ask a question that uses it.

## 4. Close

Stop after about five questions, or sooner if the user wants. Then give:

- **Solid:** what they clearly own now.
- **Shaky:** what to revisit, with the one file or link to read.
- **Next question to try in a few days:** one question about the shaky part. Coming back to it later is what moves it into long-term memory.

If the user keeps a `learning-records/` folder (see the `teach` skill), offer to add a record for anything they now clearly understand or a misconception that got corrected.
