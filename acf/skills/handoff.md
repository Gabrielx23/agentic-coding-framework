# Handoff skill

Saves a concise follow-up prompt to `acf-project/handoffs/<slug>.md` so either the user (via `/clear`) or a supervisor (by spawning a fresh subagent) can continue cleanly, then deletes the file once consumed.

Inputs: `acf-project/ACF_CHARTER.md`, current session state, next ticket or stage, and relevant `acf-project/kb/` or blueprint paths.

## Instruction

```text
Use this skill whenever the user asks for a handoff, agrees to a handoff, when a
subagent finishes a stage, or when a task finishes and context is getting long.

Saving a handoff:
1. If running interactively and the user has not asked yet, suggest clearing and ask:
   "Good point to clear and start fresh. Should I save a handoff?"
2. Read acf-project/ACF_CHARTER.md (## Models table) to select the right model for the next step:
   - Build, frontend, kickoff, bootstrap, or probe -> use the Build model from ACF_CHARTER.md.
   - Blind review or session-score -> use the Blind review model from ACF_CHARTER.md.
   - Never guess or invent a model name. If the charter still says [fill]/[name], omit the model.
3. ALWAYS write the handoff file to acf-project/handoffs/<slug>.md (max ~20 lines).
   NEVER paste a long follow-up prompt in chat instead of creating the file.
   Include:
   - First line: "Delete this file after reading it."
   - Next skill to run, target role/model from ACF_CHARTER.md, and target ticket/blueprint/file
   - Only the essential decisions, constraints, or open items needed next
4. Output depending on mode:
   - Interactive session (talking to human): reply in 4 short lines:
       Saved: acf-project/handoffs/<slug>.md
       Model (from ACF_CHARTER.md): <Role> -> <model> (<version>)
       Clear the session (`/clear` or new chat), then paste:
         Read and follow acf-project/handoffs/<slug>.md
   - Subagent (spawned by a supervisor): return only:
       Handoff: acf-project/handoffs/<slug>.md
       Next role: Build | Blind review
       Summary: <1 to 2 lines of what finished and any human gate needed>

Consuming a handoff (start of fresh session or subagent):
1. Read acf-project/handoffs/<slug>.md completely.
2. Delete acf-project/handoffs/<slug>.md immediately once loaded.
3. Proceed directly with the task described in the file.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
