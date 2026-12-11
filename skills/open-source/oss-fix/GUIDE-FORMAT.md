# Review guide format

The guide is for the user, not the maintainers. It should let someone who wasn't watching review the change properly. They should understand the problem, every line of the fix, why it was done this way, and the project rules it follows, well enough to answer a maintainer's questions on their own.

Write it with the `technical-writing` rules, in plain words. Define every project-specific term the first time it appears. Use real file paths with line numbers, and real commands with their real output. Keep it as short as full context allows: usually one to three screens.

## Template

```markdown
# <owner/repo>#<number>: <issue title>

Issue: <URL> · Branch: `<branch>` in `<clone path>` · Written: <date>

## In short

<Three sentences: what was broken, what caused it, what the fix does.>

## The problem

<What a user of the project saw, in plain words. Quote the issue where it helps. Then the repro command and its failing output.>

## How this part of the project works

<Only the parts the fix touches. A short call tree or file tree with real paths, and a sentence on each piece. Enough that the cause makes sense.>

## The cause

<Why the bug happens, pointing at the exact lines. Say how you confirmed it, for example "Changing X made the repro pass, so Y was the cause".>

## The fix, file by file

### `<path>`

<What changed and why, line by line for anything non-obvious. A short diff excerpt if it helps.>

## Why this fix and not another

- **<Other approach>:** <why it wasn't chosen: too big, changes public behavior, against project style, and so on.>

## Project rules I followed

| Rule | Where it comes from | What I did |
|---|---|---|
| <Commit format, DCO, tests required, changelog, AI disclosure, code style...> | <file or merged PR> | <how this change follows it> |

## How it was tested

<Every command run, and its result. Before and after for the repro. Note any check that was already failing on the default branch.>

## Review checklist

- [ ] <The riskiest line or assumption to look at, and why>
- [ ] <Any behavior change a user of the project could notice>
- [ ] <Anything that depends on platform, version, or config>

## Questions a maintainer might ask

- **<Question>** <Answer, with the file or test that backs it up.>

## Words to know

- **<term>:** <one-line definition>

## Not verified

- <Anything assumed and not checked. If this is empty, say so.>

## Possible follow-ups (not in this PR)

- <Cleanups or related bugs noticed, left out to keep the PR small.>
```

Drop "Words to know" or "Possible follow-ups" if they would be empty. Keep every other section.
