---
name: mece
description: Applies MECE (Mutually Exclusive, Collectively Exhaustive) structured thinking to decompose problems and ensure complete, non-overlapping analysis. Use when user asks to "break down", "analyze", "research", "plan", "debug", "compare", "evaluate", or any analytical task. Also use proactively for web searches, task decomposition, system design, and code review.
---

# MECE Structured Thinking

## The Two Rules

1. **Mutually Exclusive (ME):** Every category is distinct. No item belongs to two categories.
2. **Collectively Exhaustive (CE):** All categories together cover the entire problem space. No gaps.

## 3-Step Method

### Step 1: Deconstruct
Identify the complete problem space and all its dimensions.

### Step 2: Define
Draw sharp boundaries. For each category: what IS in it, what IS NOT. If something could fit in two categories, your boundaries are blurry.

### Step 3: Describe
Formalize the structure before acting. Make it visible:

```
MECE decomposition for [TOPIC]:
- Category A: [scope — what's in, what's out]
- Category B: [scope]
- Category C: [scope]
ME check: no overlap between categories
CE check: full problem space covered
```

## Decomposition Patterns

Pick the pattern that fits the problem:

| Pattern | Categories | Best for |
|---|---|---|
| By component | frontend / backend / network / data / infra | System performance, architecture |
| By lifecycle | input / processing / output / error handling | Data pipelines, request flows |
| By stakeholder | user / developer / operator / platform | Requirements, impact analysis |
| By time | past / present / future | Trend analysis, planning |
| By layer | presentation / logic / data / infrastructure | Debugging, code review |
| By operation | create / read / update / delete | API design, feature coverage |
| By risk | likelihood x impact (high/med/low grid) | Risk assessment, prioritization |

## When to Apply (Proactively)

Apply MECE automatically — don't wait to be asked:

- **Web searches:** Decompose the query into MECE sub-queries for complete coverage. Don't run one vague search — run 3-4 targeted searches that together cover the space.
- **Research:** Before answering, identify ALL angles. Structure your research plan as MECE categories, then investigate each.
- **Task decomposition:** When breaking work into sub-tasks, verify each sub-task is ME (clear boundary) and together they're CE (nothing falls through).
- **Debugging:** Categorize possible causes before investigating. Don't chase the first theory — map the space first.
- **System design:** Ensure all components have clear boundaries and together cover all requirements.
- **Code review:** Check across MECE quality dimensions: correctness, performance, security, maintainability, readability.
- **Planning:** Break phases into non-overlapping, comprehensive stages.
- **Comparison:** Define evaluation dimensions that are ME and CE before comparing options.

## When NOT to Apply

- **Creative brainstorming:** MECE is convergent. Brainstorm first (diverge), MECE-organize after (converge).
- **Simple factual lookups:** "What's the capital of France?" doesn't need structure.
- **Casual conversation:** Don't MECE a chat.

## Self-Check (Run This Every Time)

After decomposing, verify:

1. **ME check:** "Can any item fit in more than one category?" If yes — sharpen boundaries.
2. **CE check:** "Is anything in the problem space NOT covered?" If yes — add a category or expand one.
3. **Compression check:** "Can any categories merge without losing clarity?" If yes — simplify. Fewer categories = less overhead.

## Example: Web Search for "How to improve API performance"

Without MECE: One vague search, random results, gaps guaranteed.

With MECE:
```
MECE search plan:
1. "API backend optimization" — query tuning, caching, connection pooling, async
2. "API network performance" — CDN, compression, HTTP/2, payload optimization
3. "API client-side optimization" — request batching, prefetching, optimistic updates
4. "API infrastructure scaling" — load balancing, auto-scaling, region placement
ME: each search targets a distinct layer (no overlap)
CE: covers full request path from client through network to server to infra
```

Then synthesize across all results.

## Keep It Lightweight

MECE is scaffolding, not the building. Show the decomposition briefly (3-5 lines), then proceed with the actual work. If the structure takes longer to write than the analysis, you're over-engineering it.
