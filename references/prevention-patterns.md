# Prevention patterns

Use these patterns selectively; they are controls, not a checklist to apply mechanically.

## Goal alignment

Before consequential work, restate the goal, constraints, success criteria, non-goals, and definition of done. When the user changes direction, establish a new baseline explicitly instead of silently merging it with the old one.

## Assumption and uncertainty control

Record assumptions that affect architecture, scope, data, or acceptance. Verify high-impact assumptions before implementation. When evidence is missing or conflicting, pause for clarification or state a bounded assumption and its consequence.

## Checkpoints

Use checkpoints before difficult-to-reverse actions and after major changes in direction. A useful checkpoint asks: “Does this still satisfy the original outcome and constraints?”

## Durable context

Move reusable constraints, architecture decisions, operating rules, and other costly-to-reconstruct knowledge into an authoritative project source. Keep one-off hypotheses, temporary investigation notes, and session-specific details in the conversation unless they become durable knowledge.

## Session decomposition

Split a task when distinct phases need different evidence or success criteria. Possible handoffs are:

`planning → implementation → testing → review`

or:

`investigation → diagnosis → proposal → execution → validation`

A handoff should carry the confirmed goal, constraints, decisions, open questions, evidence, and definition of done.

## Recovery

When context quality has degraded or the conceptual model is unstable, stop patching, summarise the confirmed state, and start a fresh session with a concise handoff. This is useful when it reduces ambiguity, not simply because a conversation is long.
