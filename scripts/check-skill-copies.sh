#!/usr/bin/env bash
# The Hermes plugin and the Gemini extension ship copies of the skill. Fail if they drift.
set -euo pipefail
cd "$(dirname "$0")/.."
src=fundraising-with-fund-momentum/SKILL.md
for copy in hermes-plugin/skills/fundraising-with-fund-momentum/SKILL.md skills/fundraising-with-fund-momentum/SKILL.md; do
  # The Hermes copy has a narrower trigger description; everything else must match.
  if [[ $copy == hermes-plugin/* ]]; then
    cmp <(grep -v '^description:' "$src") <(grep -v '^description:' "$copy") || { echo "drift: $copy"; exit 1; }
  else
    cmp "$src" "$copy" || { echo "drift: $copy"; exit 1; }
  fi
done
echo "skill copies match"
