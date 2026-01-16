#!/bin/bash
# One-command test runner for Congo CSS tree-shaking
set -e

echo "=== Building Hugo site ==="
hugo --gc --minify

echo ""
echo "=== Verifying CSS output ==="
./verify.sh
