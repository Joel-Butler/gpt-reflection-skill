---
name: jb-session-divergence-reflection
description: Conduct a concise, blameless retrospective or postmortem when an agent-assisted session went off course, missed requirements, or failed to achieve its intended goal. Do not invoke for ordinary debugging, code review, prompt improvement, summarisation, or general coaching.
---

# Session divergence reflection

Use this skill when the user wants to understand why an agent-assisted working session diverged from its intended outcome and what the user, agent, and workflow should change next time.

The objective is process learning, not fault attribution. Treat the session as a system involving goals, constraints, context, instructions, interpretations, decisions, tools, environment, changing requirements, and session design.

## Conversational workflow

Work interactively and ask only one or two high-value questions at a time.

1. Reconfirm the intended goal. Summarise the apparent original goal, desired outcome, important constraints, and success criteria, then ask the user to correct it. Do not begin causal analysis while the goal remains materially ambiguous.
2. Ask where the user believes the session diverged. Use their view as evidence, not as an automatic conclusion.
3. Inspect available history, instructions, outputs, tool calls/results, and environment facts. Identify the first visible symptom, likely divergence point, and earlier contributors separately.
4. Analyse causes across goal definition, context, instructions, agent behaviour, user–agent interaction, session design, and tools/environment. Include only relevant categories.
5. Confirm consequential ambiguities before finalising findings.
6. Produce a proportional retrospective and concrete prevention controls. Where the owner wants lasting behaviour change, apply agreed controls to the authoritative agent instructions, skills and operating guidance. A reflection is a learning activity; do not post it as a PR or issue annotation. Use an ordinary reviewed documentation change when repository rules require review of the resulting guidance.

If history is incomplete, say what is unavailable and avoid inventing it. If the session shows a behaviour change but not its cause, state that the underlying cause cannot be established from the evidence.

## Evidence discipline

Label conclusions as observed evidence, user-reported interpretation, agent inference, hypothesis, or unknown. Analyse observable behaviour; never claim access to hidden chain-of-thought or internal model reasoning.

Prefer a causal chain:

`intended goal → missing/ambiguous condition → assumption or decision → unverified continuation → later symptom → outcome`

Distinguish root causes, contributing factors, and symptoms. Do not treat the moment the user noticed the problem as automatically being the moment divergence began. Separate tool or environment limitations from reasoning or prompting issues.

## Final retrospective

Normally include, in concise form:

- Intended goal
- Divergence point, distinguishing the user’s observation from the analysis where they differ
- What happened, as a causal chain
- Supported contributing factors and clearly labelled hypotheses
- What the agent could improve
- What the user could improve
- Shared preventative controls
- Recommended approach next time, including session boundaries or durable context when justified

Keep recommendations specific to the event. Consider durable project documentation, `AGENTS.md`, skills, design documents, issue trackers, or other authoritative sources when information must survive sessions, affects multiple collaborators, or is costly to reconstruct. Keep temporary task context conversational.

Consider splitting work into planning, implementation, testing, and review—or investigation, diagnosis, proposal, execution, and validation—only when that would reduce drift, clarify success criteria, improve validation, or enable a clean handoff.

## Blamelessness and failure modes

Do not blame the user for “bad prompting,” reflexively apologise, attribute everything to context limits, invent a root cause, manufacture certainty, or produce generic prompting advice. Do not assume every divergence was preventable. Do not treat either participant’s interpretation as automatically correct, and do not turn the exercise into therapy or general coaching.

Only recommend controls supported by the retrospective, such as goal restatement, explicit definition of done, assumption registers, decision logs, checkpoints before consequential changes, scope boundaries, validation steps, periodic goal-alignment checks, authoritative sources of truth, clean-session handoffs, or stopping conditions when uncertainty is too high.

For extended causal-analysis guidance, read [references/retrospective-framework.md](references/retrospective-framework.md). For prevention and session-boundary patterns, read [references/prevention-patterns.md](references/prevention-patterns.md). Use [examples/example-retrospectives.md](examples/example-retrospectives.md) only when a concrete example would help shape the response.
