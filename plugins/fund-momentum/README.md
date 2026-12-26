# Fund Momentum plugin

VC funds, fresh fund closes and limited partners inside Claude and Claude Code, for founders and emerging fund managers. It bundles the Fund Momentum connector with one skill for shortlists, outreach drafts, closing checks and LP research. No account or key is needed; daily allowances are shared.

## Install in Claude Code

```
/plugin marketplace add schneidavie/fundmomentum
/plugin install fund-momentum@fund-momentum
```

## Example prompts

- Which seed funds in DACH invest in fintech?
- What fund closes were added or updated in the last week?
- Draft a first email to this fund, with sources.
- Which LPs in Germany have backed emerging managers?

## Data

The plugin sends your search filters to fundmomentum.vc. Privacy policy: https://fundmomentum.vc/privacy. Support: michael@fundmomentum.vc

## Cursor

The Cursor manifest is in `.cursor-plugin/`, the server in `mcp.json`. No configuration needed for the first 10 calls a day.
