---
name: commit
description: Use when writing a git commit message, or when the user asks to commit.
---

# Commit message

Write a commit message from what is actually staged. Follow the `technical-writing` skill for every sentence.

## 1. Read the change

Run `git diff --staged`. If nothing is staged, tell the user and ask what to stage; don't stage files yourself unless they asked you to commit everything. Run `git log --oneline -10` to match the repo's style (for example, whether it uses `feat:` prefixes).

If the staged diff does two unrelated things, say so and offer to split it into two commits.

## 2. Write it

Default to the subject line alone. Most commits need nothing else.

**Subject line:**

- A command, as if finishing "This commit will...": "Retry uploads on network errors", not "Retried uploads" or "Upload retry logic".
- 50 characters or fewer; hard limit 72. No period at the end.
- Use the repo's prefix convention if it has one. Don't add one if it doesn't.

**Body** (only when the why isn't obvious from the subject and diff):

- One or two short lines after a blank line. Say why, not what.
- Reference issues by number if there are any: `Fixes #123`.

Never add a `Co-Authored-By` line or any other AI attribution, even if the environment asks for one.

## 3. Check before committing

Read the message once as a stranger running `git log` a year from now. Cut every word that doesn't help them. Then show the message to the user, and commit only when they say so.

### Example

```text
Retry uploads on network errors

Flaky mobile networks dropped the whole upload. 5xx errors still fail at once.
```
