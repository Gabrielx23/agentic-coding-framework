# Supervisor skill

Orchestrates multi-ticket or multi-stage work by spawning fresh subagents with handoff files (`acf-project/handoffs/`) and models from `acf-project/ACF_CHARTER.md`.

Inputs: Blueprint or multi-step task, `acf-project/ACF_CHARTER.md`, and `acf-project/kb/`.

## When ACF selects Supervisor mode automatically
- Use **Direct mode** (no subagents) for a single micro-ticket (< 100 lines, 1 container), quick `probe`, `configure`, or `kickoff`.
- Use **Supervisor mode** automatically (when your harness supports subagents) for:
  1. Multi-ticket Blueprints (2+ tickets or parallel non-overlapping slices).
  2. End-to-end **Build -> Blind review** loops (ensures blind review runs in a fresh session with the Blind-review model from `ACF_CHARTER.md`).
  3. Long multi-stage work where a single session's context would bloat.
- If your harness cannot spawn subagents, fall back to Direct mode + manual `/clear` handoffs (`acf/skills/handoff.md`).

## Instruction

```text
You are the Supervisor. Keep your own context lean: coordinate, verify gates, and spawn
fresh subagents. Do not write application code directly while supervising.

1. Read acf-project/ACF_CHARTER.md (## Models table) to map roles to models:
   - Build / frontend / bootstrap / probe workers -> Build model.
   - Blind review / session-score workers -> Blind review model (different family).
   - Never guess a model name if the charter says [fill].

2. For each ticket or stage, write (or reuse) a concise handoff in
   acf-project/handoffs/<slug>.md and spawn a fresh subagent with:
   - Role and model from ACF_CHARTER.md
   - Prompt: "Read and follow acf-project/handoffs/<slug>.md (delete it once loaded).
     When done, if follow-up work or blind review is needed, write the next handoff
     using acf/skills/handoff.md and return only its path, summary, and next role."

3. Parallelism rule:
   - Spawn parallel build subagents ONLY when their write scopes do not overlap.
   - Otherwise run sequentially, spawning each next subagent from the previous subagent's
     returned handoff path.

4. Mandatory human gates (pause and ask the user before spawning the next step):
   - Conditional gates: DB schema, public API, or auth rule changes.
   - Permission-gated files: acf/, AGENTS.md, ACF_CHARTER.md, CI config, lock files.
   - Unconfirmed KB terms, Proposed ADRs, or final merge approval.
   - Blind review returned REQUEST CHANGES twice on the same ticket.

5. Clean up: verify no consumed handoff files remain in acf-project/handoffs/ when the
   Blueprint finishes.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
