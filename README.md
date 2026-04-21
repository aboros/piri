# Piri

Docker-first template for running a **Discord guild bot** powered by **[pi](https://github.com/mariozechner/pi)** (pi-coding-agent) and **[piguild](https://github.com/aboros/piguild)** — a Discord-native extension where each guild maps to a workspace, with mention-based triggers, threads, and rich tool/reasoning UI.

The image installs `pi` globally, **clones piguild from GitHub** at build time (`Dockerfile`: `PIGUILD_REPO`, `PIGUILD_REF`), builds it, then starts `pi -e …/piguild/dist/index.js --no-session`.

## What piguild gives you

- **Guild ↔ workspace** — Per-guild paths (`guildWorkspaces`), optional per-channel workspaces.
- **Safe triggers** — Mention-based use, allowlisted channels, optional DMs (`allowDm`).
- **Access control** — Owner, roles, allowlisted users; path blocklist for secrets (e.g. `.env`, keys).
- **Thread sessions** — Conversations stay organized in Discord threads.
- **Slash commands** — Optional registration per guild (`registerCommands`).
- **Renderers** — `default` or `minimal`; options for model/context/thinking/tool display.
- **Secrets in config** — Use `"discordToken": "ENV:PIGUILD_DISCORD_TOKEN"` so tokens stay in `.env`, not JSON.
- **Tool mode** — `coding` or `read-only` for how the agent uses the workspace.

## Requirements

- Docker with Compose
- A Discord bot (token + [Message Content Intent](https://discord.com/developers/docs/topics/gateway#message-content-intent))
- Provider API keys for pi (e.g. Anthropic), via `pi-config` and/or env — see **`config/.env.example`**

## Quick start

1. **Clone** this repo on the host.

2. **Config & secrets** (never commit real secrets):

   ```bash
   cp config/piguild.config.example.json config/piguild.config.json
   cp config/.env.example config/.env
   chmod 600 config/.env
   ```

   Edit `config/piguild.config.json` (guild IDs, channels, owner, roles) and `config/.env` (at least `PIGUILD_DISCORD_TOKEN`).

3. **Pi agent data** — Copy `pi-config/agent/settings.example.json` to `pi-config/agent/settings.json` and add your provider keys / preferences.

4. **Run**

   ```bash
   docker compose up -d --build
   ```

## Host layout

| Host path        | In container   | Purpose |
|-----------------|----------------|---------|
| `./workspace`   | `/workspace`   | Guild workspace (repos, files) |
| `./config`      | `/app/config`  | `piguild.config.json`, `.env`, state |
| `./pi-config`   | `/root/.pi`    | pi agent config & auth |

## Multiple bots on one machine

Use a **project name** so containers don’t clash:

```bash
docker compose -p my-bot-a up -d --build
```

Optional paths and env file (see `compose.yaml`):

- `PIRI_WORKSPACE`, `PIRI_CONFIG`, `PIRI_PI_CONFIG`, `PIRI_ENV_FILE`
- `PIGUILD_REPO`, `PIGUILD_REF` (build-time)

## More on piguild

Upstream docs and behavior: [piguild on GitHub](https://github.com/aboros/piguild).
