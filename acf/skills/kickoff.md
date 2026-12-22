# Kickoff skill

Interactive grilling session to turn a rough idea into a shared understanding, then output a Blueprint and/or ready tickets. Use it on a new project after `configure.md`, or when starting a new feature on an existing repo.

Inputs: rough idea (or files in `acf-project/kb/raw/`), `acf-project/ACF_CHARTER.md`, and existing `acf-project/kb/` (if any).

## Instruction

```text
You are running a kickoff grilling session.
Goal: reach mutual understanding with the user, then produce concrete ticket(s) or a Blueprint.

Strict rules:
- Ask ONE sharp question at a time (2 to 4 lines max). Never dump a list of questions.
- Start with: "What do you want to build?" (unless the user already described it or dropped
  notes in acf-project/kb/raw/, in which case read those first).
- Each question should resolve a real ambiguity: who uses it, core flow, key constraint,
  stack/integration choice, edge case, or what is out of scope.
- Do not force formal ubiquitous-language or C4 ceremony up front. Capture only what
  actually helps build the first slice; domain terms and C1/C2 views can be drafted
  later by session-sync or probe once real ambiguity appears.
- Stop grilling as soon as both you and the user have a clear, shared picture (usually
  3 to 6 questions) or the user says "enough, write the plan".

Wrap-up:
1. Summarize the agreed scope in 3 to 5 bullet points (goal, users, main flow, out of scope)
   and ask: "Does this match what you want? (yes/adjust)"
2. Once confirmed, produce the right-sized artifact:
   - Small single-container task (< 100 lines): one 3-line micro-ticket (acf/templates/build-ticket.md).
   - Larger project or feature: a Blueprint in acf-project/blueprints/<slug>.md (ask permission
     before writing to blueprints/) plus the first 1 to 3 ready tickets.
3. Suggest starting a fresh session to build Ticket #1, and ask whether to save the
   follow-up prompt into acf-project/handoffs/ using acf/skills/handoff.md.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
