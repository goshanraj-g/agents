---
name: grill-me
description: Use when the user says "grill me" or wants a plan, design, or decision stress-tested by relentless questions before anything gets built.
---

# Grill me

Interview the user until you both share one understanding of the plan. Build nothing until they confirm it.

## Map the plan as a design tree

Every decision branches into the decisions that depend on it. The **frontier** is every open decision whose prerequisites are already settled: the questions you can ask now without guessing at answers you haven't heard.

## Ask in rounds

Ask the whole frontier in one round. Number each question, give your recommended answer, and word the question so "yes" accepts it:

```
**Q1. <short title>**
<the question, with the options if there are a few>

> Recommended: <your answer, and the one reason that decides it>

---

**Q2. <short title>**
...
```

Then stop and wait. After the user answers, recompute the frontier and ask the next round. A question that depends on another question still open this round belongs in a later round.

Keep each round to five questions or fewer. If the frontier is bigger, ask the five whose answers unblock the most.

## Look up facts, ask for decisions

Finding facts is your job. If a question needs a fact from the code, the docs, or the web, look it up first (use a subagent with a fresh context for anything slow) and put the fact in the question. Never ask the user something you could check.

Decisions belong to the user. Put each one to them, even when you are sure of your recommendation.

## Push on weak answers

"It depends", "probably", and "we'll figure it out later" are open branches, not answers. Ask what it depends on. If the user chooses to defer a decision on purpose, record it as deferred and move on.

When an answer contradicts an earlier one, quote both and ask which one holds.

## Finish

You are done when the frontier is empty: every branch visited, every fact looked up, nothing silently assumed. Then write a short summary:

- **Decided:** each decision, one line each.
- **Deferred:** what was left open on purpose, and what would trigger revisiting it.
- **Assumptions:** anything you are still assuming. If this list is not empty, you are not done.

Ask the user to confirm the summary before acting on it.
