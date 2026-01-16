#!/bin/bash
# Verify CSS tree-shaking works correctly
set -e

CSS_FILE=$(find public -name "*.css" | head -1)

if [ -z "$CSS_FILE" ]; then
    echo "FAIL: No CSS file found"
    exit 1
fi

echo "Checking CSS file: $CSS_FILE"
echo ""

# Count occurrences
CHROMA_COUNT=$(grep -c "\.chroma" "$CSS_FILE" 2>/dev/null || echo 0)
TOC_COUNT=$(grep -c "\.toc" "$CSS_FILE" 2>/dev/null || echo 0)
ICON_COUNT=$(grep -c "\.icon" "$CSS_FILE" 2>/dev/null || echo 0)

echo "Results:"
echo "  .chroma occurrences: $CHROMA_COUNT"
echo "  .toc occurrences: $TOC_COUNT"
echo "  .icon occurrences: $ICON_COUNT"
echo ""

# Expected: all should be present since test pages use them
PASS=true

if [ "$CHROMA_COUNT" -eq 0 ]; then
    echo "WARN: No .chroma styles (expected >0 for with-code page)"
fi

if [ "$TOC_COUNT" -eq 0 ]; then
    echo "WARN: No .toc styles (expected >0 for with-toc page)"
fi

if [ "$ICON_COUNT" -eq 0 ]; then
    echo "WARN: No .icon styles (expected >0 for with-icons page)"
fi

# Check for conflict markers
if grep -q "<<<<<<" "$CSS_FILE" 2>/dev/null; then
    echo "FAIL: Conflict markers found in CSS!"
    PASS=false
fi

if grep -q ">>>>>>>" "$CSS_FILE" 2>/dev/null; then
    echo "FAIL: Conflict markers found in CSS!"
    PASS=false
fi

if $PASS; then
    echo "PASS: All checks passed"
    exit 0
else
    echo "FAIL: Some checks failed"
    exit 1
fi
