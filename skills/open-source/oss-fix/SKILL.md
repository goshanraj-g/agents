---
name: oss-fix
description: Use when the user wants to fix an issue or bug in an open source repo they don't own, or says "oss-fix" with an issue link.
argument-hint: "Issue URL, or owner/repo#number"
---

# OSS fix

Take an issue in someone else's project from link to a ready PR draft. Work the way the project works, make the smallest fix that solves the issue, and leave the user a guide that lets them review every change and defend it to a maintainer.

Nothing leaves this machine without the user's yes: no push, no PR, no issue comment.

## 1. Check the issue is still open to take

Read the issue and every comment with `gh issue view <n> --repo <owner/repo> --comments`. Then check:

- **Already taken?** Look for an assignee, a "I'm working on this" comment, or a linked PR (`gh pr list --repo <owner/repo> --search "<n>" --state all`).
- **Still wanted?** Look for a maintainer comment saying "won't fix", "needs design", or "blocked".
- **Alive?** Look for merged PRs in the last few months (`gh pr list --repo <owner/repo> --state merged -L 10`).

If any check fails, stop and tell the user what you found. If the issue is unclear, draft a question for the maintainers and show it to the user instead of guessing.

**Done when** the issue is open, unclaimed, wanted, and you can restate it in two sentences.

## 2. Set up the clone

Clone into `~/oss/<repo>` unless the user names another place or a clone exists. If it exists, fetch and branch from the latest default branch. Create a branch named like the project's own branches, or `fix/<issue-number>-<slug>` if there is no pattern.

Fork only when it's time to push, in step 8.

## 3. Learn the conventions

Read these before touching code, and note each convention with the file it came from. They go into the guide.

- `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `.github/PULL_REQUEST_TEMPLATE*`, and any `docs/contributing` page.
- **AI policy.** Search CONTRIBUTING and the README for "AI", "LLM", "Copilot", or "generated". Some projects ban AI-written PRs or require you to disclose them. If the project bans them, stop and tell the user.
- **Sign-off or CLA.** Look for DCO (`Signed-off-by` in `git log`) or a CLA bot in recent PRs.
- **Real checks.** Read `.github/workflows/` (or other CI config) for the exact lint, format, type check, and test commands. These beat what the README says.
- **Style.** Read the formatter and linter config, and two or three files next to the code you'll change.
- **What gets merged.** Read two or three recently merged PRs: their size, commit messages, whether they add tests and changelog entries, and what reviewers asked for.

**Done when** you know the commands to run, the commit format, and whether the project needs tests, a changelog entry, sign-off, or AI disclosure.

## 4. Reproduce the bug

Use the `diagnose` skill's first step: build one command that fails on this exact bug, using the project's own test setup where possible. Run it and keep its output for the guide.

For a feature request or docs issue, write down instead what "done" looks like and how you'll check it.

## 5. Make the smallest fix

- Change only what the issue needs. Leave nearby cleanups, renames, and refactors out of the PR, even good ones. List them in the guide as possible follow-ups.
- Match the code around you: naming, error handling, comments, and patterns, even where you'd do it differently.
- Add a test in the style of the project's existing tests, if the project tests this kind of code.
- Add a changelog entry or docs update if recent merged PRs do.

Then run every CI command you found in step 3, plus the repro from step 4. All must pass. If a check was already failing on the default branch before your change, say so in the guide rather than fixing it here.

## 6. Commit

Follow the `commit` skill, in the project's commit format. Add `Signed-off-by` (`git commit -s`) if the project uses DCO. One commit unless recent merged PRs show otherwise.

## 7. Draft the PR and write the guide

Draft the PR body using the project's template, or the `pr` skill if there is none. Link the issue the way the project does ("Fixes #123"). Add AI disclosure if the project requires it. Don't send anything yet.

Then write the review guide, following [GUIDE-FORMAT.md](./GUIDE-FORMAT.md). Save it to `~/oss/guides/<owner>-<repo>-<issue>.md`, outside the clone so it can never be committed.

**Done when** every section of the guide is filled from what you actually read and ran, and the "Not verified" section lists anything you didn't check.

## 8. Hand over and stop

Tell the user:

- The guide's path, and that they should read it before anything is sent. A maintainer will ask questions about the PR, and the user needs to be able to answer them without you.
- A three-line summary: the cause, the fix, and how it was tested.
- An offer to run the `quiz-me` skill on the fix.

Then ask, as separate yes or no questions, before each outward step: fork and push the branch, open the PR (as a draft unless the user says otherwise), and post any issue comment. When pushing, use `gh repo fork --remote` so the branch goes to the user's fork, never to upstream.
