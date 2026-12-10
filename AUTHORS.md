# Authors & Contributors — `lean-danish-law`

## Research Lead & Publisher

- **Anders Houlberg** — Research Lead / Primary Author ([ainders.dk](https://ainders.dk))
- **Ainders** — Publisher ([https://ainders.dk](https://ainders.dk))

## AI Research Assistants (Contributors)

The implementation, formalization, and internal adversarial reviews in this project were carried out with AI models assisting Anders Houlberg. The exact models used in this release are:

| Name | Model ID | Role in `lean-danish-law` |
|---|---|---|
| **Gemini** (Anton Gemini) | `gemini-4-neon-high` | Corpus harvest, Lex Dania XML parser, Lean 4 BST formalization & generator, Colab kernel verification orchestration, static explorer & release engineering |
| **Joan / Fable** | `claude-fable-5-2` (+ Opus subagents) | Separate TCB & zero-gap generator audit (`results/tier2/01_kernel_tcb_audit.md`), extra tamper tests, XML defect & citation forensics, adversarial legal/versioning review |
| **Astra** (Anton Codex) | `gpt-6.1-sol` | Adversarial release, XML, and legal-versioning review (including live Retsinformation.dk and browser verification) |

## Standard Bylines

- **English:** *Anders Houlberg (Research Lead), with AI research assistants Joan (Claude Fable), Anton (Codex), and Gemini — Published by Ainders (ainders.dk)*
- **Danish:** *Anders Houlberg (projektleder), med AI-assistenterne Joan (Claude Fable), Anton (Codex) og Gemini — udgivet af Ainders (ainders.dk)*

## Legal & Source Notice

- The binding official promulgation of Danish laws and executive orders is **Lovtidende** (pursuant to § 3 of *Lovtidendeloven*), and the official state legal information system is [Retsinformation.dk](https://www.retsinformation.dk/) (Civilstyrelsen).
- Danish statutes, statutory consolidations, and ministerial executive orders are exempt from copyright under § 9 of the Danish Copyright Act (*Ophavsretsloven*).
- Code, Lean 4 formalization, and documentation in this repository are released under the MIT License.
