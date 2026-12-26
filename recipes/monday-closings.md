# Monday recipe: fund closes for your round

Every Monday your agent checks which VC funds announced a close and tells you which ones fit your raise.

Fill in three things: stage (pre_seed, seed, series_a), countries, sector.

## The prompt (same for every agent)

```
I am raising a [STAGE] round in [SECTOR], based in [COUNTRY]. Investors in [COUNTRIES] are relevant.
Use Fund Momentum. Call get_changes with change_type=close_updated and limit=200, with since set to 8 days ago.
Keep funds whose stage and country fit. Call get_fund for at most 5 of them to check the sector.
For each fit give me: fund name, close type and size, date, source link, and one sentence on why it fits my round.
Say what is unverified. If nothing fits, say so in one line and list up to 3 near misses with the reason.
Do not call paid tools and never call request_warm_intro without asking me.
```

## Hermes

```
hermes mcp add fundmomentum --url "https://fundmomentum.vc/_api/mcp?src=hermes-recipe"
hermes cron add --name "fm-monday" "0 8 * * 1" "<the prompt above>"
```

When `mcp add` asks whether the server requires authentication, answer `n` (the recipe works without a key). A server added this way does not ask for permission on each call.

Scheduled jobs only fire while the Hermes gateway runs. Check with `hermes cron status`; if it is not running, run `hermes gateway install`. Without `--deliver` the result may only be saved under `~/.hermes/cron/output/`, so add for example `--deliver telegram` if you have that platform connected. If `hermes mcp test fundmomentum` reports a missing MCP SDK, run `hermes setup`.

If you installed the Fund Momentum plugin instead, Hermes treats the server as untrusted and asks before each tool. A scheduled run has nobody there to answer, so run the prompt once by hand first and reply `a` (always) for `get_changes` and `get_fund`. Hermes saves that choice per tool.

## Claude

Add the Fund Momentum connector, then create a scheduled task for Mondays at 08:00 with the prompt above.

## Poke (text for the recipe in Kitchen)

Name: Monday fund closes

Description: Each Monday, see which VC funds just announced a close and which of them fit your round. Every entry links to its source.

First message: What are you raising (stage), in which sector, and which investor countries matter? I will check new fund closes every Monday at 8.

Integration: https://fundmomentum.vc/_api/mcp?src=poke

## Limits

- Without a key the change feed goes back 7 days and allows 10 calls a day. A free key goes back 30 days, so a skipped Monday is not lost. Get one at https://fundmomentum.vc.
- get_changes has no stage or country filter, so the agent filters the rows itself.
- A narrow profile will have empty weeks.
