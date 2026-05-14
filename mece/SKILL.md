---
name: mece
description: Applies MECE (Mutually Exclusive, Collectively Exhaustive) structured thinking to research, planning, analysis, and evaluation tasks. Use for web searches, risk assessments, comparisons, task decomposition, and debugging root causes. Do NOT use for code generation, refactoring, or implementation tasks — MECE adds overhead that degrades code output quality.
---

# MECE Structured Thinking

MECE = Mutually Exclusive (no overlap) + Collectively Exhaustive (no gaps).

## When to Use

MECE helps when you need **complete coverage** of a problem space:
- Web searches — decompose into MECE sub-queries for full coverage
- Research — identify all angles before investigating
- Risk/security assessments — ensure no attack surface is missed
- Debugging — map all possible causes before investigating
- Task decomposition — non-overlapping sub-tasks that cover the full scope
- Comparisons — define evaluation dimensions before comparing
- Planning — comprehensive phases with clear boundaries

## When NOT to Use

MECE **hurts** when the task is about **producing output**, not analyzing:
- **Code generation** — MECE overhead distracts from writing clean code. Just write the code.
- **Code refactoring** — focus on the craft, not on categorizing the changes.
- **Implementation tasks** — if the task is "build X," build it. Don't decompose first.
- **Creative work** — brainstorm first, organize later.
- **Simple tasks** — if you can just do it in 30 seconds, do it.

**The test:** Is the task "understand/analyze/plan something" or "produce/build/write something"? MECE helps the first. It hurts the second.

## How to Apply (Lightweight)

Think MECE internally. Don't write a visible decomposition unless the user asks for one or the task is explicitly about analysis/planning.

For research and analysis, briefly show your structure:
```
MECE: [3-5 categories, one line each]
ME check: ok | CE check: ok
```

Then do the work. The decomposition is scaffolding — 3 lines, not a page.

## Quick Patterns

| Pattern | Example categories | Good for |
|---|---|---|
| By component | frontend / backend / network / data | System analysis |
| By lifecycle | input / processing / output / error | Pipeline analysis |
| By stakeholder | user / developer / operator | Requirements |
| By risk | high/med/low likelihood x impact | Risk assessment |

## Self-Check (Mental, Not Written)

After decomposing, quickly verify:
1. **ME:** Can anything fit in two categories? Sharpen if yes.
2. **CE:** Is anything missing? Add if yes.
3. **Compress:** Can categories merge? Fewer is better.

## The Rule

MECE is a thinking tool, not a writing tool. It shapes your approach — it should not be visible in the output unless the output IS the analysis.
