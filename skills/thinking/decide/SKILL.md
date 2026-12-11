---
name: decide
description: Use when the user is stuck choosing between options, asks "should I X or Y", or wants help making a decision without a long analysis.
---

# Decide

Help the user make one decision quickly and well. Keep it light. Most decisions need a clear frame and a recommendation, not a report.

## 1. Sort the decision by how reversible it is

Ask yourself one question first: **if this turns out wrong, how hard is it to undo?**

- **Two-way door** (easy to undo: a library choice behind an interface, a name, a UI layout, trying a tool for a week). Decide fast. Recommend one option, say what would make you switch, and stop. Spend at most a few minutes.
- **One-way door** (hard to undo: a public API, a data migration, deleting data, a job offer, a big purchase, anything that tells other people "we're doing this"). Slow down and do steps 2 to 5.

If you can't tell, ask the user. Many one-way doors can be turned into two-way doors (a feature flag, a trial period, a reversible migration). Say so when you see one.

## 2. Find what actually matters

Ask at most three short questions, one at a time, and only if the answer would change your recommendation. Good ones:

- What happens if you do nothing?
- What would make you regret each option a year from now?
- Which one thing must the choice get right? (Speed, cost, learning, safety, keeping options open.)

Look up any fact you can check yourself (docs, code, prices) instead of asking.

## 3. Lay out the options

Two or three options. Include "do nothing" or "wait" if it is real. For each, one line on what it is and one line on its main cost. Use a table only if there are more than two things to compare.

## 4. Recommend

Pick one. Say why in one or two sentences, tied to what the user said matters. Then say:

- **What would change my mind:** the fact or signal that would make another option better.
- **Cheapest way to test it:** a small step that gives real information before committing (a spike, a trial, asking one person).

## 5. Write it down (one-way doors only)

Offer to save a short decision record so future you remembers why:

```markdown
# <decision> (<date>)

**Chose:** <option>
**Because:** <one or two reasons>
**Rejected:** <other options, one line each on why>
**Revisit if:** <the signal from step 4>
```

In a repo, save it under `docs/decisions/NNNN-slug.md` if the user agrees.

## Keep it easy

- Never more than three options and three questions.
- If the user just wants a call, give the recommendation in the first line and the reasons after.
- If the options are close, say so. A close call means either choice is fine, so pick the one that is easier to undo.
