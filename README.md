# Secrets Hardening for OpenClaw

Protect your API keys from agent access using Linux user isolation.

## The Problem

OpenClaw agents have filesystem access. Even with rules saying "don't read .env", an agent can accidentally (or be tricked into) exposing your API keys in chat.

## The Solution

Create a separate Linux user that owns your secrets. The agent can run whitelisted scripts as that user, but cannot read the secrets directly.

**Result:** Agent can USE your APIs but cannot SEE your credentials.

## Contents

- `docs/SECURITY-GUIDE.md` — Full setup guide for any user
- `skill/` — ClawHub skill with templates

## Quick Overview

```
┌─────────────────┐     ┌──────────────────────┐
│  OpenClaw Agent │     │    secretsuser       │
│                 │     │                      │
│  Can run:       │────▶│  /scripts/api.sh     │
│  sudo -u ...    │     │  reads .env          │
│                 │     │  makes API call      │
│  Cannot read:   │  ✗  │  .env (600 perms)    │
│  .env, scripts  │     │                      │
└─────────────────┘     └──────────────────────┘
```

## Why This Works

- **Linux permissions** — Hard technical block, not just rules
- **Prompt injection proof** — Attacker can only do what agent can do, and agent cannot read secrets
- **Whitelisted commands** — sudo only allows specific scripts
- **Hardcoded URLs** — Scripts can only talk to intended APIs

## Contributing

This is a community solution until OpenClaw implements native secret masking. PRs welcome.

See: [Feature Request #10659](https://github.com/openclaw/openclaw/issues/10659)
