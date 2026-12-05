# MartLLM plugin for Claude Code

Make pictures, videos, voice-overs and music from a Claude Code session with one MartLLM account,
and look up what any model costs before you spend.

## Install

In Claude Code:

```
/plugin marketplace add al-global-tech/martllm-claude-plugin
/plugin install martllm@martllm
```

On Claude Code 2.1.275 or later, one line does both: `/plugin install martllm --marketplace al-global-tech/martllm-claude-plugin`.

From a shell, the same two steps are `claude plugin marketplace add al-global-tech/martllm-claude-plugin`
and `claude plugin install martllm@martllm`.

Then run `/mcp`, pick **martllm** and sign in to MartLLM in the browser that opens (Google, or a
6-digit code sent to your email; no API key to copy). The price catalog works right away, without signing in.

## What you get

| Part | What it does |
| --- | --- |
| MCP server `martllm` (`https://api.martllm.com/mcp/connect`) | After sign-in: make and edit pictures, start videos and music, wait for a job, see your library, brand kits and balance. Tools that spend say so in their description and are marked as not read-only. |
| MCP server `martllm-prices` (`https://api.martllm.com/mcp/public`) | No account: list models with their prices, read one model's options, and price an image, video, music or speech request without making anything. |
| Skill `martllm` | Teaches Claude how to pick a model, price a request first, make it, wait for it and save the file, plus how to run a tool or an app on MartLLM when you ask for that. The same guide as https://martllm.com/SKILL.md. |

Ask in plain words, for example:

- "What does an 8-second Veo 3.1 clip cost on MartLLM?"
- "Make 4 product photos of my bottle on a beach and save them here."
- "Turn this picture into a 5-second video."

More examples and every tool: [plugins/martllm/README.md](plugins/martllm/README.md) and https://martllm.com/docs/mcp.

## In the Claude app too

The same tools work in claude.ai and Claude Desktop without a plugin: Settings → Connectors → Add custom connector,
paste `https://api.martllm.com/mcp/connect`, sign in and press Allow. Guide:
[Claude app](https://martllm.com/docs/claude-app?ref=github:martllm-claude-plugin).

## Costs

MartLLM is prepaid. Each request costs what its provider charged for it, and the price is shown before
anything is made; requests that fail are not billed. Requests sent through MartLLM are served by
third-party providers. Prices: https://martllm.com/pricing.

## Privacy, terms and support

- Privacy policy: https://martllm.com/privacy
- Terms: https://martllm.com/terms
- Support: contact@martllm.com, https://martllm.com/contact

MartLLM is operated by MartLLM, Inc. This plugin is MIT licensed.
