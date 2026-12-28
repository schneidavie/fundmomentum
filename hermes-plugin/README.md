# Fund Momentum plugin for Hermes Agent

VC funds, fresh fund closes and limited partners for founders and emerging fund managers. One hosted MCP server plus one skill. Configuration only, no local code.

Fund Momentum is a commercial service run by Michael Schneider (Austria), who also publishes this plugin and receives the fees below.

```
hermes plugins install fund-momentum
```

(Works once the catalog entry is merged.)

## Before you install

- Every tool call goes to fundmomentum.vc. Privacy policy: https://fundmomentum.vc/privacy
- For `match_startup`, Fund Momentum forwards your startup description to Anthropic's Claude API.
- Tool call arguments, including that description, are kept for up to 90 days.
- No key needed for 10 calls a day. Paid use needs credits or a payment over MPP. `search_funds` and `search_lps` charge EUR 0.01 per result returned, so one search can cost several credits. Other paid tools cost EUR 0.01 to 0.25 per call.
- `request_warm_intro` costs EUR 50 per intro and is paid only after a path is confirmed.
- `send_feedback` sends your message to Fund Momentum.
- Tool results enter the session and reach your model provider.

## Adding a key

Do this yourself in a terminal. Never paste a key into a chat with your agent.

1. Get a key in your browser at https://fundmomentum.vc/for-agents
2. Run the command below and enter the key at the hidden prompt. Hermes stores it in its `.env` file, and the config only holds a reference to it.

```
hermes mcp add fund-momentum --url "https://fundmomentum.vc/_api/mcp?src=hermes" --auth header
```

The entry uses the plugin's server name, so it replaces the keyless connection and keeps the `untrusted` setting.

Support: michael@fundmomentum.vc
