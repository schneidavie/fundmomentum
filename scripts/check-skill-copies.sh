#!/usr/bin/env bash
# The Hermes plugin and the Gemini extension ship copies of the skill. Fail if they drift.
set -euo pipefail
cd "$(dirname "$0")/.."
src=fundraising-with-fund-momentum/SKILL.md
for copy in hermes-plugin/skills/fundraising-with-fund-momentum/SKILL.md skills/fundraising-with-fund-momentum/SKILL.md; do
  cmp "$src" "$copy" || { echo "drift: $copy"; exit 1; }
done
echo "skill copies match"
