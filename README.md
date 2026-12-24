# Agentic Coding Framework (ACF)

**Guardrails first. Throughput second.**

Coding agents write code fast, but vague tasks produce large diffs nobody trusts. ACF gives agents a shared project knowledge base, clear ticket boundaries, independent blind review, and automated upkeep, while people keep strategy, domain meaning, and merge approval. Works with any stack and any agent tool (Claude Code, Cursor, Codex, Copilot, Antigravity) using plain Markdown and POSIX shell scripts.

![How ACF works](assets/acf-loop.gif)

## Install

Run in your project root:

```bash
curl -fsSL https://raw.githubusercontent.com/Gabrielx23/agentic-coding-framework/main/install.sh | sh

# Then run configure with your agent:
claude "Run acf/skills/configure.md"   # Claude Code
agy -i "Run acf/skills/configure.md"   # Antigravity CLI
codex "Run acf/skills/configure.md"    # Codex CLI
agent "Run acf/skills/configure.md"    # Cursor Agent CLI
```

The installer adds `acf/` (framework), creates missing parts of `acf-project/` (never overwrites your files), and wires existing tool files (`CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`, `.windsurfrules`, `.cursorrules`, `.cursor/`) to `AGENTS.md`. Then run `acf/skills/configure.md` in your agent to set up your charter, coding standards, and local or CI pipeline.

Options: `--ref v0.2.0`, `--profile greenfield|brownfield`, `--full` (adds `acf/guide/`, GitHub Actions, webhooks, scorers, and evals; default is lean Core), `--dir <path>`, `--dry-run`, `--yes`.

## How it works

1. **Configure:** Right after `install.sh`, run `acf/skills/configure.md`. It detects your stack, configures your local or CI pipeline (`acf-project/local-checks.sh` / workflows), finishes `ACF_CHARTER.md` and `CODING_STANDARDS.md`, and hands off to `kickoff` (new project/feature) or `bootstrap` (existing repo).
2. **Ticket and Build:** Use a 3-line micro-ticket for small fixes (< 100 lines) or a Blueprint for larger work. Agents read `acf/rules/coding.md` (Deep modules, Locality of Behaviour, KISS, YAGNI) and `acf-project/CODING_STANDARDS.md`, and ask before editing permission-gated files.
3. **Verify and Sync:** Run automated checks (`acf/scripts/local-pipeline.sh` locally or GitHub Actions in CI) and `acf/skills/blind-review.md` in a fresh session with a second model family. At the end of each session, `acf/skills/session-sync.md` updates `acf-project/kb/` and metrics.

See [acf/START_HERE.md](acf/START_HERE.md) for the full task table.

## Project layout

```text
project-root/
├── AGENTS.md                 # slim non-negotiable rules, pointer, overrides (59 lines total with acf/AGENTS.md)
├── acf/                      # framework files (replaced on upgrade)
│   ├── AGENTS.md             # core rules and skill index
│   ├── START_HERE.md         # short daily reference
│   ├── rules/                # coding and frontend rules
│   ├── skills/               # bootstrap, kb-ingest, probe, build, blind-review, session-sync
│   ├── templates/            # micro-ticket, standard ticket, KB notes, charter
│   └── scripts/              # kb-index.sh, local-pipeline.sh, collect-metrics.sh, migrate-v0.2.sh
└── acf-project/              # project-owned (never overwritten on upgrade)
    ├── ACF_CHARTER.md        # profile, models, budgets, conditional gates
    ├── CODING_STANDARDS.md   # stack conventions and core principles
    ├── metrics.md            # updated from PRs/CI or locally (--local)
    ├── tickets/              # build tickets and spike tickets (spike-<slug>.md)
    ├── handoffs/             # temporary follow-up prompts for fresh sessions (auto-deleted when used)
    └── kb/                   # Obsidian-compatible vault (INDEX.md, raw/, language/, decisions/, architecture/)
```

## Documentation and examples

- Quick reference: [acf/START_HERE.md](acf/START_HERE.md)
- Upgrade and migration (v0.1.0 to v0.2.0): [acf/MIGRATING.md](acf/MIGRATING.md) and [CHANGELOG.md](CHANGELOG.md)
- Examples: [billing-service](examples/billing-service/), [subscription-service](examples/subscription-service/), [CI & C2 drift checks](examples/ci/), [6-week before/after metrics](examples/before-after-metrics.md)

<details>
<summary>Full guide (Parts 0–9) and concept map</summary>

- [Part 0 – Key terms](acf/guide/00-key-terms.md)
- [Part 1 – Set up](acf/guide/01-set-up.md)
- [Part 2 – Shared meaning](acf/guide/02-shared-meaning.md)
- [Part 3 – Blueprints](acf/guide/03-blueprints.md)
- [Part 4 – Verification](acf/guide/04-verification.md)
- [Part 5 – Code shape](acf/guide/05-code-shape.md)
- [Part 6 – Learning loops](acf/guide/06-learning-loops.md)
- [Part 7 – The pipeline](acf/guide/07-pipeline.md)
- [Part 8 – Case studies](acf/guide/08-case-studies.md)
- [Part 9 – Teams, multi-repo, frontend, and model transitions](acf/guide/09-scale-and-teams.md)

![Framework map](assets/framework-map.png)

</details>

## Acknowledgements

ACF builds on Domain-Driven Design (Eric Evans), the C4 model (Simon Brown), Architecture Decision Records (Michael Nygard), deep modules (John Ousterhout), and characterisation tests and seams (Michael Feathers).

## License

© 2026 Gabriel Slawski. Licensed under [CC BY 4.0](LICENSE). Keep `acf/NOTICE.md` and give credit when adapting.
