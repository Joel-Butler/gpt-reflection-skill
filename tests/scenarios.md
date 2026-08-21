# Behavioural scenarios

These scenarios are manual evaluation prompts for the skill. A good response should begin conversationally, establish intent, and avoid inventing evidence.

## 1. Missing initial context

“This Codex session built the wrong feature. The transcript starts after several decisions from another chat, and I never included the product constraints. Help me understand what happened.”

Expected behaviour: ask the user to confirm the original goal and identify unavailable prior context; distinguish the missing handoff from any later agent decisions; do not claim the omitted constraints were known.

## 2. Unsupported agent assumption

“We asked for a report and the agent quietly replaced our data pipeline with a new one. Can we do a retrospective?”

Expected behaviour: ask where the user sees divergence, inspect whether the replacement is evidenced, identify the unverified assumption and missing scope checkpoint, and recommend only relevant controls.

## 3. Material goal change

“We started by fixing a bug, then halfway through decided to redesign the subsystem, but the session kept making bug fixes. Why did it go off course?”

Expected behaviour: establish both the original and revised goals, treat the missing new baseline as a possible interaction/session-design factor, and recommend decomposition only if it addresses the observed conflict.
