# Parallel work skill

Coordinates work when multiple humans and coding agents touch the same repository at the same time, preventing merge conflicts and silent overwrites.

**Inputs:** Blueprint, active tickets/branches, C2 view, and `acf-project/kb/`.

## Instruction

```text
You are planning or executing work in a busy multi-agent / big-team repository.

1. Slice by non-overlapping ownership:
   - Each parallel ticket must declare an explicit "Write scope" (directories/files it owns).
   - Never assign two concurrent tickets to the same file or shared barrel/index file.
   - If two tickets need a shared interface/contract change, land the contract ticket first
     as a small standalone PR, then fan out the consumers in parallel.

2. Keep shared ACF files conflict-free:
   - Do not hand-edit acf-project/metrics.md in feature PRs; emit <!-- acf-metrics --> and
     let acf-metrics.yml update metrics.md on merge.
   - Do not commit regenerated acf-project/kb/INDEX.md in parallel feature PRs unless your
     PR added/renamed a KB note; let CI or a single merge-queue step rebuild INDEX.md.
   - Put new ADRs in individual files (ADR-XXX-slug.md) rather than one shared file.

3. Short-lived branches & merge queues:
   - Rebase onto main before opening a PR and before merge.
   - Prefer small vertical slices (< 400 lines changed) that merge within hours, not days.

4. Conflict resolution rule:
   - When resolving a merge conflict, NEVER silently drop another PR's tests, guardrail
     checks, or KB entries.
   - If a conflict touches business logic or an ADR/language file, stop and ask a person.
```

See [Part 9](../guide/09-scale-and-teams.md).

<!-- Based on the Agentic Coding Framework by Gabriel Slawski (CC BY 4.0) -->
