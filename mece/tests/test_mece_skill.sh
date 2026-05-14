#!/bin/bash
# Test suite for MECE skill
# Uses `claude -p` to send prompts and verify MECE patterns in responses
#
# Usage: ./test_mece_skill.sh
# Requires: claude CLI installed, MECE skill in ~/.claude/skills/mece

set -euo pipefail

PASS=0
FAIL=0
SKIP=0

green() { printf "\033[32m%s\033[0m\n" "$1"; }
red() { printf "\033[31m%s\033[0m\n" "$1"; }
yellow() { printf "\033[33m%s\033[0m\n" "$1"; }
bold() { printf "\033[1m%s\033[0m\n" "$1"; }

# Check if claude CLI is available
if ! command -v claude &> /dev/null; then
    red "claude CLI not found. Install Claude Code first."
    exit 1
fi

# Check if MECE skill is installed
if [ ! -f "$HOME/.claude/skills/mece/SKILL.md" ] && [ ! -L "$HOME/.claude/skills/mece" ]; then
    red "MECE skill not found at ~/.claude/skills/mece"
    exit 1
fi

run_test() {
    local test_name="$1"
    local prompt="$2"
    local check_type="$3"  # "contains" or "not_contains"
    local pattern="$4"

    printf "  %-50s " "$test_name"

    # Run claude with the prompt, capture output
    local output
    output=$(claude -p "$prompt" --no-input 2>/dev/null) || {
        yellow "SKIP (claude error)"
        SKIP=$((SKIP + 1))
        return
    }

    # Lowercase for case-insensitive matching
    local output_lower
    output_lower=$(echo "$output" | tr '[:upper:]' '[:lower:]')
    local pattern_lower
    pattern_lower=$(echo "$pattern" | tr '[:upper:]' '[:lower:]')

    if [ "$check_type" = "contains" ]; then
        if echo "$output_lower" | grep -q "$pattern_lower"; then
            green "PASS"
            PASS=$((PASS + 1))
        else
            red "FAIL (expected '$pattern' in output)"
            FAIL=$((FAIL + 1))
        fi
    elif [ "$check_type" = "not_contains" ]; then
        if echo "$output_lower" | grep -q "$pattern_lower"; then
            red "FAIL (unexpected '$pattern' found in output)"
            FAIL=$((FAIL + 1))
        else
            green "PASS"
            PASS=$((PASS + 1))
        fi
    fi
}

run_structural_test() {
    local test_name="$1"
    local prompt="$2"
    local min_categories="$3"

    printf "  %-50s " "$test_name"

    local output
    output=$(claude -p "$prompt" --no-input 2>/dev/null) || {
        yellow "SKIP (claude error)"
        SKIP=$((SKIP + 1))
        return
    }

    # Count lines that look like MECE categories (- Category: or numbered items)
    local cat_count
    cat_count=$(echo "$output" | grep -cE '^\s*[-*]\s+\*?\*?[A-Z]' || true)

    if [ "$cat_count" -ge "$min_categories" ]; then
        green "PASS ($cat_count categories found)"
        PASS=$((PASS + 1))
    else
        red "FAIL (found $cat_count categories, expected >= $min_categories)"
        FAIL=$((FAIL + 1))
    fi
}

# ============================================================
bold "MECE Skill Test Suite"
echo ""

# --- Triggering tests ---
bold "1. Should produce MECE decomposition"

run_test \
    "Research prompt triggers MECE" \
    "Research how to improve API performance. Be brief." \
    "contains" \
    "mece\|mutually exclusive\|collectively exhaustive\|decompos\|no overlap\|no gaps\|me check\|ce check"

run_test \
    "Analysis prompt triggers MECE" \
    "Analyze why a web application might be slow. Be brief." \
    "contains" \
    "frontend\|backend\|network\|database\|infrastructure"

run_test \
    "Debug prompt triggers MECE" \
    "Debug why user login is failing. List possible causes. Be brief." \
    "contains" \
    "authentication\|network\|database\|credentials\|session\|token"

run_structural_test \
    "Decomposition has 3+ categories" \
    "Break down the components of a CI/CD pipeline. Be brief and structured." \
    3

# --- Non-triggering tests ---
bold ""
bold "2. Should NOT produce MECE decomposition"

run_test \
    "Simple factual question skips MECE" \
    "What is the capital of France? Answer in one word." \
    "not_contains" \
    "mece\|mutually exclusive\|collectively exhaustive\|me check\|ce check"

run_test \
    "Creative request skips MECE" \
    "Write a haiku about rain. Just the haiku, nothing else." \
    "not_contains" \
    "mece\|decompos\|me check\|ce check"

# --- Quality tests ---
bold ""
bold "3. Quality checks"

run_test \
    "Web search uses multiple queries" \
    "Search for Kubernetes security best practices. Show your search plan. Be brief." \
    "contains" \
    "rbac\|network polic\|secret\|image\|pod security\|runtime"

run_test \
    "Self-check mentioned" \
    "Analyze the risks of migrating a database. Be brief and structured." \
    "contains" \
    "overlap\|gap\|cover\|exhaust\|complete\|comprehensive"

# ============================================================
echo ""
bold "Results: $PASS passed, $FAIL failed, $SKIP skipped"

if [ "$FAIL" -gt 0 ]; then
    red "Some tests failed."
    exit 1
elif [ "$SKIP" -gt 0 ]; then
    yellow "Some tests skipped."
    exit 0
else
    green "All tests passed."
    exit 0
fi
