# Working in this repo

This repo holds agent skills. Each skill is a folder with a `SKILL.md`, grouped into buckets under `skills/`:

- `learning/`: skills that help me understand, not just get answers.
- `thinking/`: deciding and challenging ideas.
- `engineering/`: daily code work.
- `open-source/`: contributing to repos I don't own.
- `writing/`: prose for people and for agents.
- `workflow/`: moving context between sessions and agents.

## Adding or changing a skill

1. Read `skills/writing/writing-for-agents/SKILL.md` before writing a skill. It explains descriptions, steps, and what to cut.
2. Put the skill at `skills/<bucket>/<skill-name>/SKILL.md`. The frontmatter `name` must equal the folder name, and names are unique across buckets.
3. Start the `description` with "Use when", followed by the situations that should load it. Leave the summary of what it does to the body. The description is always in context, so keep it to one sentence.
4. Set `disable-model-invocation: true` when only I should start the skill by typing its name (for example, `teach`).
5. Add the skill to `skills/workflow/skills-router/ROUTING.md`: a line in the flow for the stage where it fits, and a line of trigger phrases. Then add it to the bucket's list in `README.md` (linked to its `SKILL.md`) and to the `skills` array in `.claude-plugin/plugin.json`.
6. Run `bash scripts/check-skills.sh`. It must print `OK`. If you changed a manifest and the `claude` CLI is installed, also run `claude plugin validate .`.

Supporting files (templates, formats, scripts) go next to `SKILL.md` in the same folder and are linked from it with a relative path.

## Writing rules

- Follow `skills/writing/technical-writing/SKILL.md` for all prose, including skills.
- No em dashes. Rewrite the sentence with a period, comma, colon, or parentheses.
- Write steps the agent can check: each step ends on a condition that says it is done.
- Say what to do, not what to avoid, unless it is a hard guardrail.

## Skills adapted from other repos

Keep the attribution line at the bottom of the skill and the entry in `THIRD_PARTY_NOTICES.md`. Both are required by the MIT licenses of the sources.
