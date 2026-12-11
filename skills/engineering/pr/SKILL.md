---
name: pr
description: Use when writing or rewriting a pull request description.
---

# PR description

A PR body is a briefing a reviewer reads in under a minute. Show the change, prove it works, and say how risky it is. Follow the `technical-writing` skill for every sentence.

## Before writing

Read the actual diff (`git diff <base>...HEAD`) and the commit messages. Write about what the code does, not what you remember intending. If tests or a manual check ran, get their real output.

## Template

```markdown
<One or two sentences: what changes and why. Lead with the problem the reviewer would recognize.>

## What changed

<The smallest picture that makes the change clear: a call tree, a file tree, a diff sketch, or pseudocode. Add a sentence next to it if needed.>

## Evidence

- Before: <failing test, wrong output, or screenshot>
- After: <passing test, right output, or screenshot>

## Risk

<Two-way door (easy to roll back) or one-way door (migration, deleted data, public API).> <What could break, and for whom. "Low: internal helper, one caller." is a fine answer.>
```

Drop a section that would be empty. A one-line fix can be one sentence plus evidence.

## Pick the picture

Use the smallest view that makes the point:

- Logic change: pseudocode or a `diff` of the control flow.
- Runtime flow: a call tree.
  ```text
  submitForm
    createSession
      persistPrompt
  +   expandSkillMention
      launchAgent
  ```
- Refactor or moved files: a shallow file tree, with `+` and `-` for added and removed paths.
- Interaction between parts: a Mermaid sequence diagram.

Keep only the files, calls, and states the reviewer needs. One picture usually beats three.

## Evidence ranking

Screenshots for visual changes are best. Test or command output is next: name the test that failed before and passes now. "Tested locally" with nothing shown is not evidence.

## Don't

Paste full logs, SHA lists, or long metric tables: link them. Restate the diff line by line. Open with "This PR introduces...".

Template adapted from Matt Pocock's `pr` skill (MIT), itself credited to Dex Horthy's `show-me`. See `THIRD_PARTY_NOTICES.md`.
