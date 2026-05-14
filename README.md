# Claude Code Skills

Reusable skills for Claude Code sessions. Each skill teaches Claude a specific thinking framework or workflow.

## Skills

### [mece](mece/) — MECE Structured Thinking

Applies Mutually Exclusive, Collectively Exhaustive decomposition to research, planning, debugging, design, and analysis. Makes Claude break problems into non-overlapping, comprehensive categories before acting — especially useful for web searches, task decomposition, and code review.

**Outcome:** Eliminates gaps and overlaps in analysis. Web searches cover all angles instead of one vague query. Task breakdowns have clear boundaries. Debugging maps the full cause space before investigating.

## Installation

### Option 1: Symlink (recommended — stays up to date)

```bash
git clone https://github.com/dramdass/claude-skills.git
ln -s $(pwd)/claude-skills/mece ~/.claude/skills/mece
```

### Option 2: Copy

```bash
git clone https://github.com/dramdass/claude-skills.git
cp -r claude-skills/mece ~/.claude/skills/mece
```

### Option 3: Project-level

```bash
# Inside your project
cp -r path/to/claude-skills/mece .claude/skills/mece
```

Then invoke with `/mece` or let Claude auto-invoke on analytical tasks.

## Testing

Each skill includes test cases in `references/testing.md`. To test:

1. Start a new Claude Code session
2. Try the "should trigger" prompts — verify the skill activates
3. Try the "should NOT trigger" prompts — verify it stays quiet
4. Try the functional tests — verify output quality
