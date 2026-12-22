# Handoff skill

Saves a concise follow-up prompt so the user can clear or start a fresh session without losing context, then removes the prompt file once the new session consumes it.

Inputs: current session state, next ticket or stage, and relevant `acf-project/kb/` or blueprint paths.

## Instruction

```text
Use this skill whenever a task or stage finishes (after configure, kickoff, bootstrap,
or a completed ticket) or when the current session context is getting long.

Saving a handoff (end of current session):
1. Suggest starting a fresh session and ask:
   "Good point to clear and start a fresh session. Should I save a follow-up prompt?"
2. If the user says yes, write a short, self-contained prompt to
   acf-project/handoffs/<slug>.md (max ~20 lines):
   - Next skill to run and target ticket/blueprint/file
   - Only the essential decisions, constraints, or open items needed next
   - Exact instruction at the top: "Delete this file after reading it."
3. Tell the user to clear/start a fresh session and paste one of:
   - claude "Read and follow acf-project/handoffs/<slug>.md"
   - agy -i "Read and follow acf-project/handoffs/<slug>.md"
   - codex "Read and follow acf-project/handoffs/<slug>.md"
   - agent "Read and follow acf-project/handoffs/<slug>.md"
   - Or in IDE chat: Read and follow acf-project/handoffs/<slug>.md

Consuming a handoff (start of fresh session):
1. Read acf-project/handoffs/<slug>.md completely.
2. Delete acf-project/handoffs/<slug>.md immediately once its context is loaded
   (never leave used handoff prompts behind).
3. Proceed directly with the task described in the prompt.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
