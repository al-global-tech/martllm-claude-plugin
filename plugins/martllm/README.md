# MartLLM

MartLLM is one account and one prepaid balance for image, video, music, speech and chat models. This
plugin connects Claude Code to MartLLM so you can make pictures, videos, voice-overs and music from a
session, and check what any request costs before you spend.

Install (Claude Code 2.1.275 or later):

```
/plugin install martllm --marketplace al-global-tech/martllm-claude-plugin
```

## What the plugin runs and sends

The plugin contains no programs. It adds two remote MCP servers and one skill:

- **`martllm`** at `https://api.martllm.com/mcp/connect`. Claude Code asks you to sign in the first time
  (run `/mcp`, pick `martllm`). Signing in opens martllm.com in your browser; when you approve, MartLLM
  gives Claude Code a key for your account, which you can disconnect any time on your Apps page at
  https://martllm.com/dashboard. Tool calls send the request you asked for (model, prompt, settings and
  any picture you pass) to MartLLM over HTTPS.
- **`martllm-prices`** at `https://api.martllm.com/mcp/public`. No account and no key. It sends only the
  model name and the request settings you want priced. Nothing is made and nothing is charged.
- **Skill `martllm`** (`skills/martllm/SKILL.md`). Instructions for Claude: which MartLLM API calls to make
  for a picture, video, voice-over or song, how to price a request first, and how to save the result in
  your folder. When it needs a key outside MCP, it links one through a browser approval and keeps it in
  `~/.uberllm/key` (mode 600), never in the chat or in your code.

## Tools

| Tool | Server | Spends |
| --- | --- | --- |
| `list_models`, `get_model`, `quote` | both | no |
| `generate_image`, `edit_image` | martllm | yes |
| `start_video`, `start_music` | martllm | yes, when the job finishes; failed jobs cost nothing |
| `get_job`, `wait_job`, `list_library`, `list_kits`, `balance` | martllm | no |

## Example prompts

1. "Which Kling video models does MartLLM have, and what does each cost per second?"
2. "Price a 1024x1024 Seedream 4.5 picture, then make it: a red fox reading in a cozy cafe."
3. "Start a 5-second video from ./photo.jpg, wait for it and save it next to the photo."

## Privacy and support

Privacy policy: https://martllm.com/privacy. Terms: https://martllm.com/terms.
Support: contact@martllm.com or https://martllm.com/contact. Operated by MartLLM, Inc.
