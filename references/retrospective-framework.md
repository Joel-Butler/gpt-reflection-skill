# Retrospective framework

Use this reference when the session needs more than a simple, obvious explanation.

## Evidence ledger

Organise material into four buckets:

| Type | Meaning | Example wording |
| --- | --- | --- |
| Observed | Directly present in the available transcript, artifact, tool result, or environment | “The agent changed the data model before confirming the required fields.” |
| Reported | The user’s account of intent or experience | “You recall the goal changing after the first prototype.” |
| Inferred | A conclusion supported by multiple observations | “The correction was treated as a local edit rather than a direction change.” |
| Hypothesis/unknown | Plausible but not established | “A stale assumption may have influenced the later edits; the history does not prove it.” |

Do not fill an unknown bucket merely to make the retrospective look complete.

## Causal analysis prompts

Select only the prompts that fit the evidence.

### Goal definition

- Was the desired outcome explicit?
- Were constraints and definition-of-done criteria stated?
- Did the goal materially change without a new baseline?
- Was the task too broad or heterogeneous for one session?

### Context and instructions

- Was essential context absent, stale, contradictory, or overloaded?
- Was relevant context available but overlooked?
- Did later context unintentionally override earlier requirements?
- Were instructions ambiguous, conflicting, or interpreted at the wrong scope?
- Was temporary conversation context carrying durable project knowledge?

### Agent behaviour

- Was an assumption made without verification?
- Did the agent continue despite rising uncertainty or failed attempts?
- Did it optimise for the latest local request while losing the overall goal?
- Did it expand scope, miss a contradiction, fail to checkpoint, or hide a limitation?
- Did it patch a failing approach rather than reassess the model of the problem?

### Interaction and session design

- Were there useful checkpoints or explicit restatements?
- Did a correction signal a direction change but get handled as a local edit?
- Did incremental requests accumulate into a different goal?
- Would separate planning, execution, validation, or review sessions have reduced risk?
- Had the context become difficult to reason about reliably?

### Tools and environment

- Did a tool fail, return incomplete information, or lack required access?
- Was a capability assumed that was not available?
- Did files, applications, repositories, APIs, permissions, or environment state change?

## Synthesis

Write the shortest chain that explains the outcome, for example:

`constraint not surfaced → agent chose a reasonable but wrong default → no confirmation checkpoint → implementation accumulated around that default → user correction was applied locally → output solved the wrong conceptual problem`

Call out alternative explanations only when they would change the prevention advice. Mark confidence explicitly when useful: high for direct evidence, medium for a supported inference, low for a hypothesis.
