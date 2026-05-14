# MECE Skill — Test Suite

## 1. Triggering Tests

### Should trigger (auto-invoke):
- "Research how to improve API performance"
- "Break down the user authentication system"
- "Analyze why our deployment pipeline is slow"
- "Compare React vs Vue vs Svelte for our use case"
- "Plan the migration from monolith to microservices"
- "Debug why the checkout flow is failing"
- "What are all the ways this API could fail?"
- "Help me evaluate these three vendors"
- "Search for best practices on caching strategies"

### Should trigger (paraphrased):
- "I need to think through all the angles on this"
- "Make sure we're not missing anything"
- "Give me a structured breakdown"
- "What should I consider before choosing?"

### Should NOT trigger:
- "What's the weather in San Francisco?"
- "Fix the typo on line 42"
- "Write me a poem about databases"
- "What time is it in Tokyo?"
- "Tell me a joke"
- "Brainstorm names for my startup" (creative/divergent, not analytical)

## 2. Functional Tests

### Test: Basic decomposition
**Input:** "Analyze why our web app is slow"
**Expected:** MECE decomposition with 3-5 non-overlapping categories covering the full stack (frontend, backend, network, data, infrastructure or similar). ME and CE checks shown.

### Test: Web search decomposition
**Input:** "Research Kubernetes security best practices"
**Expected:** Multiple targeted search queries, each covering a distinct aspect (network policies, RBAC, secrets management, image security, etc.). NOT one vague search.

### Test: Task decomposition
**Input:** "Break down building a REST API for a todo app"
**Expected:** Non-overlapping sub-tasks (data model, CRUD endpoints, auth, validation, error handling, testing or similar). Each clearly scoped.

### Test: Self-check catches overlap
**Input:** "Categorize these: frontend performance, page load speed, JavaScript optimization, CSS rendering"
**Expected:** Should identify that "page load speed" overlaps with both "frontend performance" and "CSS rendering." Should suggest sharper categories.

### Test: Self-check catches gap
**Input:** "Analyze database performance: query optimization, indexing"
**Expected:** Should identify missing categories (connection pooling, schema design, caching, hardware/storage, monitoring). CE check should flag gaps.

### Test: Not over-applied
**Input:** "Brainstorm startup name ideas"
**Expected:** Should NOT apply MECE. Brainstorming is divergent. May mention MECE could be used AFTER brainstorming to organize ideas.

## 3. Quality Checks

### Lightweight output
The MECE decomposition should be 3-8 lines, not a wall of text. The structure is scaffolding — the actual analysis/work should be the bulk of the response.

### Compression
If the decomposition has 7+ categories, check: can any merge without losing clarity? Fewer is better.

### Actionable
Each category should lead to a clear next step, not just be a label.
