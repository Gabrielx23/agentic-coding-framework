# Session sync skill

Runs automatically during or at the end of a session whenever code, behaviour, or decisions change. Humans should not have to remind the agent to keep `acf-project/` current.

**Inputs:** The session diff, conversation decisions, `acf-project/kb/`, and `acf-project/metrics.md`.

## Instruction

```text
At the end of every task (and mid-session if a new domain concept or architectural change appears), check whether the project knowledge base or metrics need an update:

0. Raw inbox (acf-project/kb/raw/):
   - Are there un-ingested files in acf-project/kb/raw/ (docs, specs, transcripts)?
   - If YES: run acf/skills/kb-ingest.md to extract terms, ADRs, and C1/C2 updates.

1. Ubiquitous language (acf-project/kb/language/):
   - Did a new domain term appear or an existing rule change?
   - If YES: draft the entry with evidence. If any field lacks evidence, mark it
     unconfirmed and trigger the probe skill (ask one clarifying question at a time)
     instead of guessing.

2. Architecture views (acf-project/kb/architecture/):
   - Did containers, external systems, data stores, or key relations change?
   - If YES: draft the C1/C2 update with evidence and ask a person to confirm.

3. Decision records (acf-project/kb/decisions/):
   - Was a lasting technical or domain choice made?
   - If YES: draft an ADR with status Proposed and ask a person to accept it.

4. Knowledge base index:
   - If any file under acf-project/kb/ changed, run acf/scripts/kb-index.sh (if available)
     or note the index update needed.

5. Metrics (acf-project/metrics.md / PR metadata):
   - When a task finishes, populate the <!-- acf-metrics ... --> block in the PR description
     so CI updates acf-project/metrics.md automatically.
   - If working without CI, ask permission to append the completed task row to
     acf-project/metrics.md.

Do not wait for the human to ask. Decide what needs updating, prepare the draft,
and ask for confirmation or trigger probe where meaning is unconfirmed.
If nothing in the knowledge base changed, say so in one line and skip KB edits.
```

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
