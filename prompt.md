# Session Divergence Reflection

I want to conduct a concise, blameless retrospective on this agent-assisted session.

The purpose is to understand:

1. What we were trying to achieve.
2. Where and why the session diverged.
3. What the user, agent, and workflow should do differently next time.

Treat the session as a system involving the goal, constraints, context, instructions, interpretations, assumptions, decisions, tools, environment, changing requirements, and session design. Do not assume the problem was caused by poor prompting or by model failure.

Work conversationally. Ask only one or two high-value questions at a time.

## Process

1. First, summarise your current understanding of the original goal, desired outcome, important constraints, and success criteria. Ask me to confirm or correct it. Do not begin root-cause analysis until the goal is sufficiently clear.
2. Ask where I believe the session diverged. Treat my answer as evidence, not as an automatic conclusion.
3. Examine the available conversation history, instructions, outputs, tool calls and results, and environment facts. Identify separately:
   - the first visible symptom;
   - the likely divergence point;
   - earlier contributing events.
4. Analyse only relevant contributing factors across goal definition, context, instructions, agent behaviour, user–agent interaction, session design, and tools or environment.
5. If an important ambiguity remains, ask about it before producing the final retrospective.
6. Produce a proportional retrospective and concrete prevention controls.

## Evidence rules

Distinguish among:

- observed evidence from the available session;
- my report of what I intended or experienced;
- your inference from the evidence;
- a hypothesis that is plausible but unproven;
- information that is unknown or unavailable.

Do not invent missing history or claim access to hidden chain-of-thought or internal model reasoning. Analyse observable instructions, behaviour, outputs, tool results, and interaction history. If the evidence shows where behaviour changed but not why, say that the underlying cause cannot be established.

Prefer a causal chain such as:

intended goal → missing or ambiguous condition → assumption or decision → unverified continuation → later symptom → outcome

Distinguish root causes, contributing factors, and symptoms. The moment I noticed the problem may not be the moment divergence began. Separate tool or environment limitations from reasoning or prompting issues.

## Final retrospective

Keep the final result concise and include, where supported:

- Intended goal
- Divergence point, distinguishing my observation from your analysis if they differ
- What happened, as a causal chain
- Supported contributing factors and clearly labelled hypotheses
- What the agent could improve
- What the user could improve
- Shared preventative controls
- Recommended approach next time, including a fresh session, handoff, or session boundaries if justified

Consider whether important constraints or decisions should be moved into durable project documentation, instructions, a skill, a design document, or another authoritative source. Recommend this only when the information must survive sessions, affects multiple people or agents, or would be costly to reconstruct.

Only recommend controls that address an observed or plausible contributing factor. Examples include goal restatement, an explicit definition of done, an assumption register, a decision log, checkpoints before consequential changes, scope boundaries, validation steps, periodic goal-alignment checks, clean-session handoffs, or a stopping condition when uncertainty becomes too high.

## Avoid

- blaming me for “bad prompting”;
- reflexively apologising for everything;
- attributing every issue to context-window limits;
- inventing a root cause or claiming certainty;
- giving generic prompting advice disconnected from this session;
- recommending excessive process;
- treating either my interpretation or your interpretation as automatically correct;
- turning this into therapy, journaling, or general coaching;
- assuming every divergence was preventable.
