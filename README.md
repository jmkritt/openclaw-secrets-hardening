# 🔐 Secure Your API Keys from OpenClaw Agents

**Stop your AI agent from accidentally leaking your API keys in chat.**

## What This Solves

OpenClaw agents can read your `.env` file. Even with rules saying "don't show secrets," agents can accidentally (or be tricked into) exposing your API keys.

**This happened to me twice in one session.** The agent displayed my keys while debugging an API issue.

## The Fix

Use Linux user isolation to create a hard technical block:

- ✅ Agent can **USE** your APIs (call endpoints, get data)
- ❌ Agent **CANNOT SEE** your API keys (permission denied)
- 🛡️ **Prompt injection proof** — attackers can only do what the agent can do

```
Agent tries: cat ~/.env
Result:     Permission denied

Agent tries: sudo -u secretsuser /scripts/api.sh GET "users"
Result:     ✅ Returns data (key used internally, never visible)
```

## How It Works

1. Create a separate Linux user (`secretsuser`)
2. Store your API keys in that user's protected `.env`
3. Create wrapper scripts that use the keys internally
4. Give your agent limited sudo to run ONLY those scripts

The agent calls the scripts. The scripts use the keys. The agent never sees them.

## Quick Start

```bash
# Create isolated user
sudo useradd -m -s /bin/bash secretsuser
sudo chmod 700 /home/secretsuser

# Add your secrets (agent can't read this)
sudo -u secretsuser nano /home/secretsuser/.env

# Create wrapper scripts (see docs/)
# Configure sudo whitelist (see docs/)
```

👉 **Full guide:** [docs/SECURITY-GUIDE.md](docs/SECURITY-GUIDE.md)

## Why Not Just Use Rules?

| Approach | Security Level |
|----------|---------------|
| "Please don't read my .env" | ❌ Hopes the agent listens |
| AGENTS.md rules | ❌ Can be forgotten or bypassed |
| Prompt injection defense | ❌ New attacks emerge constantly |
| **Linux permissions** | ✅ Hard technical block |

Rules rely on discipline. Permissions are enforced by the kernel.

## Files

- `docs/SECURITY-GUIDE.md` — Complete setup walkthrough
- `skill/` — ClawHub skill with script templates

## Background

This is a workaround until OpenClaw implements native secret masking.

Feature request: [openclaw/openclaw#10659](https://github.com/openclaw/openclaw/issues/10659)

## Author

Created by [@jmkritt](https://github.com/jmkritt) after learning this lesson the hard way.
