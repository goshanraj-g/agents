# Agent skills

My skills for Claude Code and other agents that read `SKILL.md` files. They lean toward learning while I build, making decisions without a long analysis, and writing that doesn't sound machine-made.

Each skill is one folder with a `SKILL.md`. The agent reads the `description` line to decide when to load it, or I call it by name with `/<skill-name>`.

## Install

The install scripts link every skill into `~/.claude/skills` (Claude Code) and `~/.agents/skills` (Codex and other agents). The links point into this repo, so `git pull` updates them. Rerun the script after adding or renaming a skill.

### macOS and Linux

```bash
./scripts/link-skills.sh
```

This uses symlinks and needs only the `bash` that ships with macOS.

### Windows

```powershell
powershell -ExecutionPolicy Bypass -File scripts/link-skills.ps1
```

This uses directory junctions, so it needs no admin rights or Developer Mode.

### Let the agent suggest skills

Add this line to `~/.claude/CLAUDE.md` (create the file if it's missing):

```text
@~/.claude/skills/skills-router/ROUTING.md
```

That imports the skill map into every session, so the agent suggests the right skill when a stage or phrase in it comes up. The same file is what `skills-router` reads when I ask which skill to use.

To install as a Claude Code plugin instead (skills then show up as `agent-skills:<name>`):

```bash
claude plugin marketplace add ./
claude plugin install agent-skills@agent-skills
```

Pick one method. Using both loads every skill twice.

## Skills

### Learning

- [grill-me](skills/learning/grill-me/SKILL.md): stress-test a plan with rounds of questions, each with a recommended answer, until nothing is assumed.
- [quiz-me](skills/learning/quiz-me/SKILL.md): check I understand the code or concept from this session, one question at a time, with hints instead of answers.
- [teach](skills/learning/teach/SKILL.md): a multi-session course in the current folder, with a mission, lessons, and records of what I've learned. Call it by hand.
- [explain-again](skills/learning/explain-again/SKILL.md): the last answer didn't land, so re-pitch it plainly with one concrete example. Call it by hand.
- [tour](skills/learning/tour/SKILL.md): a guided walk through an unfamiliar codebase, following one real request from entry point to result.
- [rubber-duck](skills/learning/rubber-duck/SKILL.md): I talk the problem through and the agent only asks questions, so I find the answer myself.
- [til](skills/learning/til/SKILL.md): save what I learned this session as short notes in `~/til/`, each with a question to test myself later.

### Thinking

- [decide](skills/thinking/decide/SKILL.md): make one decision quickly. Sort it by how easy it is to undo, then get a recommendation and what would change it.
- [challenge](skills/thinking/challenge/SKILL.md): push back on an idea before building it. Question the premises, then pick the smallest version worth trying.
- [first-principles](skills/thinking/first-principles/SKILL.md): split a problem into facts, constraints, and habits, then rebuild the answer from the facts.

### Engineering

- [diagnose](skills/engineering/diagnose/SKILL.md): debug by first building a command that fails on the bug, then testing ranked hypotheses one at a time.
- [pr](skills/engineering/pr/SKILL.md): a PR description with a picture of the change, before and after evidence, and the risk.
- [guardrails](skills/engineering/guardrails/SKILL.md): install a hook that blocks or asks before destructive commands, on macOS and Windows.

### Open source

- [oss-fix](skills/open-source/oss-fix/SKILL.md): take an issue in someone else's repo to a ready PR draft, following their rules, and write me a plain-words guide to review it before anything is sent.

### Writing

- [technical-writing](skills/writing/technical-writing/SKILL.md): rules for docs, READMEs, PRs, and commit messages that a tired engineer understands on the first read.
- [writing-for-agents](skills/writing/writing-for-agents/SKILL.md): how to write skills, `AGENTS.md`, and other documents an agent reads.
- [commit](skills/writing/commit/SKILL.md): a commit message from the staged diff: a short command as the subject, then why.
- [deslop](skills/writing/deslop/SKILL.md): find the machine-sounding parts of any text and rewrite them, with before and after.

### Workflow

- [context-handoff](skills/workflow/context-handoff/SKILL.md): brief a fresh agent on one slice of the current work.
- [skills-router](skills/workflow/skills-router/SKILL.md): which skill fits what I'm doing now, and how to trigger it. The map lives in [ROUTING.md](skills/workflow/skills-router/ROUTING.md).

## How they fit together

```text
idea ──> challenge ──> grill-me ──> decide / first-principles
                                      │
       new repo? tour ──> build ──> diagnose or rubber-duck (when it breaks)
                                      │
                       commit ──> pr ──> deslop if it reads like a robot
                                      │
                                quiz-me ──> til
```

`teach` runs on its own for longer-term topics. `explain-again` works anywhere. Ask `skills-router` when unsure.

## Pair with these plugins

These are good and maintained upstream, so I install them instead of copying them here:

- [obra/superpowers](https://github.com/obra/superpowers): brainstorming, writing and executing plans, test-driven development, verification before claiming done.
- [anthropics/skills](https://github.com/anthropics/skills): `skill-creator` for writing and testing new skills, plus document skills (`docx`, `pdf`, `xlsx`).
- [garrytan/gstack](https://github.com/garrytan/gstack): `/review`, `/qa` in a real browser, and a guard against destructive shell commands. Heavier to install; it brings its own runtime.

## Add a skill

Read [AGENTS.md](AGENTS.md) first. Then run `bash scripts/check-skills.sh` before committing.
