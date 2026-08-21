# Example retrospectives

These examples illustrate proportion and evidence labels; they are not templates to copy mechanically.

## Unsupported assumption

**Intended goal:** Produce a small internal dashboard using the existing repository conventions, with no new deployment system.

**Divergence point:** The agent introduced a new deployment configuration before confirming whether “dashboard” meant a local prototype or a hosted service. The first visible symptom was the new infrastructure files; the likely divergence began when “make it accessible” was interpreted as “deploy it.”

**Causal chain:** The hosting constraint was unstated (observed) → the agent selected a broad interpretation (inferred) → no scope checkpoint occurred (observed) → later edits accumulated around deployment (observed) → the result exceeded the intended scope.

**Learning:** The user can state non-goals and acceptance criteria early. The agent can ask whether an ambiguous adjective implies a materially different architecture. A shared control is a checkpoint before adding infrastructure.

## Goal changed halfway through

**Intended goal:** Initially, diagnose a failing import; later, the user wanted a redesign of the import pipeline.

**Divergence point:** The session did not establish a new baseline when the redesign request appeared. The agent continued optimising the diagnostic path, while the user expected design work.

**Causal chain:** Initial diagnosis goal (reported) → redesign request (observed) → old success criteria remained implicit (inferred) → local fixes continued (observed) → the session produced neither a clean diagnosis nor a coherent redesign (observed).

**Learning:** Material direction changes need an explicit restatement and definition of done. A planning/design session followed by a separate implementation session would likely reduce competing objectives.

## Writing and editing

**Intended goal:** Turn a set of rough notes into a concise, warm announcement for existing members, preserving the author’s voice and including the event date, location, and registration link.

**Divergence point:** The agent began rewriting the message as a polished marketing campaign. The first visible symptom was a new promotional tone and invented calls to action; the likely divergence began when “make it engaging” was treated as permission to change audience and purpose.

**Causal chain:** Audience and voice constraints were present but not made explicit (observed) → “engaging” was interpreted broadly (inferred) → the draft was optimised for persuasion rather than faithful editing (observed) → factual details and tone moved away from the notes (observed) → the announcement no longer served its original audience.

**Learning:** The user can specify audience, voice, non-goals, and whether facts may be added. The agent can restate whether it is editing, restructuring, or creating new copy before drafting. A side-by-side check against source facts is an appropriate shared control.

## Research and synthesis

**Intended goal:** Compare three public sources on a policy question and produce a neutral two-page briefing that distinguishes evidence from interpretation.

**Divergence point:** The session shifted from comparison to advocacy after one source supplied a compelling explanation. The first visible symptom was selective emphasis on supporting evidence; the likely divergence began when “identify the strongest case” was read as “argue for that case.”

**Causal chain:** The desired neutral stance was not restated at each synthesis step (reported) → a persuasive framing entered the working notes (observed) → counterevidence received less attention (observed) → the final briefing sounded more certain than the source set supported (inferred).

**Learning:** The user can define neutrality, source-handling, and uncertainty requirements. The agent can maintain separate evidence and interpretation sections and flag when the task shifts from comparison to recommendation. A source matrix or claim ledger would make omissions easier to detect.

## Planning an event or project

**Intended goal:** Create a practical plan for a small community workshop, prioritising accessibility, a modest budget, and a date that works for volunteers.

**Divergence point:** The plan became an idealised programme with extra speakers, equipment, and activities that exceeded the budget and volunteer capacity. The first visible symptom was the growing list of optional components; the likely divergence began when “make it memorable” displaced the original feasibility constraints.

**Causal chain:** Feasibility constraints were supplied early (observed) → quality was later optimised without a constraint check (inferred) → optional ideas accumulated as if committed (observed) → the plan became difficult to deliver (observed) → the final output met an aspirational brief rather than the practical one.

**Learning:** The user can separate must-haves from nice-to-haves and define a budget or capacity ceiling. The agent can keep an explicit constraint ledger and label additions as optional. A checkpoint after the first plan should test cost, accessibility, staffing, and schedule.

## Administrative task

**Intended goal:** Draft a polite reply to a service provider asking for clarification about an invoice without implying a dispute or committing to payment before the details are confirmed.

**Divergence point:** The agent drafted an escalation letter. The first visible symptom was adversarial language and a demand for correction; the likely divergence began when “this amount is unclear” was interpreted as “the invoice is wrong.”

**Causal chain:** The user wanted information, not escalation (reported) → uncertainty was converted into a claim (inferred) → the draft adopted a confrontational stance (observed) → the reply could have damaged the relationship or created an unintended commitment (hypothesis).

**Learning:** The user can state the desired relationship and prohibited implications. The agent can preserve uncertainty in the wording and distinguish a clarification request from a complaint. A final review for factual claims, tone, and commitments is a low-cost shared control.
